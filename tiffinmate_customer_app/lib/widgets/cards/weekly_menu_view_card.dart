import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../status/status_chip.dart';
import 'app_card.dart';

class WeeklyMenuViewCard extends StatelessWidget {
  final String dayName;
  final String lunchMenu;
  final String dinnerMenu;
  final String? specialItem;
  final bool isEnabled;

  const WeeklyMenuViewCard({
    super.key,
    required this.dayName,
    required this.lunchMenu,
    required this.dinnerMenu,
    this.specialItem,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: isEnabled ? AppColors.white : AppColors.neutral100,
      hasShadow: isEnabled,
      hasBorder: true,
      padding: const EdgeInsets.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dayName,
                style: AppTextStyles.base.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isEnabled ? AppColors.neutral900 : AppColors.neutral500,
                ),
              ),
              if (isEnabled)
                const StatusChip(
                  label: 'Available',
                  color: AppColors.success,
                  backgroundColor: AppColors.successLight,
                )
              else
                const StatusChip(
                  label: 'Not Available',
                  color: AppColors.neutral500,
                  backgroundColor: AppColors.neutral200,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          if (isEnabled) ...[
            if (lunchMenu.isNotEmpty) ...[
              _buildMealSection(
                title: 'Lunch',
                menu: lunchMenu,
                icon: Icons.light_mode,
                iconColor: Colors.orange,
              ),
              if (dinnerMenu.isNotEmpty) const SizedBox(height: AppSpacing.s3),
            ],
            if (dinnerMenu.isNotEmpty) ...[
              _buildMealSection(
                title: 'Dinner',
                menu: dinnerMenu,
                icon: Icons.dark_mode,
                iconColor: Colors.indigo,
              ),
            ],
            if (specialItem != null && specialItem!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.s3),
              Container(
                padding: const EdgeInsets.all(AppSpacing.s3),
                decoration: BoxDecoration(
                  color: AppColors.successLight.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.success, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Special: ',
                              style: AppTextStyles.sm.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.success,
                              ),
                            ),
                            TextSpan(
                              text: specialItem!,
                              style: AppTextStyles.sm.copyWith(
                                color: AppColors.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ] else ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s2),
              child: Row(
                children: [
                  const Icon(Icons.block, size: 18, color: AppColors.neutral400),
                  const SizedBox(width: 8),
                  Text(
                    'Menu not available for this day.',
                    style: AppTextStyles.sm.copyWith(
                      color: AppColors.neutral500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMealSection({
    required String title,
    required String menu,
    required IconData icon,
    required Color iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.sm.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.neutral700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                menu,
                style: AppTextStyles.sm.copyWith(
                  color: AppColors.neutral600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
