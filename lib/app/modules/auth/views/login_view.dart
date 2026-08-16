import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:green_shop/app/modules/auth/controllers/auth_controller.dart';
import 'package:green_shop/app/routes/app_routes.dart';
import 'package:green_shop/core/theme/app_theme.dart';
import 'package:green_shop/core/utils/app_notify.dart';
import 'package:green_shop/core/values/app_colors.dart';
import 'package:green_shop/core/widgets/app_scaffold.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final authController = Get.find<AuthController>();
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  bool rememberMe = false;
  bool isLoading = false;
  bool obscurePassword = true;

  Future<void> _submit() async {
    setState(() => isLoading = true);
    final error = await authController.login(
      usernameCtrl.text,
      passwordCtrl.text,
      rememberMe,
    );
    if (!mounted) return;
    setState(() => isLoading = false);
    if (error != null) {
      AppNotify.error('Gagal Login', error);
    } else {
      Get.offAllNamed(Routes.home);
    }
  }

  @override
  void dispose() {
    usernameCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(title: const Text('Login')),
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
                child: const Icon(Icons.eco, size: 44, color: AppColors.secondaryDark),
              ),
            ),
            const SizedBox(height: 14),
            Center(child: Text('Selamat Datang Kembali', style: AppTextStyles.handwritten(fontSize: 32, color: AppColors.textPrimary))),
            const SizedBox(height: 2),
            const Center(
              child: Text(
                'Masuk untuk mulai belanja di Green Shop',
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
              obscureText: obscurePassword,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                  onPressed: () => setState(() => obscurePassword = !obscurePassword),
                ),
              ),
            ),
            Row(
              children: [
                Checkbox(
                  value: rememberMe,
                  onChanged: (v) => setState(() => rememberMe = v ?? false),
                ),
                const Text('Ingat saya', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: isLoading ? null : _submit,
              child: isLoading
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.textOnDark),
                    )
                  : const Text('Login'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Get.toNamed(Routes.register),
              child: const Text('Belum punya akun? Daftar di sini'),
            ),
          ],
        ),
      ),
    );
  }
}
