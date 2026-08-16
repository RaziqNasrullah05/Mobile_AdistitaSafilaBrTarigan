import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/settings/controllers/settings_controller.dart';
import 'package:green_shop/app/routes/app_routes.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/widgets/app_scaffold.dart';
import 'package:green_shop/core/widgets/empty_state.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: Obx(() {
        final user = controller.authController.currentUser.value;
        if (user == null) {
          return const EmptyState(message: 'Anda belum login', icon: Icons.person_outline);
        }
        final isAdmin = user.isAdmin;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.35),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person, color: AppColors.textOnDark, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.username, style: AppTextStyles.handwritten(fontSize: 24)),
                        const SizedBox(height: 2),
                        Text(
                          isAdmin ? 'Admin' : 'Pelanggan',
                          style: const TextStyle(color: AppColors.textOnDark, fontSize: 12.5, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Card(
              child: SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                title: const Text('Anda adalah Admin?', style: TextStyle(fontWeight: FontWeight.w700)),
                subtitle: const Text('Aktifkan untuk mengelola kategori & produk', style: TextStyle(fontSize: 12)),
                secondary: const Icon(Icons.admin_panel_settings_outlined, color: AppColors.primary),
                value: isAdmin,
                onChanged: (value) {
                  if (value) {
                    controller.confirmBecomeAdmin();
                  } else {
                    controller.confirmExitAdmin();
                  }
                },
              ),
            ),
            if (isAdmin) ...[
              const SizedBox(height: 18),
              Text('Menu Admin', style: AppTextStyles.sectionTitle()),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.category_outlined, color: AppColors.primary),
                      title: const Text('Kelola Kategori', style: TextStyle(fontWeight: FontWeight.w700)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Get.toNamed(Routes.category),
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    ListTile(
                      leading: const Icon(Icons.inventory_2_outlined, color: AppColors.primary),
                      title: const Text('Kelola Produk', style: TextStyle(fontWeight: FontWeight.w700)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Get.toNamed(Routes.product),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 18),
            Card(
              child: ListTile(
                leading: const Icon(Icons.logout, color: AppColors.error),
                title: const Text('Logout', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700)),
                onTap: controller.confirmLogout,
              ),
            ),
          ],
        );
      }),
    );
  }
}
