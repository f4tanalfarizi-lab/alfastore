class GameModel {
  final int id;
  final String title;
  final String thumbnail;
  final String shortDescription;
  final String genre;
  final String platform;
  final String publisher;
  final String releaseDate;

  const GameModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.shortDescription,
    required this.genre,
    required this.platform,
    required this.publisher,
    required this.releaseDate,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    String text(String key, [String fallback = '-']) {
      final value = json[key]?.toString().trim() ?? '';
      return value.isEmpty ? fallback : value;
    }

    return GameModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: text('title', 'Tanpa Judul'),
      thumbnail: text('thumbnail', ''),
      shortDescription: text('short_description', 'Belum ada deskripsi.'),
      genre: text('genre', 'Lainnya'),
      platform: text('platform'),
      publisher: text('publisher'),
      releaseDate: text('release_date'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnail': thumbnail,
      'short_description': shortDescription,
      'genre': genre,
      'platform': platform,
      'publisher': publisher,
      'release_date': releaseDate,
    };
  }
}
