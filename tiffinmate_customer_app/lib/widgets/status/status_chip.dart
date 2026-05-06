import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_text_styles.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color? backgroundColor;

  const StatusChip({
    super.key,
    required this.label,
    required this.color,
    this.backgroundColor,
  });

  factory StatusChip.foodType(String type) {
    switch (type.toLowerCase()) {
      case 'veg':
        return const StatusChip(label: 'VEG', color: AppColors.success, backgroundColor: AppColors.successLight);
      case 'jain':
        return const StatusChip(label: 'JAIN', color: AppColors.info, backgroundColor: AppColors.infoLight);
      case 'non_veg':
        return const StatusChip(label: 'NON-VEG', color: AppColors.error, backgroundColor: AppColors.errorLight);
      case 'mixed':
        return const StatusChip(label: 'MIXED', color: AppColors.warning, backgroundColor: AppColors.warningLight);
      default:
        return const StatusChip(label: 'OTHER', color: AppColors.neutral500, backgroundColor: AppColors.neutral100);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor ?? color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTextStyles.xs.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
