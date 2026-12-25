import 'package:get/get.dart';
import 'package:grouport/core/constants/const_prefs_keys.dart';
import 'package:grouport/core/ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  ThemeMode themeMode = ThemeMode.light;

  bool get isDark => themeMode == ThemeMode.dark;

  Future<void> changeThemeMode() async {
    themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    update();
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setBool(PreferencesKeys.isDarkModeActiveKey, isDark);
  }

  Future<void> getInitialThemeMode() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final bool isDarkModeActive =
        preferences.getBool(PreferencesKeys.isDarkModeActiveKey) ?? false;
    themeMode = isDarkModeActive ? ThemeMode.dark : ThemeMode.light;
    update();
  }

  @override
  void onInit() {
    getInitialThemeMode();
    super.onInit();
  }
}
