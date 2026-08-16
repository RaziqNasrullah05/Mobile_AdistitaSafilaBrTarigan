import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/category/controllers/category_controller.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/widgets/app_scaffold.dart';
import 'package:green_shop/core/widgets/empty_state.dart';

class CategoryView extends GetView<CategoryController> {
  const CategoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.authController.isAdmin) {
        return AppScaffold(
          appBar: AppBar(title: const Text('Kelola Kategori')),
          body: const EmptyState(
            message: 'Halaman ini khusus untuk Admin',
            icon: Icons.lock_outline,
          ),
        );
      }
      return DefaultTabController(
        length: 2,
        child: AppScaffold(
          appBar: AppBar(
            title: const Text('Kelola Kategori'),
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
        if (controller.categories.isEmpty) {
          return const EmptyState(message: 'Belum ada kategori', icon: Icons.grass_outlined);
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.categories.length,
          itemBuilder: (ctx, i) {
            final c = controller.categories[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryLight.withOpacity(0.4),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.eco, color: AppColors.secondaryDark, size: 18),
                ),
                title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                trailing: PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
                  onSelected: (value) {
                    if (value == 'edit') {
                      controller.setFormForEdit(c);
                      DefaultTabController.of(ctx).animateTo(1);
                    } else if (value == 'hapus') {
                      controller.confirmDeleteCategory(c);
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

  Widget _formTab() => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() {
              final isEdit = controller.selectedCategory.value != null;
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  isEdit ? 'Edit Kategori' : 'Tambah Kategori Baru',
                  style: AppTextStyles.sectionTitle(),
                ),
              );
            }),
            const SizedBox(height: 14),
            TextField(
              controller: controller.nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Kategori',
                prefixIcon: Icon(Icons.grass_outlined),
              ),
            ),
            const SizedBox(height: 20),
            Obx(() {
              final isEdit = controller.selectedCategory.value != null;
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (isEdit) {
                      controller.updateCategory(controller.selectedCategory.value!.id!, controller.nameCtrl.text);
                    } else {
                      controller.addCategory(controller.nameCtrl.text);
                    }
                  },
                  icon: Icon(isEdit ? Icons.save : Icons.add),
                  label: Text(isEdit ? 'Update' : 'Tambah'),
                ),
              );
            }),
            Obx(() {
              if (controller.selectedCategory.value == null) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(top: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: controller.clearForm,
                    child: const Text('Batal Edit'),
                  ),
                ),
              );
            }),
          ],
        ),
      );
}
