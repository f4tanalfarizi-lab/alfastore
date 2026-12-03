import 'package:hive_ce/hive_ce.dart';
import 'package:alfastore/app/data/models/game_model.dart';

extension HiveRegistrar on HiveInterface {
  void registerAdapters() {
    registerAdapter(GameModelAdapter());
  }
}

extension IsolatedHiveRegistrar on IsolatedHiveInterface {
  void registerAdapters() {
    registerAdapter(GameModelAdapter());
  }
}
