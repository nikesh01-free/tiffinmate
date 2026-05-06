import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../providers/provider_order_provider.dart';
import '../../models/provider_order_model.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/status/status_chip.dart';
import '../../widgets/inputs/app_input.dart';

class ProviderOrderDetailScreen extends StatelessWidget {
  const ProviderOrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args == null || args is! String || args.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order Details')),
        body: const Center(child: Text('Order not found.')),
      );
    }
    final orderId = args;
    final orderProvider = Provider.of<ProviderOrderProvider>(context);
    final order = orderProvider.getOrderById(orderId);

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order Details')),
        body: const Center(child: Text('Order not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusHeader(order),
            const SizedBox(height: 24),
            _buildSectionTitle('Customer Information'),
            _buildInfoTile(Icons.person_outline, 'Name', order.customerName),
            _buildInfoTile(Icons.phone_outlined, 'Phone', order.customerPhone),
            _buildInfoTile(Icons.location_on_outlined, 'Address', order.customerAddress),
            const SizedBox(height: 24),
            _buildSectionTitle('Order Details'),
            _buildInfoTile(
              Icons.assignment_outlined,
              'Order Type',
              order.orderType.name.toUpperCase(),
            ),
            _buildInfoTile(
              Icons.restaurant_outlined,
              'Meal Type',
              order.mealType.name.toUpperCase(),
            ),
            _buildInfoTile(
              Icons.calendar_today_outlined,
              'Order Date',
              DateFormat('dd MMM yyyy, hh:mm a').format(order.orderDate),
            ),
            if (order.notes != null && order.notes!.isNotEmpty)
              _buildInfoTile(Icons.notes_outlined, 'Notes', order.notes!),
            
            if (order.status == OrderStatus.rejected && order.rejectionReason != null) ...[
              const SizedBox(height: 24),
              _buildSectionTitle('Rejection Reason'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.errorLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  order.rejectionReason!,
                  style: AppTextStyles.base.copyWith(color: AppColors.errorDark),
                ),
              ),
            ],
            
            const SizedBox(height: 40),
            _buildActions(context, orderProvider, order),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHeader(ProviderOrderModel order) {
    Color color;
    switch (order.status) {
      case OrderStatus.pending: color = AppColors.warning; break;
      case OrderStatus.accepted: color = AppColors.info; break;
      case OrderStatus.rejected: color = AppColors.error; break;
      case OrderStatus.delivered: color = AppColors.success; break;
      case OrderStatus.cancelled: color = AppColors.neutral400; break;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Current Status', style: AppTextStyles.sm.copyWith(color: color, fontWeight: FontWeight.bold)),
          StatusChip(label: order.status.name, color: color),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold, color: AppColors.neutral800),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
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
                Text(value, style: AppTextStyles.base.copyWith(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context, ProviderOrderProvider provider, ProviderOrderModel order) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (order.status == OrderStatus.pending) {
      return Row(
        children: [
          Expanded(
            child: AppButton(
              label: 'Reject',
              type: AppButtonType.outline,
              onPressed: () => _showRejectDialog(context, provider, order),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: AppButton(
              label: 'Accept',
              onPressed: () async {
                await provider.updateOrderStatus(order.id, OrderStatus.accepted);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Request accepted.')),
                  );
                }
              },
            ),
          ),
        ],
      );
    }

    if (order.status == OrderStatus.accepted) {
      return AppButton(
        label: 'Mark as Delivered',
        type: AppButtonType.primary,
        onPressed: () async {
          await provider.updateOrderStatus(order.id, OrderStatus.delivered);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Order marked as delivered.')),
            );
          }
        },
      );
    }

    return const SizedBox.shrink();
  }

  void _showRejectDialog(BuildContext context, ProviderOrderProvider provider, ProviderOrderModel order) {
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Request'),
        content: AppInput(
          label: 'Reason for Rejection',
          hint: 'e.g. Area not serviceable',
          controller: reasonController,
          maxLines: 2,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              if (reasonController.text.trim().isEmpty) return;
              Navigator.pop(context);
              await provider.updateOrderStatus(
                order.id,
                OrderStatus.rejected,
                rejectionReason: reasonController.text.trim(),
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Request rejected.')),
                );
              }
            },
            child: const Text('Reject', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
