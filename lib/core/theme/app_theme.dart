import 'package:flutter/material.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// Defines the available theme modes for the application.
enum AppThemeMode { light, dark, system }

/// Defines the available primary theme colors for the application.
enum AppThemeColor {
  amber,
  blue,
  green,
  red,
  purple,
  orange,
  teal,
  indigo,
  pink,
  brown,
  deepOrange,
  cyan,
  lime,
  grey,
  blueGrey,
  navy,
}

/// Provides methods to generate the application's [ThemeData]
/// based on selected mode, color, and font.
class AppTheme {
  /// Returns the [ThemeData] for the application.
  ///
  /// [isDark]: Whether the theme should be dark or light.
  /// [themeColor]: The primary color for the theme.
  /// [fontFamily]: The font family to be used for the text theme.
  static ThemeData getTheme({
    required bool isDark,
    required AppThemeColor themeColor,
    required String fontFamily,
  }) {
    final FlexSchemeColor colors = _getFlexSchemeColor(themeColor, isDark);
    final Color selectedPrimaryColor = _getRawPrimaryColor(themeColor);

    // Generate base theme using FlexColorScheme
    final ThemeData baseTheme = isDark
        ? FlexThemeData.dark(
            colors: colors,
            fontFamily: fontFamily,
            useMaterial3: true,
            swapLegacyOnMaterial3: true,
            // Add more FlexColorScheme configurations as needed
          )
        : FlexThemeData.light(
            colors: colors,
            fontFamily: fontFamily,
            useMaterial3: true,
            swapLegacyOnMaterial3: true,
            // Add more FlexColorScheme configurations as needed
          );

    // Get the onSurface color from the generated theme's color scheme
    final Color onSurfaceColor = baseTheme.colorScheme.onSurface;

    // Override specific properties with custom values
    return baseTheme.copyWith(
      // Explicitly set primary color to ensure it's exactly what's chosen
      colorScheme: baseTheme.colorScheme.copyWith(
        primary: selectedPrimaryColor,
        onPrimary: selectedPrimaryColor.computeLuminance() > 0.5
            ? Colors.black
            : Colors.white,
      ),
      textTheme: AppTextStyles.getTextTheme(onSurfaceColor, fontFamily),
      appBarTheme: baseTheme.appBarTheme.copyWith(
        backgroundColor: isDark
            ? AppColors.backgroundDark
            : AppColors.backgroundLight,
        foregroundColor: isDark ? AppColors.textLight : AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).titleLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
      buttonTheme: baseTheme.buttonTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textTheme: ButtonTextTheme.primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: AppTextStyles.getTextTheme(
            onSurfaceColor,
            fontFamily,
          ).labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: AppTextStyles.getTextTheme(
            onSurfaceColor,
            fontFamily,
          ).labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: AppTextStyles.getTextTheme(
            onSurfaceColor,
            fontFamily,
          ).labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: selectedPrimaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        labelStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).bodyMedium,
        hintStyle: AppTextStyles.getTextTheme(onSurfaceColor, fontFamily)
            .bodyMedium
            ?.copyWith(color: isDark ? AppColors.grey600 : AppColors.grey500),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        color: isDark ? AppColors.grey800 : AppColors.white,
      ),

      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: isDark ? AppColors.grey900 : AppColors.white,
        titleTextStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).titleLarge,
        contentTextStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).bodyMedium,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.grey800 : AppColors.grey200,
        contentTextStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).bodyMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        behavior: SnackBarBehavior.floating,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDark ? AppColors.grey900 : AppColors.white,
        selectedItemColor: selectedPrimaryColor,
        unselectedItemColor: isDark ? AppColors.grey500 : AppColors.grey600,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).labelSmall,
        unselectedLabelStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).labelSmall,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: selectedPrimaryColor,
        unselectedLabelColor: isDark ? AppColors.grey500 : AppColors.grey600,
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).labelLarge,
        unselectedLabelStyle: AppTextStyles.getTextTheme(
          onSurfaceColor,
          fontFamily,
        ).labelLarge,
      ),

      // Add more custom theme properties as needed
    );
  }

  /// Returns the raw primary color value for a given [AppThemeColor].
  static Color _getRawPrimaryColor(AppThemeColor themeColor) {
    switch (themeColor) {
      case AppThemeColor.amber:
        return AppColors.primaryAmber;
      case AppThemeColor.blue:
        return AppColors.primaryBlue;
      case AppThemeColor.green:
        return AppColors.primaryGreen;
      case AppThemeColor.red:
        return AppColors.primaryRed;
      case AppThemeColor.purple:
        return AppColors.primaryPurple;
      case AppThemeColor.orange:
        return AppColors.primaryOrange;
      case AppThemeColor.teal:
        return AppColors.primaryTeal;
      case AppThemeColor.indigo:
        return AppColors.primaryIndigo;
      case AppThemeColor.pink:
        return AppColors.primaryPink;
      case AppThemeColor.brown:
        return AppColors.primaryBrown;
      case AppThemeColor.deepOrange:
        return AppColors.primaryDeepOrange;
      case AppThemeColor.cyan:
        return AppColors.primaryCyan;
      case AppThemeColor.lime:
        return AppColors.primaryLime;
      case AppThemeColor.grey:
        return AppColors.primaryGrey;
      case AppThemeColor.blueGrey:
        return AppColors.primaryBlueGrey;
      case AppThemeColor.navy:
        return AppColors.primaryNavy;
    }
  }

  /// Returns the [FlexSchemeColor] for a given [AppThemeColor] and theme mode.
  static FlexSchemeColor _getFlexSchemeColor(
    AppThemeColor themeColor,
    bool isDark,
  ) {
    final Color primaryColor = _getRawPrimaryColor(themeColor);
    final Color secondaryColor = isDark
        ? primaryColor.lighten(10)
        : primaryColor.darken(10);

    return FlexSchemeColor.from(
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: isDark ? primaryColor.lighten(20) : primaryColor.darken(20),
      appBarColor: isDark ? AppColors.grey900 : AppColors.white,
      error: AppColors.error,
      // You can customize more colors here if needed
    );
  }

  /// Returns a [BoxDecoration] for gradients based on the selected theme color.
  static BoxDecoration getGradientDecoration(AppThemeColor themeColor) {
    List<Color> colors;
    switch (themeColor) {
      case AppThemeColor.amber:
        colors = AppColors.amberGradient;
        break;
      case AppThemeColor.blue:
        colors = AppColors.blueGradient;
        break;
      case AppThemeColor.green:
        colors = AppColors.greenGradient;
        break;
      case AppThemeColor.red:
        colors = AppColors.redGradient;
        break;
      case AppThemeColor.purple:
        colors = AppColors.purpleGradient;
        break;
      case AppThemeColor.orange:
        colors = AppColors.orangeGradient;
        break;
      case AppThemeColor.teal:
        colors = AppColors.tealGradient;
        break;
      case AppThemeColor.indigo:
        colors = AppColors.indigoGradient;
        break;
      case AppThemeColor.pink:
        colors = AppColors.pinkGradient;
        break;
      case AppThemeColor.brown:
        colors = AppColors.brownGradient;
        break;
      case AppThemeColor.deepOrange:
        colors = AppColors.deepOrangeGradient;
        break;
      case AppThemeColor.cyan:
        colors = AppColors.cyanGradient;
        break;
      case AppThemeColor.lime:
        colors = AppColors.limeGradient;
        break;

      case AppThemeColor.grey:
        colors = AppColors.greyGradient;
        break;
      case AppThemeColor.blueGrey:
        colors = AppColors.blueGreyGradient;
        break;
      case AppThemeColor.navy:
        colors = AppColors.navyGradient;
        break;
    }
    return BoxDecoration(
      gradient: LinearGradient(
        colors: colors,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    );
  }
}
