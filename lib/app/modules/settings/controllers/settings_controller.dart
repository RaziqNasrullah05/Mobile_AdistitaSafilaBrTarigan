import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/auth/controllers/auth_controller.dart';
import 'package:green_shop/app/routes/app_routes.dart';
import 'package:green_shop/core/utils/app_notify.dart';

class SettingsController extends GetxController {
  final authController = Get.find<AuthController>();

  // Guard yang tetap TRUE selama seluruh proses konfirmasi berjalan --
  // termasuk proses async (DB write) di balik tombol "Ya", bukan cuma
  // selama dialog tampil di layar.
  //
  // Sebelumnya guard direset begitu dialog DITUTUP (lewat whenComplete
  // pada Get.dialog()), padahal proses setAdminStatus()/logout() di
  // baliknya masih jalan beberapa saat lagi setelah Get.back(). Kalau
  // user tap ulang di jendela waktu itu (switch belum keliatan berubah,
  // jadi wajar dikira tap pertama belum kena), guard sudah kepalang
  // direset -> dialog kedua numpuk di atas proses yang masih berjalan.
  //
  // Sekarang direset EKSPLISIT di titik yang tepat: langsung untuk
  // "Tidak", dan SETELAH proses async selesai untuk "Ya". Dialog juga
  // dikunci dari tombol back Android & tap di luar (PopScope
  // canPop:false + barrierDismissible:false) supaya satu-satunya jalan
  // keluar memang lewat salah satu tombol itu -- guard dijamin selalu
  // direset dengan benar, tidak ada jalur bocor.
  bool _isBusy = false;

  void confirmBecomeAdmin() {
    if (_isBusy) return;
    _isBusy = true;
    Get.dialog(
      PopScope(
        canPop: false,
        child: AlertDialog(
          title: const Text('Jadi Admin?'),
          content: const Text('Anda akan mendapat akses Kelola Kategori & Kelola Produk. Lanjutkan?'),
          actions: [
            TextButton(
              onPressed: () {
                _isBusy = false;
                Get.back();
              },
              child: const Text('Tidak'),
            ),
            ElevatedButton(
              onPressed: () async {
                Get.back();
                await authController.setAdminStatus(true);
                _isBusy = false;
                AppNotify.success('Sukses', 'Anda sekarang Admin');
              },
              child: const Text('Ya'),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  void confirmExitAdmin() {
    if (_isBusy) return;
    _isBusy = true;
    Get.dialog(
      PopScope(
        canPop: false,
        child: AlertDialog(
          title: const Text('Keluar dari Admin'),
          content: const Text('Anda akan kehilangan akses Kelola Kategori & Kelola Produk. Lanjutkan?'),
          actions: [
            TextButton(
              onPressed: () {
                _isBusy = false;
                Get.back();
              },
              child: const Text('Tidak'),
            ),
            ElevatedButton(
              onPressed: () async {
                Get.back();
                await authController.setAdminStatus(false);
                _isBusy = false;
                AppNotify.success('Sukses', 'Anda keluar dari mode Admin');
              },
              child: const Text('Ya'),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  void confirmLogout() {
    if (_isBusy) return;
    _isBusy = true;
    Get.dialog(
      PopScope(
        canPop: false,
        child: AlertDialog(
          title: const Text('Logout'),
          content: const Text('Yakin ingin logout?'),
          actions: [
            TextButton(
              onPressed: () {
                _isBusy = false;
                Get.back();
              },
              child: const Text('Tidak'),
            ),
            ElevatedButton(
              onPressed: () async {
                Get.back();
                await authController.logout();
                _isBusy = false;
                Get.offAllNamed(Routes.home);
              },
              child: const Text('Ya, Logout'),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }
}
