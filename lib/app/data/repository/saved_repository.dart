import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/game_model.dart';

class SavedGame {
  final String docId;
  final String title;
  final String thumbnail;
  final String genre;
  final String note;

  const SavedGame({
    required this.docId,
    required this.title,
    required this.thumbnail,
    required this.genre,
    required this.note,
  });

  factory SavedGame.fromMap(String docId, Map<String, dynamic> map) {
    return SavedGame(
      docId: docId,
      title: map['title']?.toString() ?? 'Tanpa Judul',
      thumbnail: map['thumbnail']?.toString() ?? '',
      genre: map['genre']?.toString() ?? '-',
      note: map['note']?.toString() ?? '',
    );
  }
}

class SavedRepository {
  CollectionReference<Map<String, dynamic>> get _collection =>
      FirebaseFirestore.instance.collection('saved_games');

  Future<void> save(String uid, GameModel game, String note) {
    return _collection
        .doc('${uid}_${game.id}')
        .set({
          ...game.toJson(),
          'uid': uid,
          'note': note,
          'savedAt': DateTime.now().toIso8601String(),
        })
        .timeout(const Duration(seconds: 15));
  }

  Stream<List<SavedGame>> watch(String uid) {
    return _collection
        .where('uid', isEqualTo: uid)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) => SavedGame.fromMap(doc.id, doc.data())).toList(),
        );
  }

  Future<void> delete(String docId) => _collection.doc(docId).delete();
}
