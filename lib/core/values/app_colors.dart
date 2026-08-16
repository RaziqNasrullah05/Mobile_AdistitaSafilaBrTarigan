import 'package:flutter/material.dart';

/// Palet warna "Earthy / Organic Natural" untuk Green Shop.
/// Coklat tanah, hijau sage, krem kertas kraft — cocok untuk produk
/// organik, kerajinan, dan tema eco-friendly.
class AppColors {
  AppColors._();

  // --- Latar (kertas kraft & krem) ---
  static const background = Color(0xFFF3EAD6); // krem kertas kraft
  static const backgroundAlt = Color(0xFFEADFC4); // krem lebih gelap, panel sekunder
  static const surface = Color(0xFFFBF6EA); // permukaan kartu, krem terang
  static const kraft = Color(0xFFD9C6A0); // aksen kertas kraft / border

  // --- Coklat tanah (primary) ---
  static const primary = Color(0xFF6F4E37); // coklat kopi
  static const primaryDark = Color(0xFF4A3324); // coklat tua (appbar, teks tebal)
  static const primaryLight = Color(0xFF8C6748); // coklat muda

  // --- Hijau sage (secondary) ---
  static const secondary = Color(0xFF8A9A5B); // hijau sage
  static const secondaryDark = Color(0xFF5F7343); // hijau sage tua
  static const secondaryLight = Color(0xFFB8C596); // hijau sage muda

  // --- Terracotta (aksen / harga / highlight) ---
  static const accent = Color(0xFFBF6A3A); // terracotta
  static const accentDark = Color(0xFF9C4F26);

  // --- Teks ---
  static const textPrimary = Color(0xFF3E2C1F); // coklat gelap hampir hitam
  static const textSecondary = Color(0xFF7C6A54); // coklat abu, teks sekunder
  static const textOnDark = Color(0xFFF6EFE0); // krem, di atas warna gelap

  // --- Status ---
  static const success = Color(0xFF6B8E4E);
  static const error = Color(0xFFB0492C);
  static const warning = Color(0xFFCC9A3D);
  static const gold = Color(0xFFD9A441); // bintang rating

  // --- Border / garis ---
  static const border = Color(0xFFCDB88F);
  static const divider = Color(0xFFDDD0B4);
}
