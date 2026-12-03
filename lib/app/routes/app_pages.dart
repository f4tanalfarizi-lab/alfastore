import 'package:get/get.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_views.dart';

abstract class Routes {
  static const home = '/home';
  static const login = '/login';
  static const register = '/register';
}

class AppPages {
  static final routes = <GetPage<dynamic>>[
    GetPage(name: Routes.login, page: () => const LoginView(), binding: LoginBinding()),
    GetPage(name: Routes.register, page: () => const RegisterView(), binding: RegisterBinding()),
  ];
}
