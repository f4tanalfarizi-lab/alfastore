import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/result.dart';
import '../../../data/models/game_model.dart';
import '../../../data/repository/game_repository.dart';

class HomeController extends GetxController {
  final GameRepository _repository;

  HomeController(this._repository);

  final games = <GameModel>[].obs;
  final query = ''.obs;
  final selectedGenre = 'Semua'.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final searchController = TextEditingController();

  List<GameModel> get filteredGames {
    final keyword = query.value.trim().toLowerCase();
    final genre = selectedGenre.value;
    return games.where((game) {
      final matchGenre = genre == 'Semua' || game.genre == genre;
      return matchGenre && game.title.toLowerCase().contains(keyword);
    }).toList();
  }

  List<String> get genres {
    final names = games.map((game) => game.genre).toSet().toList()..sort();
    return ['Semua', ...names];
  }

  @override
  void onInit() {
    super.onInit();
    games.assignAll(_repository.cachedGames());
    fetchGames();
  }

  Future<void> fetchGames() async {
    isLoading.value = true;
    errorMessage.value = '';
    switch (await _repository.fetchGames()) {
      case Success(data: final data):
        games.assignAll(data);
      case Failure(message: final message):
        errorMessage.value = message;
        if (games.isNotEmpty) {
          Get.snackbar(
            'Mode Offline',
            'Menampilkan data yang tersimpan di perangkat.',
            snackPosition: SnackPosition.BOTTOM,
            margin: const EdgeInsets.all(16),
          );
        }
    }
    isLoading.value = false;
  }

  void clearSearch() {
    searchController.clear();
    query.value = '';
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
