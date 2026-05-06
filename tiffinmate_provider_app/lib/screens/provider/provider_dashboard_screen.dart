import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/mock_provider_auth_provider.dart';
import '../../providers/provider_order_provider.dart';
import '../../providers/provider_menu_provider.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/status/status_chip.dart';
import '../../widgets/navigation/provider_bottom_nav.dart';
import '../../models/provider_model.dart';

class ProviderDashboardScreen extends StatelessWidget {
  const ProviderDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MockProviderAuthProvider>(context).currentProvider;
    final orderProvider = Provider.of<ProviderOrderProvider>(context);
    final menu = Provider.of<ProviderMenuProvider>(context).menu;

    if (provider == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGreeting(provider),
            const SizedBox(height: 24),
            _buildStatsGrid(orderProvider),
            const SizedBox(height: 24),
            _buildMenuCard(context, menu),
            const SizedBox(height: 24),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildRatingCard(provider),
          ],
        ),
      ),
      bottomNavigationBar: const ProviderBottomNav(currentIndex: 0),
    );
  }

  Widget _buildGreeting(ProviderModel provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Hi, ${provider.ownerName.split(' ')[0]}!',
              style: AppTextStyles.heading3xl,
            ),
            _buildStatusChip(provider.status),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          provider.kitchenName,
          style: AppTextStyles.lg.copyWith(color: AppColors.neutral500),
        ),
      ],
    );
  }

  Widget _buildStatusChip(ProviderStatus status) {
    Color color;
    String label;

    switch (status) {
      case ProviderStatus.approved:
        color = AppColors.success;
        label = 'Approved';
        break;
      case ProviderStatus.pending:
        color = AppColors.warning;
        label = 'Pending';
        break;
      case ProviderStatus.rejected:
        color = AppColors.error;
        label = 'Rejected';
        break;
      case ProviderStatus.blocked:
        color = AppColors.errorDark;
        label = 'Blocked';
        break;
    }

    return StatusChip(label: label, color: color);
  }

  Widget _buildStatsGrid(ProviderOrderProvider orderProvider) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(
          'Pending',
          orderProvider.pendingCount.toString(),
          Icons.pending_actions,
          AppColors.warning,
        ),
        _buildStatCard(
          'Accepted',
          orderProvider.acceptedCount.toString(),
          Icons.check_circle_outline,
          AppColors.info,
        ),
        _buildStatCard(
          'Delivered',
          orderProvider.deliveredCount.toString(),
          Icons.delivery_dining,
          AppColors.success,
        ),
        _buildStatCard(
          'Total Orders',
          orderProvider.orders.length.toString(),
          Icons.list_alt,
          AppColors.neutral600,
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(value, style: AppTextStyles.heading2xl),
          Text(label, style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, dynamic menu) {
    return AppCard(
      onTap: () => Navigator.pushNamed(context, AppRoutes.menu),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Today\'s Menu', style: AppTextStyles.xl),
              const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.neutral400),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.wb_sunny_outlined, size: 16, color: AppColors.warning),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Lunch: ${menu.lunchMenu}',
                  style: AppTextStyles.sm,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.nightlight_outlined, size: 16, color: AppColors.info),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Dinner: ${menu.dinnerMenu}',
                  style: AppTextStyles.sm,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Actions', style: AppTextStyles.xl),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildActionButton(
              context,
              'Update Menu',
              Icons.restaurant_menu,
              AppColors.primary50,
              AppColors.primary500,
              () => Navigator.pushNamed(context, AppRoutes.menu),
            ),
            const SizedBox(width: 16),
            _buildActionButton(
              context,
              'View Orders',
              Icons.assignment,
              AppColors.infoLight,
              AppColors.info,
              () => Navigator.pushNamed(context, AppRoutes.orders),
            ),
            const SizedBox(width: 16),
            _buildActionButton(
              context,
              'Edit Profile',
              Icons.edit,
              AppColors.successLight,
              AppColors.success,
              () => Navigator.pushNamed(context, AppRoutes.editProfile),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildWeeklyMenuCard(context),
      ],
    );
  }

  Widget _buildWeeklyMenuCard(BuildContext context) {
    return AppCard(
      onTap: () => Navigator.pushNamed(context, AppRoutes.weeklyMenu),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: AppColors.warningLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.calendar_view_week,
              color: AppColors.warning,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weekly Menu Planner', style: AppTextStyles.lg),
                Text(
                  'Plan meals for subscription customers',
                  style: AppTextStyles.sm
                      .copyWith(color: AppColors.neutral500),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: AppColors.neutral400,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color bgColor,
    Color iconColor,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(label, style: AppTextStyles.xs, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingCard(ProviderModel provider) {
    return AppCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  provider.rating.toString(),
                  style: AppTextStyles.heading2xl.copyWith(color: AppColors.primary600),
                ),
                const Icon(Icons.star, color: AppColors.primary500, size: 20),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Kitchen Rating', style: AppTextStyles.lg),
                Text(
                  'Based on ${provider.totalReviews} reviews',
                  style: AppTextStyles.sm.copyWith(color: AppColors.neutral500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
