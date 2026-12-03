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
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final searchController = TextEditingController();

  List<GameModel> get filteredGames {
    final keyword = query.value.trim().toLowerCase();
    return games.where((game) => game.title.toLowerCase().contains(keyword)).toList();
  }

  @override
  void onInit() {
    super.onInit();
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
