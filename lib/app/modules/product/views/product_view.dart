import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/product/controllers/product_controller.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/utils/currency_util.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/widgets/app_scaffold.dart';
import 'package:green_shop/core/widgets/empty_state.dart';

class ProductView extends GetView<ProductController> {
  const ProductView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.authController.isAdmin) {
        return AppScaffold(
          appBar: AppBar(title: const Text('Kelola Produk')),
          body: const EmptyState(
            message: 'Halaman ini khusus untuk Admin',
            icon: Icons.lock_outline,
          ),
        );
      }

      // Jika dibuka dari alur "Lihat Produk" saat mencoba hapus kategori
      // yang masih terisi, langsung filter daftar produk sesuai kategori itu.
      final args = Get.arguments;
      if (args is int) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          controller.filterByCategory(args);
        });
      }

      return DefaultTabController(
        length: 2,
        child: AppScaffold(
          appBar: AppBar(
            title: const Text('Kelola Produk'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.list_alt, size: 18), text: 'Daftar'),
                Tab(icon: Icon(Icons.edit_note, size: 18), text: 'Form'),
              ],
            ),
          ),
          body: TabBarView(children: [_listTab(), _formTab()]),
        ),
      );
    });
  }

  Widget _listTab() => Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final products = controller.filteredProducts;
        if (products.isEmpty) {
          return const EmptyState(message: 'Belum ada produk', icon: Icons.inventory_2_outlined);
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: products.length,
          itemBuilder: (ctx, i) {
            final p = products[i];
            final cat = controller.categories.firstWhereOrNull((c) => c.id == p.categoryId);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                leading: p.image != null && File(p.image!).existsSync()
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(File(p.image!), width: 50, height: 50, fit: BoxFit.cover),
                      )
                    : Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundAlt,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.eco_outlined, color: AppColors.secondaryDark),
                      ),
                title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    '${cat?.name ?? 'N/A'}  •  ${CurrencyUtil.formatRupiah(p.price)}  •  Stok: ${p.stock}',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                ),
                trailing: PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
                  onSelected: (value) {
                    if (value == 'edit') {
                      controller.setFormForEdit(p);
                      DefaultTabController.of(ctx).animateTo(1);
                    } else if (value == 'hapus') {
                      controller.confirmDeleteProduct(p);
                    }
                  },
                  itemBuilder: (c2) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'hapus', child: Text('Hapus')),
                  ],
                ),
              ),
            );
          },
        );
      });

  Widget _formTab() => Obx(() => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                controller.selectedProduct.value == null ? 'Tambah Produk Baru' : 'Edit Produk',
                style: AppTextStyles.sectionTitle(),
              ),
            ),
            const SizedBox(height: 14),
            // --- GAMBAR PRODUK ---
            GestureDetector(
              onTap: controller.isPickingImage.value ? null : controller.pickImage,
              child: Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.kraft, width: 1.4),
                ),
                child: controller.isPickingImage.value
                    ? const Center(child: CircularProgressIndicator())
                    : controller.formImagePath.value != null &&
                            File(controller.formImagePath.value!).existsSync()
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.file(
                              File(controller.formImagePath.value!),
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          )
                        : const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add_a_photo_outlined, size: 30, color: AppColors.secondaryDark),
                                SizedBox(height: 8),
                                Text(
                                  'Ketuk untuk pilih gambar\n(JPG, JPEG, PNG, WEBP - maks 2MB)',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              value: controller.selectedCategory.value?.id,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                prefixIcon: Icon(Icons.grass_outlined),
              ),
              items: controller.categories
                  .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                  .toList(),
              onChanged: (val) {
                controller.selectedCategory.value = controller.categories.firstWhereOrNull((c) => c.id == val);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Produk', prefixIcon: Icon(Icons.label_outline)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Harga (Rp)', prefixIcon: Icon(Icons.sell_outlined)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.stockCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Stok', prefixIcon: Icon(Icons.inventory_2_outlined)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.descriptionCtrl,
              decoration: const InputDecoration(labelText: 'Deskripsi', prefixIcon: Icon(Icons.notes)),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: controller.selectedProduct.value == null ? controller.addProduct : controller.updateProduct,
                icon: Icon(controller.selectedProduct.value == null ? Icons.add : Icons.save),
                label: Text(controller.selectedProduct.value == null ? 'Tambah' : 'Update'),
              ),
            ),
            if (controller.selectedProduct.value != null) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: controller.clearForm,
                  child: const Text('Batal Edit'),
                ),
              ),
            ],
          ],
        ),
      ));
}
