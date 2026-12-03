import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../routes/app_pages.dart';

abstract class AuthFormController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isPasswordHidden = true.obs;
  final isLoading = false.obs;

  Future<void> authenticate();

  void togglePassword() => isPasswordHidden.toggle();

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email wajib diisi';
    if (!RegExp(r'^[\w.%+-]+@[\w.-]+\.[a-zA-Z]{2,}$').hasMatch(email)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Kata sandi wajib diisi';
    if (value.length < 6) return 'Kata sandi minimal 6 karakter';
    return null;
  }

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    isLoading.value = true;
    try {
      await authenticate();
      final route = AuthService.to.redirectRoute;
      final arguments = AuthService.to.redirectArguments;
      AuthService.to.redirectRoute = null;
      AuthService.to.redirectArguments = null;
      Get.offAllNamed(Routes.home);
      if (route != null && route != Routes.home) {
        Get.toNamed(route, arguments: arguments);
      }
    } catch (e) {
      Get.snackbar(
        'Gagal',
        AuthService.errorMessage(e),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

class LoginController extends AuthFormController {
  @override
  Future<void> authenticate() {
    return AuthService.to.login(emailController.text, passwordController.text);
  }
}

class RegisterController extends AuthFormController {
  final confirmController = TextEditingController();

  String? validateConfirm(String? value) {
    if (value != passwordController.text) return 'Konfirmasi kata sandi tidak cocok';
    return null;
  }

  @override
  Future<void> authenticate() {
    return AuthService.to.register(emailController.text, passwordController.text);
  }

  @override
  void onClose() {
    confirmController.dispose();
    super.onClose();
  }
}
