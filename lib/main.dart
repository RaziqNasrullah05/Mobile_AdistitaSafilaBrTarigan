import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/routes/app_pages.dart';
import 'package:green_shop/app/modules/auth/controllers/auth_controller.dart';
import 'package:green_shop/app/modules/category/controllers/category_controller.dart';
import 'package:green_shop/app/modules/product/controllers/product_controller.dart';
import 'package:green_shop/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // AuthController, CategoryController, dan ProductController bersifat
  // permanent (di-put sekali di sini, tidak pernah di-dispose GetX).
  // Ini penting: controller ini dipakai lintas halaman (Home, Settings,
  // Category, Product, ProductDetail) dan disimpan sebagai referensi
  // final di controller lain (mis. HomeController). Kalau didaftarkan
  // dengan fenix/lazyPut biasa, GetX bisa dispose instance lama saat
  // halaman terkait ditutup lalu membuat instance baru saat dibutuhkan
  // lagi -- sementara controller lain masih memegang referensi ke
  // instance LAMA yang sudah disposed (termasuk TextEditingController
  // di dalamnya), yang menyebabkan crash "used after being disposed".
  final authController = Get.put(AuthController(), permanent: true);
  await authController.loadSession();
  Get.put(CategoryController(), permanent: true);
  Get.put(ProductController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Green Shop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}
