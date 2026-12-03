import 'package:get/get.dart';

import '../../../core/network/dio_client.dart';
import '../../../data/remote/game_remote_datasource.dart';
import '../../../data/repository/game_repository.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(GameRepository(GameRemoteDataSource(DioClient())), permanent: true);
    Get.lazyPut<HomeController>(() => HomeController(Get.find<GameRepository>()));
  }
}
