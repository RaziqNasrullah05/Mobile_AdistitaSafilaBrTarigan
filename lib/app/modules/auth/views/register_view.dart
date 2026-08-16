import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/auth/controllers/auth_controller.dart';
import 'package:green_shop/app/routes/app_routes.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/utils/app_notify.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/widgets/app_scaffold.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({Key? key}) : super(key: key);

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final authController = Get.find<AuthController>();
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  bool isLoading = false;

  Future<void> _submit() async {
    setState(() => isLoading = true);
    final error = await authController.register(
      usernameCtrl.text,
      passwordCtrl.text,
      confirmCtrl.text,
    );
    if (!mounted) return;
    setState(() => isLoading = false);
    if (error != null) {
      AppNotify.error('Gagal Daftar', error);
    } else {
      AppNotify.success('Sukses', 'Akun berhasil dibuat, silakan login');
      Get.offNamed(Routes.login);
    }
  }

  @override
  void dispose() {
    usernameCtrl.dispose();
    passwordCtrl.dispose();
    confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.spa_outlined, size: 44, color: AppColors.secondaryDark),
              ),
            ),
            const SizedBox(height: 14),
            Center(child: Text('Bergabung dengan Kami', style: AppTextStyles.handwritten(fontSize: 32, color: AppColors.textPrimary))),
            const SizedBox(height: 2),
            const Center(
              child: Text(
                'Buat akun baru untuk mulai belanja organik',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 28),
            TextField(
              controller: usernameCtrl,
              decoration: const InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person_outline)),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: confirmCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Konfirmasi Password', prefixIcon: Icon(Icons.lock_reset_outlined)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : _submit,
              child: isLoading
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.textOnDark),
                    )
                  : const Text('Daftar'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Sudah punya akun? Login'),
            ),
          ],
        ),
      ),
    );
  }
}
