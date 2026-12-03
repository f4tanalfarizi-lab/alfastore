import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService extends GetxService {
  static const String _key = 'is_dark_mode';

  late final SharedPreferences _prefs;
  final isDark = false.obs;

  ThemeMode get themeMode => isDark.value ? ThemeMode.dark : ThemeMode.light;

  Future<ThemeService> init() async {
    _prefs = await SharedPreferences.getInstance();
    isDark.value = _prefs.getBool(_key) ?? false;
    return this;
  }

  Future<void> toggle() async {
    isDark.value = !isDark.value;
    Get.changeThemeMode(themeMode);
    await _prefs.setBool(_key, isDark.value);
  }
}
