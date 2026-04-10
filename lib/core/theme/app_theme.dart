import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFFF0F4F9);
  static const Color secondary = Color(0xFF470B0B);
  static const Color tertiary = Color(0xFF1F1F1F);

  static ThemeData get theme {
    final scheme = ColorScheme(
      brightness: Brightness.light,
      primary: secondary,
      onPrimary: Colors.white,
      secondary: tertiary,
      onSecondary: Colors.white,
      error: Colors.red.shade700,
      onError: Colors.white,
      surface: primary,
      onSurface: tertiary,
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: primary,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: tertiary,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tertiary.withValues(alpha: 0.25)),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: secondary),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red.shade700),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
