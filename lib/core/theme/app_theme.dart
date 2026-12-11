import 'package:flutter/material.dart';

/// Accessible, high-contrast theme configuration for VisionAssist.
///
/// Designed for visually impaired users with large typography, high-contrast
/// color schemes, and generous button sizing.
class AppTheme {
  AppTheme._();

  // High-contrast palette
  static const Color _darkBackground = Color(0xFF0A0E14);
  static const Color _darkSurface = Color(0xFF161D26);
  static const Color _darkPrimary = Color(0xFFFFD600); // High-visibility amber/yellow
  static const Color _darkOnPrimary = Color(0xFF000000);
  static const Color _darkSecondary = Color(0xFF40C4FF);

  static const Color _lightBackground = Color(0xFFF8F9FA);
  static const Color _lightSurface = Color(0xFFFFFFFF);
  static const Color _lightPrimary = Color(0xFF003C8F); // Deep high-contrast navy
  static const Color _lightOnPrimary = Color(0xFFFFFFFF);
  static const Color _lightSecondary = Color(0xFF00695C);

  static const TextTheme _accessibleTextTheme = TextTheme(
    headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, height: 1.25),
    headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.25),
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, height: 1.3),
    titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, height: 1.3),
    bodyLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.normal, height: 1.4),
    bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, height: 1.4),
    labelLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 0.4),
  );

  /// High-contrast dark theme (default for low-glare accessibility).
  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: _darkPrimary,
      onPrimary: _darkOnPrimary,
      secondary: _darkSecondary,
      onSecondary: Color(0xFF000000),
      surface: _darkSurface,
      onSurface: Color(0xFFFFFFFF),
      error: Color(0xFFFF5252),
      onError: Color(0xFF000000),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _darkBackground,
      textTheme: _accessibleTextTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkSurface,
        foregroundColor: _darkPrimary,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: _darkPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _darkPrimary,
          foregroundColor: _darkOnPrimary,
          minimumSize: const Size(double.infinity, 64),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: _accessibleTextTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: _darkSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF2D3748), width: 1.5),
        ),
      ),
    );
  }

  /// High-contrast light theme.
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme.light(
      primary: _lightPrimary,
      onPrimary: _lightOnPrimary,
      secondary: _lightSecondary,
      onSecondary: Color(0xFFFFFFFF),
      surface: _lightSurface,
      onSurface: Color(0xFF111418),
      error: Color(0xFFB00020),
      onError: Color(0xFFFFFFFF),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _lightBackground,
      textTheme: _accessibleTextTheme.apply(
        bodyColor: const Color(0xFF111418),
        displayColor: const Color(0xFF111418),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _lightPrimary,
        foregroundColor: _lightOnPrimary,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: _lightOnPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _lightPrimary,
          foregroundColor: _lightOnPrimary,
          minimumSize: const Size(double.infinity, 64),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: _accessibleTextTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: _lightSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFCBD5E1), width: 1.5),
        ),
      ),
    );
  }
}
