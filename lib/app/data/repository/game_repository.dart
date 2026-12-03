import '../../core/network/dio_client.dart';
import '../../core/network/result.dart';
import '../models/game_model.dart';
import '../remote/game_remote_datasource.dart';

class GameRepository {
  final GameRemoteDataSource _remote;

  GameRepository(this._remote);

  Future<Result<List<GameModel>>> fetchGames() async {
    try {
      return Success(await _remote.fetchGames());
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
