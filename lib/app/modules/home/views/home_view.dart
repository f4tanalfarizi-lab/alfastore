import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/services/theme_service.dart';
import '../../../data/models/game_model.dart';
import '../../../routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alfastore', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          Obx(
            () => IconButton(
              tooltip: 'Ganti Tema',
              icon: Icon(
                Get.find<ThemeService>().isDark.value
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
              ),
              onPressed: Get.find<ThemeService>().toggle,
            ),
          ),
          IconButton(
            tooltip: 'Koleksi Saya',
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () => Get.toNamed(Routes.saved),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: controller.searchController,
              onChanged: (value) => controller.query.value = value,
              decoration: InputDecoration(
                hintText: 'Cari game favoritmu...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: Obx(
                  () => controller.query.value.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: controller.clearSearch,
                        ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: Obx(() {
              final genres = controller.genres;
              final selected = controller.selectedGenre.value;
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: genres.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) => ChoiceChip(
                  label: Text(genres[index]),
                  selected: selected == genres[index],
                  onSelected: (_) => controller.selectedGenre.value = genres[index],
                ),
              );
            }),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.fetchGames,
              child: Obx(() => _buildContent(context)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (controller.isLoading.value && controller.games.isEmpty) {
      return _buildLoading(context);
    }
    if (controller.errorMessage.value.isNotEmpty && controller.games.isEmpty) {
      return _buildMessage(
        Icons.wifi_off_rounded,
        controller.errorMessage.value,
        action: FilledButton.tonal(
          onPressed: controller.fetchGames,
          child: const Text('Coba Lagi'),
        ),
      );
    }
    final games = controller.filteredGames;
    if (games.isEmpty) {
      return _buildMessage(Icons.search_off_rounded, 'Game tidak ditemukan.');
    }
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: games.length,
      itemBuilder: (context, index) => _buildCard(context, games[index]),
    );
  }

  Widget _buildMessage(IconData icon, String message, {Widget? action}) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(32),
      children: [
        Icon(icon, size: 64),
        const SizedBox(height: 12),
        Text(message, textAlign: TextAlign.center),
        if (action != null) ...[const SizedBox(height: 16), Center(child: action)],
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Shimmer.fromColors(
      baseColor: scheme.surfaceContainerHighest,
      highlightColor: scheme.surfaceContainerLow,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 4,
        itemBuilder: (context, index) => Container(
          height: 220,
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, GameModel game) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: () => Get.toNamed(Routes.detail, arguments: game),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                game.thumbnail,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    const Center(child: Icon(Icons.image_not_supported_outlined)),
              ),
            ),
            ListTile(
              title: Text(game.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${game.genre} • ${game.platform}'),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
