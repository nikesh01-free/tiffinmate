import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import 'app_shimmer.dart';

class AppSkeletonCard extends StatelessWidget {
  final double height;
  final double borderRadius;

  const AppSkeletonCard({
    super.key,
    this.height = 120.0,
    this.borderRadius = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: AppColors.neutral200, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image / Icon placeholder
          AppShimmer(
            width: 80,
            height: 80,
            borderRadius: borderRadius,
          ),
          const SizedBox(width: 16),
          // Text metadata placeholders
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Title line
                const AppShimmer(
                  width: 150,
                  height: 16,
                  borderRadius: 4,
                ),
                const SizedBox(height: 12),
                // Subtitle line
                const AppShimmer(
                  width: 100,
                  height: 12,
                  borderRadius: 4,
                ),
                const SizedBox(height: 8),
                // Tiny description line
                AppShimmer(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 10,
                  borderRadius: 4,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
