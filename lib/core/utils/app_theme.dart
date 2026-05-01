import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData light() {
    final base = ThemeData.light();

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.accent,
        secondary: AppColors.muted,
        surface: AppColors.surface,
      ),
      textTheme: base.textTheme.copyWith(
        headlineMedium: const TextStyle(
          color: AppColors.ink,
          fontSize: 26,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
        ),
        bodyLarge: const TextStyle(
          color: AppColors.ink,
          fontSize: 18,
          height: 1.5,
          letterSpacing: 0.2,
        ),
        bodyMedium: const TextStyle(
          color: AppColors.muted,
          fontSize: 15,
          height: 1.5,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.ink,
      ),
    );
  }

  const AppTheme._();
}
