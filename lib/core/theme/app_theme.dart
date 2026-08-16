import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:green_shop/core/values/app_colors.dart';

/// Tema "Earthy / Organic Natural" — coklat tanah, hijau sage, krem
/// kertas kraft. Body pakai font rounded-sans (Nunito) supaya tetap
/// terbaca jelas; aksen judul/brand pakai font handwritten (Caveat)
/// di bagian-bagian tertentu (lihat [AppTextStyles]).
class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.light);
    final bodyFont = GoogleFonts.nunitoTextTheme(base.textTheme);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        onPrimary: AppColors.textOnDark,
        secondary: AppColors.secondary,
        onSecondary: AppColors.textPrimary,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
        error: AppColors.error,
        onError: AppColors.textOnDark,
      ),
      textTheme: bodyFont.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      splashColor: AppColors.secondary.withOpacity(0.15),
      highlightColor: AppColors.secondary.withOpacity(0.08),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnDark,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.quicksand(
          color: AppColors.textOnDark,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: const IconThemeData(color: AppColors.textOnDark),
        actionsIconTheme: const IconThemeData(color: AppColors.textOnDark),
      ),

      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.kraft, width: 1.2),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnDark,
          disabledBackgroundColor: AppColors.primary.withOpacity(0.4),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          textStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.4),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
          textStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.secondaryDark,
          textStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: GoogleFonts.nunito(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
        hintStyle: GoogleFonts.nunito(color: AppColors.textSecondary.withOpacity(0.7)),
        prefixIconColor: AppColors.primary,
        suffixIconColor: AppColors.textSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border, width: 1.3),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border, width: 1.3),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.error, width: 1.4),
        ),
      ),

      chipTheme: base.chipTheme.copyWith(
        backgroundColor: AppColors.backgroundAlt,
        selectedColor: AppColors.secondary,
        disabledColor: AppColors.backgroundAlt,
        labelStyle: GoogleFonts.nunito(color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 13),
        secondaryLabelStyle: GoogleFonts.nunito(color: AppColors.textOnDark, fontWeight: FontWeight.w700, fontSize: 13),
        side: const BorderSide(color: AppColors.kraft, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),

      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.textOnDark,
        unselectedLabelColor: AppColors.textOnDark.withOpacity(0.6),
        labelStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 14),
        unselectedLabelStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w600, fontSize: 14),
        indicatorColor: AppColors.gold,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
      ),

      dividerTheme: const DividerThemeData(color: AppColors.divider, thickness: 1, space: 24),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? AppColors.secondaryDark : AppColors.surface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? AppColors.secondaryLight : AppColors.kraft,
        ),
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? AppColors.secondaryDark : Colors.transparent,
        ),
        checkColor: const WidgetStatePropertyAll(AppColors.textOnDark),
        side: const BorderSide(color: AppColors.primary, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.kraft, width: 1),
        ),
        textStyle: GoogleFonts.nunito(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        titleTextStyle: GoogleFonts.quicksand(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w800,
          fontSize: 18,
        ),
        contentTextStyle: GoogleFonts.nunito(color: AppColors.textSecondary, fontSize: 14.5),
      ),

      listTileTheme: ListTileThemeData(
        iconColor: AppColors.primary,
        textColor: AppColors.textPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.primary),
    );
  }
}

/// Gaya teks tambahan yang dipakai manual di berbagai halaman —
/// terpisah dari [ThemeData] karena hanya dipakai di bagian tertentu
/// (bukan gaya default semua Text), sesuai konsep "handwritten di
/// beberapa bagian" saja.
class AppTextStyles {
  AppTextStyles._();

  /// Font handwritten untuk wordmark "Green Shop", judul seksi besar,
  /// dan label dekoratif (mis. label harga di kartu produk).
  static TextStyle handwritten({
    double fontSize = 26,
    Color color = AppColors.textOnDark,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return GoogleFonts.caveat(fontSize: fontSize, color: color, fontWeight: fontWeight, height: 1);
  }

  /// Judul seksi dalam body (mis. "Katalog Produk", "Kategori").
  static TextStyle sectionTitle({Color color = AppColors.textPrimary}) {
    return GoogleFonts.quicksand(fontSize: 17, fontWeight: FontWeight.w800, color: color);
  }

  /// Harga produk — sedikit lebih besar & tegas, warna terracotta.
  static TextStyle price({double fontSize = 15}) {
    return GoogleFonts.quicksand(fontSize: fontSize, fontWeight: FontWeight.w800, color: AppColors.accentDark);
  }
}
