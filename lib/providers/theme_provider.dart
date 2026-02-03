// TechSummit 2026 - Theme Provider
// Manages light/dark mode toggle and theme persistence

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:control_eventos_demo/helpers/constants.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(kThemeModeKey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(kThemeModeKey, _themeMode == ThemeMode.dark);

    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(kThemeModeKey, mode == ThemeMode.dark);

      notifyListeners();
    }
  }
}
