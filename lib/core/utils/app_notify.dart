import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/core/values/app_colors.dart';

/// Pengganti Get.snackbar().
///
/// Get.snackbar() dari GetX punya bug lama yang sampai sekarang belum
/// diperbaiki di library-nya sendiri: kalau Get.dialog()/Get.back()
/// dipanggil SELAGI snackbar masih dalam proses animasi keluar,
/// AnimationController internal snackbar itu bisa diakses setelah
/// disposed -> crash (lihat laporan resmi di GitHub jonataslaw/getx,
/// issue #2196, #2257, #3055, #748 -- semuanya soal race condition yang
/// sama, masih terbuka/belum ada fix permanen). Get.closeAllSnackbars()
/// juga cuma membatalkan ANTREAN snackbar berikutnya, bukan langsung
/// menghilangkan snackbar yang SEDANG tampil di layar.
///
/// ScaffoldMessenger bawaan Flutter sepenuhnya terpisah dari sistem
/// overlay/dialog GetX, jadi tidak kena masalah ini sama sekali. Dipakai
/// di sini sebagai pengganti total, bukan sekadar tambahan guard.
class AppNotify {
  static void success(String title, String message) {
    _show(title, message, background: AppColors.secondaryDark);
  }

  static void error(String title, String message) {
    _show(title, message, background: AppColors.error);
  }

  static void info(String title, String message) {
    _show(title, message, background: AppColors.primaryDark);
  }

  static void _show(String title, String message, {required Color background}) {
    final context = Get.context;
    if (context == null) return;
    final messenger = ScaffoldMessenger.of(context);
    // Langsung hilangkan notifikasi sebelumnya (kalau ada) supaya tidak
    // mengantre lama, lalu tampilkan yang baru.
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: background,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            Text(message, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
