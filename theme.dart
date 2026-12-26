import 'package:flutter/material.dart';

class AppColors {
  static const pink = Color(0xFFE8618C);
  static const softPink = Color(0xFFFFD6E0);
  static const peach = Color(0xFFFFCBA4);
  static const cream = Color(0xFFFFF5F0);
  static const text = Color(0xFF5A2E3A);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: AppColors.pink).copyWith(
    primary: AppColors.pink,
    secondaryContainer: AppColors.peach,
    surface: AppColors.cream,
    onSurface: AppColors.text,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.cream,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.softPink,
      foregroundColor: AppColors.text,
      centerTitle: true,
    ),
  );
}
