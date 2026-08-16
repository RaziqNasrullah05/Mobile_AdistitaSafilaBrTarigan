import 'package:flutter/material.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/theme/app_theme.dart';

/// Judul seksi bergaya "label kraft" — ikon daun kecil + garis bawah
/// putus-putus tipis, dipakai berulang di Home, Kelola Kategori, dsb.
class SectionHeading extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget? trailing;

  const SectionHeading({super.key, required this.title, this.icon = Icons.eco, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.secondaryDark),
        const SizedBox(width: 6),
        Text(title, style: AppTextStyles.sectionTitle()),
        const Spacer(),
        if (trailing != null) trailing!,
      ],
    );
  }
}
