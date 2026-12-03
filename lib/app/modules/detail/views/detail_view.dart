import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final game = controller.game;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Game')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                game.thumbnail,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    const Center(child: Icon(Icons.image_not_supported_outlined)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(game.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text(game.genre)),
              Chip(label: Text(game.platform)),
            ],
          ),
          const SizedBox(height: 8),
          Text('Penerbit: ${game.publisher}'),
          Text('Rilis: ${game.releaseDate}'),
          const SizedBox(height: 16),
          Obx(() => Text(controller.description.value, style: const TextStyle(height: 1.5))),
          const SizedBox(height: 20),
          TextField(
            controller: controller.noteController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Catatan pribadi',
              hintText: 'Contoh: mainkan akhir pekan',
            ),
          ),
          const SizedBox(height: 14),
          Obx(
            () => FilledButton.icon(
              onPressed: controller.isSaving.value ? null : controller.save,
              icon: const Icon(Icons.bookmark_add_outlined),
              label: const Text('Simpan ke Koleksi'),
            ),
          ),
        ],
      ),
    );
  }
}
