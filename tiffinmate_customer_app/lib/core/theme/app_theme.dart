import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary500,
        primary: AppColors.primary600,
        secondary: AppColors.neutral800,
        error: AppColors.error,
        surface: AppColors.neutral50,
      ),
      scaffoldBackgroundColor: AppColors.neutral50,
      textTheme: TextTheme(
        bodyLarge: AppTextStyles.base,
        bodyMedium: AppTextStyles.sm,
        titleLarge: AppTextStyles.xl,
        titleMedium: AppTextStyles.lg,
        headlineSmall: AppTextStyles.heading2xl,
        headlineMedium: AppTextStyles.heading3xl,
      ),
    );
  }
}
