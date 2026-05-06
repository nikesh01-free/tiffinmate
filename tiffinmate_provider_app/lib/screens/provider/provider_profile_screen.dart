import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/mock_provider_auth_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/navigation/provider_bottom_nav.dart';
import '../../models/provider_model.dart';
import '../../widgets/modals/logout_confirmation_modal.dart';

class ProviderProfileScreen extends StatelessWidget {
  const ProviderProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<MockProviderAuthProvider>(context);
    final provider = authProvider.currentProvider;

    if (provider == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.editProfile),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(provider),
            const SizedBox(height: 32),
            _buildSectionTitle('Kitchen Details'),
            _buildInfoRow(Icons.location_on_outlined, 'Area', provider.area),
            _buildInfoRow(Icons.map_outlined, 'Address', provider.address),
            _buildInfoRow(Icons.restaurant_outlined, 'Food Type', provider.foodType.label),
            const SizedBox(height: 24),
            _buildSectionTitle('Pricing (per Tiffin)'),
            _buildInfoRow(Icons.wb_sunny_outlined, 'Lunch Price', '₹${provider.lunchPrice}'),
            _buildInfoRow(Icons.nightlight_outlined, 'Dinner Price', '₹${provider.dinnerPrice}'),
            _buildInfoRow(Icons.calendar_month_outlined, 'Monthly Subscription', '₹${provider.monthlyPrice}'),
            const SizedBox(height: 24),
            _buildSectionTitle('Delivery Info'),
            _buildInfoRow(
              Icons.delivery_dining,
              'Delivery',
              provider.deliveryAvailable ? 'Available' : 'Not Available',
              valueColor: provider.deliveryAvailable ? AppColors.success : AppColors.error,
            ),
            _buildInfoRow(Icons.map_outlined, 'Delivery Areas', provider.deliveryAreas.join(', ')),
            const SizedBox(height: 40),
            AppButton(
              label: 'Logout',
              type: AppButtonType.outline,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => LogoutConfirmationModal(
                    onConfirm: () {
                      authProvider.logout();
                      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: const ProviderBottomNav(currentIndex: 3),
    );
  }

  Widget _buildProfileHeader(ProviderModel provider) {
    return Center(
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.primary100,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary500, width: 2),
            ),
            child: const Icon(Icons.store, size: 50, color: AppColors.primary500),
          ),
          const SizedBox(height: 16),
          Text(provider.kitchenName, style: AppTextStyles.heading2xl),
          Text(provider.ownerName, style: AppTextStyles.lg.copyWith(color: AppColors.neutral500)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: AppColors.warning, size: 20),
              const SizedBox(width: 4),
              Text(
                provider.rating.toString(),
                style: AppTextStyles.base.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 4),
              Text(
                '(${provider.totalReviews} reviews)',
                style: AppTextStyles.sm.copyWith(color: AppColors.neutral500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: AppTextStyles.xl.copyWith(color: AppColors.primary700),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.neutral400),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
                Text(
                  value,
                  style: AppTextStyles.base.copyWith(
                    fontWeight: FontWeight.w500,
                    color: valueColor ?? AppColors.neutral900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
