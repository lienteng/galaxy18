import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import '../constants/custom_font_config.dart';

class ThemeController extends GetxController {
  final Rx<ThemeData> _currentTheme;

  ThemeController({required ThemeData initialTheme})
    : _currentTheme = initialTheme.obs {
    _loadTheme();
  }

  // Getter for currentTheme
  ThemeData getTheme() => _currentTheme.value;

  Future<void> toggleTheme() async {
    final isDark = _currentTheme.value.brightness == Brightness.dark;
    final newTheme = AppTheme.getTheme(
      isDark: !isDark,
      themeColor:
          AppThemeColor.amber, // Default color, can be synced with ThemeService
      fontFamily: CustomFontConfig.defaultFontFamily, // Use default font
    );
    _currentTheme.value = newTheme;
    await _saveThemePreference(isDark ? 'light' : 'dark');
    update(); // Notify GetX observers
  }

  Future<void> _saveThemePreference(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme);
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final theme = prefs.getString('theme') ?? 'light';
    _currentTheme.value = AppTheme.getTheme(
      isDark: theme == 'dark',
      themeColor:
          AppThemeColor.amber, // Default color, can be synced with ThemeService
      fontFamily: CustomFontConfig.defaultFontFamily, // Use default font
    );
    update(); // Notify GetX observers
  }
}
