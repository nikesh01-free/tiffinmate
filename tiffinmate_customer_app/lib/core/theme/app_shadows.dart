import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  static const BoxShadow soft = BoxShadow(
    color: Color(0x0A000000),
    blurRadius: 8,
    offset: Offset(0, 2),
  );

  static const BoxShadow medium = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 16,
    offset: Offset(0, 4),
  );

  static const BoxShadow sharp = BoxShadow(
    color: Color(0x1F000000),
    blurRadius: 24,
    offset: Offset(0, 8),
  );

  static const BoxShadow primary = BoxShadow(
    color: Color(0x3DFF5A5F),
    blurRadius: 12,
    offset: Offset(0, 4),
  );
}
