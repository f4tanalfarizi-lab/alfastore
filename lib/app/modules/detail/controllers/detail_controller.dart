import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/result.dart';
import '../../../core/services/auth_service.dart';
import '../../../data/models/game_model.dart';
import '../../../data/repository/game_repository.dart';
import '../../../data/repository/saved_repository.dart';
import '../../../routes/app_pages.dart';

class DetailController extends GetxController {
  final GameRepository _games;
  final SavedRepository _saved;

  DetailController(this._games, this._saved);

  late final GameModel game;
  final description = ''.obs;
  final isSaving = false.obs;
  final noteController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    game = Get.arguments as GameModel;
    description.value = game.shortDescription;
    _loadDescription();
  }

  Future<void> _loadDescription() async {
    final result = await _games.fetchDescription(game.id);
    if (result case Success(data: final text) when text.isNotEmpty) {
      description.value = text.replaceAll(RegExp(r'<[^>]*>'), '');
    }
  }

  Future<void> save() async {
    if (!AuthService.to.isLoggedIn) {
      AuthService.to.redirectRoute = Routes.detail;
      AuthService.to.redirectArguments = game;
      Get.toNamed(Routes.login);
      return;
    }
    isSaving.value = true;
    try {
      await _saved.save(AuthService.to.uid, game, noteController.text.trim());
      _notify('Tersimpan', '${game.title} masuk ke koleksimu.');
    } catch (_) {
      _notify('Gagal Menyimpan', 'Periksa koneksi internet lalu coba lagi.');
    } finally {
      isSaving.value = false;
    }
  }

  void _notify(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    noteController.dispose();
    super.onClose();
  }
}
