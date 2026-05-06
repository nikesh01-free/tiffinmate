import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ProviderStatusChip extends StatelessWidget {
  final String status;

  const ProviderStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status.toLowerCase()) {
      case 'approved':
        bgColor = AppColors.success.withValues(alpha: 0.1);
        textColor = AppColors.successDark;
        label = 'Approved';
        break;
      case 'pending':
        bgColor = AppColors.warning.withValues(alpha: 0.1);
        textColor = AppColors.warningDark;
        label = 'Pending';
        break;
      case 'rejected':
        bgColor = AppColors.error.withValues(alpha: 0.1);
        textColor = AppColors.error;
        label = 'Rejected';
        break;
      case 'blocked':
        bgColor = AppColors.neutral900.withValues(alpha: 0.1);
        textColor = AppColors.neutral900;
        label = 'Blocked';
        break;
      default:
        bgColor = AppColors.neutral100;
        textColor = AppColors.neutral500;
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: AppTextStyles.xs.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
