import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/auth/controllers/auth_controller.dart';
import 'package:green_shop/app/modules/product/controllers/product_controller.dart';
import 'package:green_shop/app/modules/category/controllers/category_controller.dart';
import 'package:green_shop/app/data/models/product_model.dart';
import 'package:green_shop/app/routes/app_routes.dart';

class HomeController extends GetxController {
  final authController = Get.find<AuthController>();
  final productController = Get.find<ProductController>();
  final categoryController = Get.find<CategoryController>();

  // Toggle tampilan katalog: true = Grid, false = List.
  var isGridView = true.obs;

  void toggleViewMode() => isGridView.value = !isGridView.value;

  @override
  void onInit() {
    super.onInit();
    // PENTING: HomeController dibuat lewat lazyPut, jadi onInit() ini
    // baru jalan pas HomeView pertama kali akses `controller` -- yang
    // kejadian DI TENGAH proses build() milik HomeView sendiri (lewat
    // salah satu Obx). Kalau fetchProducts()/fetchCategories() dipanggil
    // langsung di sini, baris pertamanya (isLoading.value = true) jalan
    // SINKRON masih di dalam build phase itu. Ini biasanya aman kalau
    // Home baru pertama kali dibuka, tapi begitu ada transisi rute yang
    // tumpang tindih (mis. Get.offAllNamed setelah login/logout, di mana
    // Home lama & baru sempat sama-sama dalam proses build), mutasi
    // reaktif sinkron ini bisa nabrak Obx lain yang bukan keturunan
    // langsungnya -> "setState() called during build".
    //
    // Fix: tunda ke addPostFrameCallback supaya baru jalan SETELAH frame
    // saat ini selesai total, di luar build phase mana pun.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      productController.fetchProducts();
      categoryController.fetchCategories();
    });
  }

  // Guest hanya boleh scroll katalog. Aksi lain (search, filter, buka
  // detail produk) wajib login dulu.
  void onSearchChanged(String value) {
    if (!authController.ensureLoggedIn()) return;
    productController.searchProducts(value);
  }

  void onCategoryTap(int? categoryId) {
    if (!authController.ensureLoggedIn()) return;
    productController.filterByCategory(categoryId);
  }

  void onProductTap(ProductModel product) {
    if (!authController.ensureLoggedIn()) return;
    Get.toNamed(Routes.productDetail, arguments: product);
  }
}
