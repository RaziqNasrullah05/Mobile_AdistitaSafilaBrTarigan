import 'package:flutter/material.dart';
import 'package:green_shop/core/values/app_colors.dart';

/// Tampilan kosong bergaya organik (ikon dalam lingkaran sage pucat)
/// — dipakai saat katalog/kategori/produk masih kosong.
class EmptyState extends StatelessWidget {
  final String message;
  final IconData icon;

  const EmptyState({super.key, required this.message, this.icon = Icons.eco_outlined});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.secondaryLight.withOpacity(0.35),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 36, color: AppColors.secondaryDark),
            ),
            const SizedBox(height: 14),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
