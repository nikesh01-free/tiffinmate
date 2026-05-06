import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/provider_order_model.dart';

class OrderStatusChip extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case OrderStatus.pending:
        bgColor = AppColors.warning.withValues(alpha: 0.1);
        textColor = AppColors.warningDark;
        label = 'Pending';
        break;
      case OrderStatus.accepted:
        bgColor = AppColors.success.withValues(alpha: 0.1);
        textColor = AppColors.successDark;
        label = 'Accepted';
        break;
      case OrderStatus.delivered:
        bgColor = AppColors.primary50;
        textColor = AppColors.primary700;
        label = 'Delivered';
        break;
      case OrderStatus.rejected:
        bgColor = AppColors.error.withValues(alpha: 0.1);
        textColor = AppColors.error;
        label = 'Rejected';
        break;
      case OrderStatus.cancelled:
        bgColor = AppColors.neutral100;
        textColor = AppColors.neutral500;
        label = 'Cancelled';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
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
