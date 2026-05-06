import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class AppSkeletonCard extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const AppSkeletonCard({
    super.key,
    this.width = double.infinity,
    this.height = 100.0,
    this.borderRadius = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.neutral200,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: FractionallySizedBox(
              widthFactor: 0.3,
              alignment: Alignment.centerLeft,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.neutral200,
                      AppColors.neutral100,
                      AppColors.neutral200,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
