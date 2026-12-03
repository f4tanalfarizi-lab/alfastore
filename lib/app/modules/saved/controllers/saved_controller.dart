import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../data/repository/saved_repository.dart';
import '../../../routes/app_pages.dart';

class SavedController extends GetxController {
  final SavedRepository _repository;

  SavedController(this._repository);

  final items = <SavedGame>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  StreamSubscription<List<SavedGame>>? _subscription;

  @override
  void onInit() {
    super.onInit();
    _subscription = _repository
        .watch(AuthService.to.uid)
        .listen(
          (data) {
            items.assignAll(data);
            isLoading.value = false;
          },
          onError: (_) {
            errorMessage.value = 'Gagal memuat koleksi.';
            isLoading.value = false;
          },
        );
  }

  Future<void> delete(SavedGame item) async {
    await _repository.delete(item.docId);
    Get.snackbar(
      'Dihapus',
      '${item.title} dikeluarkan dari koleksi.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  Future<void> logout() async {
    await _subscription?.cancel();
    await AuthService.to.logout();
    Get.offAllNamed(Routes.home);
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
