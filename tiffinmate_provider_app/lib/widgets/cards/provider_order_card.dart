import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/date_formatter.dart';
import '../../models/provider_order_model.dart';
import '../status/order_status_chip.dart';
import '../buttons/app_button.dart';
import 'app_card.dart';

class ProviderOrderCard extends StatelessWidget {
  final ProviderOrderModel order;
  final VoidCallback onViewDetails;

  const ProviderOrderCard({
    super.key,
    required this.order,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order #${order.id.substring(0, 8).toUpperCase()}',
                style: AppTextStyles.xs.copyWith(color: AppColors.neutral500),
              ),
              OrderStatusChip(status: order.status),
            ],
          ),
          const SizedBox(height: 12),
          Text(order.customerName, style: AppTextStyles.h3),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildBadge(
                order.orderType.toString().split('.').last.toUpperCase(),
              ),
              const SizedBox(width: 8),
              _buildBadge(
                order.mealType.toString().split('.').last.toUpperCase(),
                isOutlined: true,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 14,
                color: AppColors.neutral500,
              ),
              const SizedBox(width: 8),
              Text(
                AppDateFormatter.formatDateTime(order.orderDate),
                style: AppTextStyles.bodyS.copyWith(
                  color: AppColors.neutral600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 14,
                color: AppColors.neutral500,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  order.customerAddress,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyS.copyWith(
                    color: AppColors.neutral600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          AppButton(
            label: 'View Details',
            type: AppButtonType.outline,
            width: double.infinity,
            onPressed: onViewDetails,
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, {bool isOutlined = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isOutlined ? Colors.transparent : AppColors.primary50,
        borderRadius: BorderRadius.circular(4),
        border: isOutlined ? Border.all(color: AppColors.neutral200) : null,
      ),
      child: Text(
        text,
        style: AppTextStyles.xs.copyWith(
          color: isOutlined ? AppColors.neutral600 : AppColors.primary700,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }
}
