import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/home/controllers/home_controller.dart';
import 'package:green_shop/app/routes/app_routes.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/widgets/app_scaffold.dart';
import 'package:green_shop/core/widgets/empty_state.dart';
import 'package:green_shop/core/widgets/product_card.dart';
import 'package:green_shop/core/widgets/section_heading.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 16,
        title: Row(
          children: [
            const Icon(Icons.eco, color: AppColors.textOnDark, size: 26),
            const SizedBox(width: 8),
            Text('Green Shop', style: AppTextStyles.handwritten(fontSize: 28)),
          ],
        ),
        actions: [
          Obx(() {
            final loggedIn = controller.authController.isLoggedIn;
            return IconButton(
              tooltip: loggedIn ? 'Akun' : 'Login',
              icon: Icon(loggedIn ? Icons.account_circle : Icons.login),
              onPressed: () {
                Get.toNamed(loggedIn ? Routes.settings : Routes.login);
              },
            );
          }),
        ],
      ),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          await controller.productController.fetchProducts();
          await controller.categoryController.fetchCategories();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- BANNER SAMBUTAN ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Belanja alami,', style: AppTextStyles.handwritten(fontSize: 24)),
                          const SizedBox(height: 2),
                          const Text(
                            'produk organik & ramah bumi 🌿',
                            style: TextStyle(color: AppColors.textOnDark, fontSize: 12.5, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withOpacity(0.35),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.spa, color: AppColors.textOnDark, size: 26),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // --- SEARCH BAR ---
              // Guest (belum login) bisa lihat search bar tapi ketuk akan
              // memicu dialog login, bukan langsung bisa mengetik.
              Obx(() => TextField(
                    controller: controller.productController.searchCtrl,
                    readOnly: !controller.authController.isLoggedIn,
                    onTap: () {
                      if (!controller.authController.isLoggedIn) {
                        controller.authController.ensureLoggedIn();
                      }
                    },
                    onChanged: controller.onSearchChanged,
                    decoration: const InputDecoration(
                      hintText: 'Cari produk organik...',
                      prefixIcon: Icon(Icons.search),
                    ),
                  )),
              const SizedBox(height: 20),

              // --- FILTER KATEGORI ---
              const SectionHeading(title: 'Kategori', icon: Icons.grass),
              const SizedBox(height: 10),
              Obx(() => SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: const Text('Semua'),
                            selected: controller.productController.activeCategoryId.value == null,
                            onSelected: (_) => controller.onCategoryTap(null),
                          ),
                        ),
                        ...controller.categoryController.categories.map(
                          (c) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(c.name),
                              selected: controller.productController.activeCategoryId.value == c.id,
                              onSelected: (_) => controller.onCategoryTap(c.id),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 20),

              // --- KATALOG PRODUK (bebas di-scroll tanpa login) ---
              Obx(() => SectionHeading(
                    title: 'Katalog Produk',
                    icon: Icons.storefront_outlined,
                    trailing: _ViewToggle(
                      isGrid: controller.isGridView.value,
                      onGrid: () {
                        if (!controller.isGridView.value) controller.toggleViewMode();
                      },
                      onList: () {
                        if (controller.isGridView.value) controller.toggleViewMode();
                      },
                    ),
                  )),
              const SizedBox(height: 12),
              Obx(() {
                if (controller.productController.isLoading.value) {
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final products = controller.productController.filteredProducts;
                if (products.isEmpty) {
                  return const EmptyState(
                    message: 'Belum ada produk di sini.\nCoba kategori atau kata kunci lain, ya!',
                    icon: Icons.eco_outlined,
                  );
                }

                String categoryNameOf(int categoryId) {
                  return controller.categoryController.categories
                          .firstWhereOrNull((c) => c.id == categoryId)
                          ?.name ??
                      'Lainnya';
                }

                if (controller.isGridView.value) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.66,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (ctx, i) {
                      final p = products[i];
                      return ProductGridCard(
                        product: p,
                        categoryName: categoryNameOf(p.categoryId),
                        onTap: () => controller.onProductTap(p),
                      );
                    },
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  itemBuilder: (ctx, i) {
                    final p = products[i];
                    return ProductListCard(
                      product: p,
                      categoryName: categoryNameOf(p.categoryId),
                      onTap: () => controller.onProductTap(p),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tombol segmented kecil untuk pindah tampilan Grid / List katalog.
class _ViewToggle extends StatelessWidget {
  final bool isGrid;
  final VoidCallback onGrid;
  final VoidCallback onList;

  const _ViewToggle({required this.isGrid, required this.onGrid, required this.onList});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.backgroundAlt,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.kraft, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ToggleButton(icon: Icons.grid_view_rounded, active: isGrid, onTap: onGrid, tooltip: 'Tampilan Grid'),
          _ToggleButton(icon: Icons.view_list_rounded, active: !isGrid, onTap: onList, tooltip: 'Tampilan List'),
        ],
      ),
    );
  }
}

class _ToggleButton extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  final String tooltip;

  const _ToggleButton({required this.icon, required this.active, required this.onTap, required this.tooltip});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: active ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: active ? AppColors.textOnDark : AppColors.textSecondary),
        ),
      ),
    );
  }
}
