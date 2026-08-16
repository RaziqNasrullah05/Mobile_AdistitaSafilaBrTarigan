import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/data/models/product_model.dart';
import 'package:green_shop/app/modules/auth/controllers/auth_controller.dart';
import 'package:green_shop/app/modules/product/controllers/product_controller.dart';
import 'package:green_shop/app/routes/app_routes.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/utils/currency_util.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/widgets/app_scaffold.dart';
import 'package:green_shop/core/widgets/empty_state.dart';
import 'package:green_shop/core/widgets/product_card.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final productController = Get.find<ProductController>();

    if (!authController.isLoggedIn) {
      return AppScaffold(
        appBar: AppBar(title: const Text('Detail Produk')),
        body: const EmptyState(
          message: 'Silakan login untuk melihat detail produk',
          icon: Icons.lock_outline,
        ),
      );
    }

    final product = Get.arguments as ProductModel;
    final category = productController.categories.firstWhereOrNull((c) => c.id == product.categoryId);
    final hasImage = product.image != null && File(product.image!).existsSync();

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        actions: [
          // Ganti gambar/edit produk hanya lewat Form Edit Produk (admin).
          if (authController.isAdmin)
            IconButton(
              tooltip: 'Edit Produk',
              icon: const Icon(Icons.edit),
              onPressed: () {
                productController.setFormForEdit(product);
                Get.toNamed(Routes.product);
              },
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                hasImage
                    ? Image.file(File(product.image!), width: double.infinity, height: 260, fit: BoxFit.cover)
                    : Container(
                        height: 260,
                        width: double.infinity,
                        color: AppColors.backgroundAlt,
                        child: const Icon(Icons.eco_outlined, size: 60, color: AppColors.secondaryDark),
                      ),
                Positioned(
                  top: 14,
                  left: 14,
                  child: CategoryTag(label: category?.name ?? 'Tanpa kategori'),
                ),
              ],
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
              ),
              transform: Matrix4.translationValues(0, -20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: AppColors.gold, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textSecondary),
                      ),
                      const SizedBox(width: 14),
                      Icon(Icons.inventory_2_outlined, size: 17, color: AppColors.textSecondary.withOpacity(0.8)),
                      const SizedBox(width: 4),
                      Text('Stok: ${product.stock}', style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(CurrencyUtil.formatRupiah(product.price), style: AppTextStyles.price(fontSize: 24)),
                  const Divider(height: 32),
                  Row(
                    children: [
                      const Icon(Icons.description_outlined, size: 18, color: AppColors.secondaryDark),
                      const SizedBox(width: 6),
                      Text('Deskripsi', style: AppTextStyles.sectionTitle()),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description.isEmpty ? '-' : product.description,
                    style: const TextStyle(color: AppColors.textSecondary, height: 1.5, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
