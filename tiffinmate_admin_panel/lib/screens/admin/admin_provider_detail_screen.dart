import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../models/admin_provider_model.dart';
import '../../providers/admin_provider_approval_provider.dart';
import '../../widgets/navigation/admin_layout.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/status/status_chip.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';

class AdminProviderDetailScreen extends StatefulWidget {
  const AdminProviderDetailScreen({super.key});

  @override
  State<AdminProviderDetailScreen> createState() => _AdminProviderDetailScreenState();
}

class _AdminProviderDetailScreenState extends State<AdminProviderDetailScreen> {
  final _reasonController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args == null || args is! AdminProviderModel) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Invalid Provider Details')),
      );
    }
    final provider = args;
    
    // Watch for changes in case we update status
    final latestProvider = context.watch<AdminProviderApprovalProvider>().providers.firstWhere((p) => p.id == provider.id, orElse: () => provider);

    return AdminLayout(
      title: 'Provider Details',
      selectedIndex: 1,
      onSelected: (i) => _handleNavigation(context, i),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                Text('Provider: ${latestProvider.kitchenName}', style: AppTextStyles.h2),
                const Spacer(),
                _getStatusChip(latestProvider.status),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _buildInfoSection(latestProvider)),
                const SizedBox(width: 24),
                Expanded(flex: 1, child: _buildActionsSection(latestProvider)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleNavigation(BuildContext context, int index) {
    switch (index) {
      case 0: Navigator.pushReplacementNamed(context, AppRoutes.dashboard); break;
      case 1: Navigator.pushReplacementNamed(context, AppRoutes.providers); break;
      case 2: Navigator.pushReplacementNamed(context, AppRoutes.users); break;
      case 3: Navigator.pushReplacementNamed(context, AppRoutes.orders); break;
      case 4: Navigator.pushReplacementNamed(context, AppRoutes.complaints); break;
      case 5: Navigator.pushReplacementNamed(context, AppRoutes.profile); break;
    }
  }

  Widget _buildInfoSection(AdminProviderModel provider) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow('Kitchen Name', provider.kitchenName),
          _buildDetailRow('Owner Name', provider.ownerName),
          _buildDetailRow('Email Address', provider.email),
          _buildDetailRow('Phone Number', provider.phone),
          _buildDetailRow('Operational Area', provider.area),
          _buildDetailRow('Full Address', provider.address),
          _buildDetailRow('Food Type', provider.foodType),
          _buildDetailRow('Lunch Price', '₹${provider.lunchPrice}'),
          _buildDetailRow('Dinner Price', '₹${provider.dinnerPrice}'),
          _buildDetailRow('Monthly Price', '₹${provider.monthlyPrice}'),
          _buildDetailRow('Delivery', provider.deliveryAvailable ? 'Available' : 'Not Available'),
          if (provider.deliveryAvailable)
            _buildDetailRow('Delivery Areas', provider.deliveryAreas.join(', ')),
          _buildDetailRow('Rating', '${provider.rating} (${provider.totalReviews} reviews)'),
          if (provider.status == ProviderStatus.rejected && provider.rejectionReason != null)
            _buildDetailRow('Rejection Reason', provider.rejectionReason!, color: AppColors.error),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
          const SizedBox(height: 4),
          Text(value, style: AppTextStyles.bodyM.copyWith(color: color, fontWeight: color != null ? FontWeight.bold : FontWeight.normal)),
          const Divider(height: 24),
        ],
      ),
    );
  }

  Widget _buildActionsSection(AdminProviderModel provider) {
    return Column(
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Review Actions', style: AppTextStyles.h3),
              const SizedBox(height: 24),
              if (provider.status == ProviderStatus.pending) ...[
                AppButton(
                  text: 'Approve Provider',
                  color: AppColors.success,
                  onPressed: () => _approve(provider.id),
                ),
                const SizedBox(height: 12),
                AppButton(
                  text: 'Reject Provider',
                  color: AppColors.error,
                  isOutlined: true,
                  onPressed: () => _showRejectDialog(provider.id),
                ),
              ],
              if (provider.status == ProviderStatus.approved) ...[
                AppButton(
                  text: 'Block Provider',
                  color: AppColors.error,
                  onPressed: () => _block(provider.id),
                ),
              ],
              if (provider.status == ProviderStatus.rejected) ...[
                AppButton(
                  text: 'Approve Now',
                  color: AppColors.success,
                  onPressed: () => _approve(provider.id),
                ),
                const SizedBox(height: 12),
                AppButton(
                  text: 'Block Provider',
                  color: AppColors.error,
                  isOutlined: true,
                  onPressed: () => _block(provider.id),
                ),
              ],
              if (provider.status == ProviderStatus.blocked) ...[
                const StatusChip(label: 'BLOCKED', color: AppColors.error),
                const SizedBox(height: 12),
                const Text(
                  'This provider is blocked and cannot perform actions. Unblock to allow access.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.neutral500),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  void _approve(String id) {
    context.read<AdminProviderApprovalProvider>().approveProvider(id);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Provider approved successfully.')),
    );
  }

  void _block(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Block Provider'),
        content: const Text('Are you sure you want to block this provider? They will no longer be able to accept orders.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.read<AdminProviderApprovalProvider>().blockProvider(id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Provider blocked successfully.')),
              );
            },
            child: const Text('Block', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  void _showRejectDialog(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Provider'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Please provide a reason for rejection.'),
            const SizedBox(height: 16),
            AppInput(
              controller: _reasonController,
              hint: 'e.g. Invalid documents, poor area coverage',
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              final reason = _reasonController.text.trim();
              if (reason.length < 5) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Reason must be at least 5 characters.'), backgroundColor: AppColors.error),
                );
                return;
              }
              if (reason.length > 500) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Reason cannot exceed 500 characters.'), backgroundColor: AppColors.error),
                );
                return;
              }
              context.read<AdminProviderApprovalProvider>().rejectProvider(id, reason);
              _reasonController.clear();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Provider rejected successfully.')),
              );
            },
            child: const Text('Reject', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  Widget _getStatusChip(ProviderStatus status) {
    switch (status) {
      case ProviderStatus.pending: return const StatusChip(label: 'Pending', color: AppColors.warning);
      case ProviderStatus.approved: return const StatusChip(label: 'Approved', color: AppColors.success);
      case ProviderStatus.rejected: return const StatusChip(label: 'Rejected', color: AppColors.error);
      case ProviderStatus.blocked: return const StatusChip(label: 'Blocked', color: AppColors.neutral700);
    }
  }
}
