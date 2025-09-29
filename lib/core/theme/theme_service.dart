// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../constants/storage_keys.dart';
// import '../services/local_storage_service.dart';
// import 'app_theme.dart';
// import 'app_colors.dart';

// class ThemeService extends GetxController {
//   final LocalStorageService _storageService;


//   static const String _themeModeKey = StorageKeys.themeModeKey;
//   static const String _themeColorKey = StorageKeys.themeColorKey;

//   final Rx<AppThemeMode> _themeMode = AppThemeMode.system.obs;
//   final Rx<AppThemeColor> _themeColor = AppThemeColor.amber.obs;

//   ThemeService(this._storageService, ) {
    
//   }

//   // Getter for themeMode
//   AppThemeMode get themeMode => _themeMode.value;
//   // Getter for themeColor
//   AppThemeColor get themeColor => _themeColor.value;

//   // Initialize the theme settings
//   Future<void> init() async {
//     await _loadThemeSettings();
//   }



//   void _onLanguageChanged() {
//     update(); // Notify GetX observers
//   }

//   String get _currentFontFamily {
//     if (_languageService.currentLocale.languageCode == 'en') {
//       return CustomFontConfig.englishFontFamily;
//     }
//     return CustomFontConfig.defaultFontFamily;
//   }

//   ThemeData get lightTheme => AppTheme.getTheme(
//     isDark: false,
//     themeColor: _themeColor.value,
//     fontFamily: _currentFontFamily,
//   );

//   ThemeData get darkTheme => AppTheme.getTheme(
//     isDark: true,
//     themeColor: _themeColor.value,
//     fontFamily: _currentFontFamily,
//   );

//   Future<void> _loadThemeSettings() async {
//     final String? savedThemeMode = _storageService.getString(_themeModeKey);
//     final String? savedThemeColor = _storageService.getString(_themeColorKey);

//     debugPrint('Key: $_themeModeKey, Loaded theme mode: $savedThemeMode');
//     debugPrint('Key: $_themeColorKey, Loaded theme color: $savedThemeColor');

//     if (savedThemeMode != null) {
//       _themeMode.value = AppThemeMode.values.firstWhere(
//         (mode) => mode.name == savedThemeMode,
//         orElse: () => AppThemeMode.system,
//       );
//     }

//     if (savedThemeColor != null) {
//       _themeColor.value = AppThemeColor.values.firstWhere(
//         (color) => color.name == savedThemeColor,
//         orElse: () => AppThemeColor.amber,
//       );
//     }
//   }

//   Future<void> setThemeMode(AppThemeMode mode) async {
//     if (_themeMode.value != mode) {
//       _themeMode.value = mode;
//       final success = await _storageService.setString(_themeModeKey, mode.name);
//       debugPrint('Saved theme mode: ${mode.name}, Success: $success');
//       update(); // Notify GetX observers
//     }
//   }

//   Future<void> setThemeColor(AppThemeColor color) async {
//     if (_themeColor.value != color) {
//       _themeColor.value = color;
//       final success = await _storageService.setString(
//         _themeColorKey,
//         color.name,
//       );
//       debugPrint('Saved theme color: ${color.name}, Success: $success');
//       update(); // Notify GetX observers
//     }
//   }

//   Future<void> toggleThemeMode(BuildContext context) async {
//     debugPrint('ThemeService: Toggling theme mode');
//     final currentIsDark = isDarkMode(context);
//     await setThemeMode(currentIsDark ? AppThemeMode.light : AppThemeMode.dark);
//   }

//   bool isDarkMode(BuildContext context) {
//     if (_themeMode.value == AppThemeMode.system) {
//       return MediaQuery.of(context).platformBrightness == Brightness.dark;
//     }
//     return _themeMode.value == AppThemeMode.dark;
//   }

//   Future<void> resetToDefaults() async {
//     _themeMode.value = AppThemeMode.system;
//     _themeColor.value = AppThemeColor.blue;
//     await _storageService.remove(_themeModeKey);
//     await _storageService.remove(_themeColorKey);
//     update(); // Notify GetX observers
//   }

//   String getThemeModeDisplayName(AppThemeMode mode) {
//     switch (mode) {
//       case AppThemeMode.light:
//         return 'Light';
//       case AppThemeMode.dark:
//         return 'Dark';
//       case AppThemeMode.system:
//         return 'System Default';
//     }
//   }

//   String getThemeColorDisplayName(AppThemeColor color) {
//     switch (color) {
//       case AppThemeColor.blue:
//         return 'Blue';
//       case AppThemeColor.green:
//         return 'Green';
//       case AppThemeColor.red:
//         return 'Red';
//       case AppThemeColor.purple:
//         return 'Purple';
//       case AppThemeColor.orange:
//         return 'Orange';
//       case AppThemeColor.teal:
//         return 'Teal';
//       case AppThemeColor.indigo:
//         return 'Indigo';
//       case AppThemeColor.pink:
//         return 'Pink';
//       case AppThemeColor.brown:
//         return 'Brown';
//       case AppThemeColor.deepOrange:
//         return 'Deep Orange';
//       case AppThemeColor.cyan:
//         return 'Cyan';
//       case AppThemeColor.lime:
//         return 'Lime';
//       case AppThemeColor.amber:
//         return 'Amber';
//       case AppThemeColor.grey:
//         return 'Grey';
//       case AppThemeColor.blueGrey:
//         return 'Blue Grey';
//       case AppThemeColor.navy:
//         return 'Navy';
//     }
//   }

//   Color getThemeColorValue(AppThemeColor color) {
//     switch (color) {
//       case AppThemeColor.blue:
//         return AppColors.primaryBlue;
//       case AppThemeColor.green:
//         return AppColors.primaryGreen;
//       case AppThemeColor.red:
//         return AppColors.primaryRed;
//       case AppThemeColor.purple:
//         return AppColors.primaryPurple;
//       case AppThemeColor.orange:
//         return AppColors.primaryOrange;
//       case AppThemeColor.teal:
//         return AppColors.primaryTeal;
//       case AppThemeColor.indigo:
//         return AppColors.primaryIndigo;
//       case AppThemeColor.pink:
//         return AppColors.primaryPink;
//       case AppThemeColor.brown:
//         return AppColors.primaryBrown;
//       case AppThemeColor.deepOrange:
//         return AppColors.primaryDeepOrange;
//       case AppThemeColor.cyan:
//         return AppColors.primaryCyan;
//       case AppThemeColor.lime:
//         return AppColors.primaryLime;
//       case AppThemeColor.amber:
//         return AppColors.primaryAmber;
//       case AppThemeColor.grey:
//         return AppColors.primaryGrey;
//       case AppThemeColor.blueGrey:
//         return AppColors.primaryBlueGrey;
//       case AppThemeColor.navy:
//         return AppColors.primaryNavy;
//     }
//   }
// }
