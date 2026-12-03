import 'package:get/get.dart';

import '../core/middleware/auth_middleware.dart';
import '../data/repository/game_repository.dart';
import '../data/repository/saved_repository.dart';
import '../modules/detail/controllers/detail_controller.dart';
import '../modules/detail/views/detail_view.dart';
import '../modules/saved/controllers/saved_controller.dart';
import '../modules/saved/views/saved_view.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_views.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

abstract class Routes {
  static const home = '/home';
  static const login = '/login';
  static const register = '/register';
  static const detail = '/detail';
  static const saved = '/saved';
}

class AppPages {
  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: Routes.detail,
      page: () => const DetailView(),
      binding: BindingsBuilder(
        () => Get.lazyPut(() => DetailController(Get.find<GameRepository>(), SavedRepository())),
      ),
    ),
    GetPage(
      name: Routes.saved,
      page: () => const SavedView(),
      middlewares: [AuthMiddleware()],
      binding: BindingsBuilder(() => Get.lazyPut(() => SavedController(SavedRepository()))),
    ),
    GetPage(name: Routes.home, page: () => const HomeView(), binding: HomeBinding()),
    GetPage(name: Routes.login, page: () => const LoginView(), binding: LoginBinding()),
    GetPage(name: Routes.register, page: () => const RegisterView(), binding: RegisterBinding()),
  ];
}
