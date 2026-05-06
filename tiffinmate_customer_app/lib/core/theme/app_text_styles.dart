import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle xs = TextStyle(
    fontSize: 12,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.neutral600,
  );

  static const TextStyle sm = TextStyle(
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.neutral600,
  );

  static const TextStyle base = TextStyle(
    fontSize: 16,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.neutral700,
  );

  static const TextStyle lg = TextStyle(
    fontSize: 18,
    height: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.neutral800,
  );

  static const TextStyle xl = TextStyle(
    fontSize: 20,
    height: 1.3,
    fontWeight: FontWeight.w600,
    color: AppColors.neutral900,
  );

  static const TextStyle heading2xl = TextStyle(
    fontSize: 24,
    height: 1.2,
    fontWeight: FontWeight.w700,
    color: AppColors.neutral900,
  );

  static const TextStyle heading3xl = TextStyle(
    fontSize: 30,
    height: 1.2,
    fontWeight: FontWeight.w700,
    color: AppColors.neutral900,
  );

  static const TextStyle heading4xl = TextStyle(
    fontSize: 36,
    height: 1.2,
    fontWeight: FontWeight.w800,
    color: AppColors.neutral900,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    height: 1.2,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle label = TextStyle(
    fontSize: 14,
    height: 1.4,
    fontWeight: FontWeight.w500,
    color: AppColors.neutral700,
  );

  static const TextStyle error = TextStyle(
    fontSize: 13,
    height: 1.4,
    fontWeight: FontWeight.w400,
    color: AppColors.error,
  );
}
