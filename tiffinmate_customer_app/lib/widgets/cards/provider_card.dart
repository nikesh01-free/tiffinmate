import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/tiffin_provider_model.dart';
import '../cards/app_card.dart';
import '../status/status_chip.dart';

class ProviderCard extends StatelessWidget {
  final TiffinProviderModel provider;
  final VoidCallback onTap;

  const ProviderCard({
    super.key,
    required this.provider,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          Stack(
            children: [
              Hero(
                tag: 'kitchen_${provider.id}',
                child: Image.network(
                  provider.profileImageUrl,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 120,
                    color: AppColors.neutral200,
                    child: const Icon(Icons.restaurant, color: AppColors.neutral400),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 2),
                      Text(
                        provider.rating.toString(),
                        style: AppTextStyles.xs.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        provider.kitchenName,
                        style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    StatusChip.foodType(provider.foodType),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 14, color: AppColors.neutral500),
                    const SizedBox(width: 4),
                    Text(provider.area, style: AppTextStyles.sm),
                  ],
                ),
                const SizedBox(height: AppSpacing.s3),
                const Divider(height: 1),
                const SizedBox(height: AppSpacing.s3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _PriceColumn(label: 'Lunch', price: provider.lunchPrice),
                    _PriceColumn(label: 'Dinner', price: provider.dinnerPrice),
                    _PriceColumn(label: 'Monthly', price: provider.monthlyPrice),
                  ],
                ),
                const SizedBox(height: AppSpacing.s3),
                Row(
                  children: [
                    Icon(
                      provider.deliveryAvailable ? Icons.delivery_dining : Icons.shopping_bag_outlined,
                      size: 16,
                      color: provider.deliveryAvailable ? AppColors.success : AppColors.neutral500,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      provider.deliveryAvailable ? 'Delivery available' : 'Pickup only',
                      style: AppTextStyles.xs.copyWith(
                        color: provider.deliveryAvailable ? AppColors.success : AppColors.neutral500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceColumn extends StatelessWidget {
  final String label;
  final double price;

  const _PriceColumn({required this.label, required this.price});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
        Text(
          '₹${price.toInt()}',
          style: AppTextStyles.sm.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary700),
        ),
      ],
    );
  }
}
