import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle base = TextStyle(
    color: AppColors.neutral900,
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static final TextStyle h1 = base.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle h2 = base.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle h3 = base.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle bodyL = base.copyWith(
    fontSize: 18,
  );

  static final TextStyle bodyM = base.copyWith(
    fontSize: 16,
  );

  static final TextStyle bodyS = base.copyWith(
    fontSize: 14,
  );

  static final TextStyle xs = base.copyWith(
    fontSize: 12,
  );

  static final TextStyle button = base.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
}
