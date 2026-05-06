import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/date_formatter.dart';
import 'app_card.dart';

class MenuPreviewCard extends StatelessWidget {
  final String lunchMenu;
  final String dinnerMenu;
  final String? specialItem;
  final DateTime? updatedAt;
  final VoidCallback? onUpdatePressed;

  const MenuPreviewCard({
    super.key,
    required this.lunchMenu,
    required this.dinnerMenu,
    this.specialItem,
    this.updatedAt,
    this.onUpdatePressed,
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
              Text("Today's Menu", style: AppTextStyles.h3),
              if (onUpdatePressed != null)
                TextButton(
                  onPressed: onUpdatePressed,
                  child: const Text('Update Menu'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          _buildMenuSection('Lunch', lunchMenu, Icons.wb_sunny_outlined),
          const SizedBox(height: 12),
          _buildMenuSection('Dinner', dinnerMenu, Icons.nightlight_round_outlined),
          if (specialItem != null && specialItem!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildMenuSection('Special Item', specialItem!, Icons.star_outline, isSpecial: true),
          ],
          if (updatedAt != null) ...[
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            Text(
              'Last updated: ${AppDateFormatter.formatDateTime(updatedAt!)}',
              style: AppTextStyles.xs.copyWith(color: AppColors.neutral400),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMenuSection(String label, String menu, IconData icon, {bool isSpecial = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: isSpecial ? AppColors.warning : AppColors.primary500),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.bodyS.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isSpecial ? AppColors.warningDark : AppColors.neutral700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                menu,
                style: AppTextStyles.bodyM.copyWith(color: AppColors.neutral600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
