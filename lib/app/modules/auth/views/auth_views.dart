import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../controllers/auth_form_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      controller: controller,
      title: 'Selamat Datang',
      subtitle: 'Masuk untuk menyimpan game incaranmu.',
      buttonLabel: 'Masuk',
      footerLabel: 'Belum punya akun? Daftar',
      onFooter: () => Get.toNamed(Routes.register),
    );
  }
}

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      controller: controller,
      title: 'Buat Akun',
      subtitle: 'Daftar gratis di Alfastore.',
      buttonLabel: 'Daftar',
      footerLabel: 'Sudah punya akun? Masuk',
      onFooter: () => Get.back(),
      extraField: Obx(
        () => TextFormField(
          controller: controller.confirmController,
          validator: controller.validateConfirm,
          obscureText: controller.isPasswordHidden.value,
          decoration: const InputDecoration(
            labelText: 'Konfirmasi Kata Sandi',
            prefixIcon: Icon(Icons.lock_reset_rounded),
          ),
        ),
      ),
    );
  }
}

class AuthLayout extends StatelessWidget {
  final AuthFormController controller;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final String footerLabel;
  final VoidCallback onFooter;
  final Widget? extraField;

  const AuthLayout({
    super.key,
    required this.controller,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.footerLabel,
    required this.onFooter,
    this.extraField,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: controller.formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.sports_esports_rounded, size: 72, color: theme.colorScheme.primary),
                const SizedBox(height: 16),
                Text(title, textAlign: TextAlign.center, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 6),
                Text(subtitle, textAlign: TextAlign.center),
                const SizedBox(height: 28),
                TextFormField(
                  controller: controller.emailController,
                  validator: controller.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                ),
                const SizedBox(height: 14),
                Obx(
                  () => TextFormField(
                    controller: controller.passwordController,
                    validator: controller.validatePassword,
                    obscureText: controller.isPasswordHidden.value,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordHidden.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: controller.togglePassword,
                      ),
                    ),
                  ),
                ),
                if (extraField != null) ...[const SizedBox(height: 14), extraField!],
                const SizedBox(height: 24),
                Obx(
                  () => FilledButton(
                    onPressed: controller.isLoading.value ? null : controller.submit,
                    child: controller.isLoading.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Text(buttonLabel),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(onPressed: onFooter, child: Text(footerLabel)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
