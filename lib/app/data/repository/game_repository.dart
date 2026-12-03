import 'package:hive_ce/hive.dart';

import '../../core/network/dio_client.dart';
import '../../core/network/result.dart';
import '../models/game_model.dart';
import '../remote/game_remote_datasource.dart';

class GameRepository {
  final GameRemoteDataSource _remote;

  GameRepository(this._remote);

  static const String cacheBox = 'games_box';

  List<GameModel> cachedGames() => Hive.box<GameModel>(cacheBox).values.toList();

  Future<Result<List<GameModel>>> fetchGames() async {
    try {
      final games = await _remote.fetchGames();
      if (games.isNotEmpty) {
        final box = Hive.box<GameModel>(cacheBox);
        await box.clear();
        await box.putAll({for (final game in games) game.id: game});
      }
      return Success(games);
    } catch (e) {
      return Failure(DioClient.errorMessage(e));
    }
  }

  Future<Result<String>> fetchDescription(int id) async {
    try {
      return Success(await _remote.fetchDescription(id));
    } catch (e) {
      return Failure(DioClient.errorMessage(e));
    }
  }
}
