import 'dart:io';
import 'package:flutter/material.dart';
import 'package:green_shop/app/data/models/product_model.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/utils/currency_util.dart';
import 'package:green_shop/core/values/app_colors.dart';

/// Gambar produk dengan fallback ikon daun kalau file gambar tidak ada.
class _ProductImage extends StatelessWidget {
  final String? imagePath;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;

  const _ProductImage({
    required this.imagePath,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && File(imagePath!).existsSync();
    return ClipRRect(
      borderRadius: borderRadius,
      child: hasImage
          ? Image.file(File(imagePath!), width: width, height: height, fit: BoxFit.cover)
          : Container(
              width: width,
              height: height,
              color: AppColors.backgroundAlt,
              child: const Icon(Icons.eco_outlined, size: 32, color: AppColors.secondaryDark),
            ),
    );
  }
}

/// Tag kategori kecil bergaya "label kraft" — dipakai di kartu & list.
class CategoryTag extends StatelessWidget {
  final String label;
  const CategoryTag({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.secondaryLight.withOpacity(0.45),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondaryDark.withOpacity(0.3), width: 0.8),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.secondaryDark),
      ),
    );
  }
}

/// Kartu produk tampilan Grid — gambar, nama, harga, kategori.
class ProductGridCard extends StatelessWidget {
  final ProductModel product;
  final String categoryName;
  final VoidCallback onTap;

  const ProductGridCard({
    super.key,
    required this.product,
    required this.categoryName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.15,
              child: _ProductImage(imagePath: product.image),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(CurrencyUtil.formatRupiah(product.price), style: AppTextStyles.price()),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(child: CategoryTag(label: categoryName)),
                      const SizedBox(width: 4),
                      const Icon(Icons.star_rounded, color: AppColors.gold, size: 14),
                      const SizedBox(width: 1),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
                      ),
                    ],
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

/// Kartu produk tampilan List — gambar di kiri, info di kanan.
class ProductListCard extends StatelessWidget {
  final ProductModel product;
  final String categoryName;
  final VoidCallback onTap;

  const ProductListCard({
    super.key,
    required this.product,
    required this.categoryName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProductImage(
                imagePath: product.image,
                width: 78,
                height: 78,
                borderRadius: BorderRadius.circular(12),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 5),
                    Text(CurrencyUtil.formatRupiah(product.price), style: AppTextStyles.price()),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        CategoryTag(label: categoryName),
                        const SizedBox(width: 8),
                        const Icon(Icons.star_rounded, color: AppColors.gold, size: 14),
                        const SizedBox(width: 1),
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
