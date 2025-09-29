import 'package:flutter/material.dart';

/// Defines the text styles for the application's theme.
///
/// This class provides a consistent set of [TextStyle] objects
/// that can be used throughout the application, ensuring typographic
/// consistency. It integrates with the dynamic font family selection.
class AppTextStyles {
  /// Returns a [TextTheme] configured with the specified [fontFamily]
  /// and [onSurfaceColor].
  ///
  /// The [onSurfaceColor] is used for the default text color, ensuring
  /// good contrast against the background.
  static TextTheme getTextTheme(Color onSurfaceColor, String fontFamily) {
    return TextTheme(
      displayLarge: TextStyle(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      displayMedium: TextStyle(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      displaySmall: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      headlineSmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      titleSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.4,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      labelMedium: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          fontFamily: fontFamily,
          color: onSurfaceColor),
      labelSmall: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          fontFamily: fontFamily,
          color: onSurfaceColor),
    );
  }
}
