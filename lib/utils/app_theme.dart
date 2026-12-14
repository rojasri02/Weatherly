
import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF8F8F6);
  static const Color skyBlue = Color(0xFFB8E1E5);
  static const Color peach = Color(0xFFF6C6A9);
  static const Color limeGreen = Color(0xFFCBE58B);
  static const Color deepNavy = Color(0xFF26364A);
  static const Color white = Colors.white;
  static const Color mutedText = Color(0xFF82909D);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.skyBlue,
        primary: AppColors.deepNavy,
        secondary: AppColors.peach,
        surface: AppColors.white,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.deepNavy,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
      ),
    );
  }
}
