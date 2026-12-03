import '../../core/network/dio_client.dart';
import '../models/game_model.dart';

class GameRemoteDataSource {
  final DioClient _client;

  GameRemoteDataSource(this._client);

  Future<List<GameModel>> fetchGames() async {
    final response = await _client.get('/games');
    final data = response.data;
    if (data is! List) return [];
    return data.whereType<Map<String, dynamic>>().map(GameModel.fromJson).toList();
  }

  Future<String> fetchDescription(int id) async {
    final response = await _client.get('/game', query: {'id': id});
    final data = response.data;
    if (data is Map<String, dynamic>) return data['description']?.toString() ?? '';
    return '';
  }
}
