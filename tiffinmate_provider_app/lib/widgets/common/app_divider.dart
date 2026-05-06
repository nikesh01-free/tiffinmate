import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class AppDivider extends StatelessWidget {
  final double height;
  final double thickness;
  final Color color;

  const AppDivider({
    super.key,
    this.height = 1,
    this.thickness = 1,
    this.color = AppColors.neutral100,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: height,
      thickness: thickness,
      color: color,
    );
  }
}
