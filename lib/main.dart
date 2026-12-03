import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'app/core/services/auth_service.dart';
import 'app/core/services/theme_service.dart';
import 'app/core/theme/app_theme.dart';
import 'app/data/models/game_model.dart';
import 'app/data/repository/game_repository.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.put(AuthService());
  await Hive.initFlutter();
  Hive.registerAdapter(GameModelAdapter());
  await Hive.openBox<GameModel>(GameRepository.cacheBox);
  final themeService = await Get.putAsync(() => ThemeService().init());
  runApp(
    GetMaterialApp(
      title: 'Alfastore',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeService.themeMode,
      initialRoute: Routes.home,
      getPages: AppPages.routes,
    ),
  );
}
