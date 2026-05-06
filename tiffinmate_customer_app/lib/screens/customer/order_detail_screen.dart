import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/order_model.dart';
import '../../providers/order_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/buttons/app_button.dart';
import '../../core/routes/app_routes.dart';

class OrderDetailScreen extends StatelessWidget {
  final String orderId;

  const OrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details'),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, provider, _) {
          final order = provider.getOrderById(orderId);

          if (order == null) {
            return const Center(child: Text('Order not found.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.s6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(order),
                const SizedBox(height: 24),
                _buildOrderInfo(order),
                const SizedBox(height: 24),
                _buildStatusSection(context, provider, order),
                const SizedBox(height: 32),
                _buildActionSection(context, provider, order),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(OrderModel order) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(order.providerName, style: AppTextStyles.heading2xl),
              const SizedBox(height: 4),
              Text(
                'Order ID: ${order.id}',
                style: AppTextStyles.sm.copyWith(color: AppColors.neutral500),
              ),
            ],
          ),
        ),
        _buildStatusChip(order.status),
      ],
    );
  }

  Widget _buildOrderInfo(OrderModel order) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoTile(
          Icons.restaurant_menu, 
          'Plan Details', 
          '${order.orderType == OrderType.trial ? 'Trial' : 'Subscription'} - ${order.mealType}'
        ),
        _infoTile(
          Icons.calendar_today, 
          order.orderType == OrderType.trial ? 'Order Date' : 'Start Date', 
          '${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year}'
        ),
        _infoTile(Icons.location_on_outlined, 'Delivery Address', order.address),
        _infoTile(Icons.phone_outlined, 'Contact Number', order.phone),
        if (order.notes != null && order.notes!.isNotEmpty)
          _infoTile(Icons.note_alt_outlined, 'Special Notes', order.notes!),
      ],
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.primary600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
                const SizedBox(height: 2),
                Text(value, style: AppTextStyles.base),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusSection(BuildContext context, OrderProvider provider, OrderModel order) {
    String message = '';
    Color color = AppColors.neutral100;
    IconData icon = Icons.info_outline;

    switch (order.status) {
      case OrderStatus.pending:
        message = 'Your request is being reviewed by the provider.';
        icon = Icons.hourglass_empty;
        break;
      case OrderStatus.accepted:
        message = 'Your request has been accepted. Please contact provider for confirmation.';
        color = AppColors.success.withValues(alpha: 0.1);
        icon = Icons.check_circle_outline;
        break;
      case OrderStatus.rejected:
        message = 'Rejection Reason: ${order.rejectionReason ?? 'Not provided'}';
        color = AppColors.error.withValues(alpha: 0.1);
        icon = Icons.cancel_outlined;
        break;
      case OrderStatus.completed:
        message = 'Order successfully delivered. Hope you enjoyed the meal!';
        color = AppColors.primary100;
        icon = Icons.verified_outlined;
        break;
      case OrderStatus.cancelled:
        message = 'You cancelled this request.';
        icon = Icons.block;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.neutral200),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.neutral600),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.sm.copyWith(color: AppColors.neutral700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionSection(BuildContext context, OrderProvider provider, OrderModel order) {
    if (order.status == OrderStatus.pending) {
      return AppButton(
        label: 'Cancel Request',
        variant: AppButtonVariant.outline,
        onPressed: () => _showCancelDialog(context, provider, order.id),
      );
    }

    if (order.status == OrderStatus.completed) {
      final hasReview = provider.hasReviewForOrder(order.id);
      return AppButton(
        label: hasReview ? 'View My Review' : 'Add Review',
        onPressed: () {
          if (hasReview) {
            _showReviewDetails(context, provider, order.id);
          } else {
            Navigator.pushNamed(
              context, 
              AppRoutes.review,
              arguments: order.id,
            );
          }
        },
      );
    }

    return const SizedBox.shrink();
  }

  void _showCancelDialog(BuildContext context, OrderProvider provider, String orderId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Request?'),
        content: const Text('Are you sure you want to cancel this request?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keep Request'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await provider.cancelPendingOrder(orderId);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success ? 'Request cancelled successfully.' : provider.errorMessage!),
                    backgroundColor: success ? AppColors.success : AppColors.error,
                  ),
                );
              }
            },
            child: const Text('Cancel Request', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  void _showReviewDetails(BuildContext context, OrderProvider provider, String orderId) {
    final review = provider.getReviewByOrderId(orderId);
    if (review == null) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(AppSpacing.s6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('My Review', style: AppTextStyles.xl),
            const SizedBox(height: 16),
            Row(
              children: List.generate(5, (index) => Icon(
                index < review.rating ? Icons.star : Icons.star_border,
                color: Colors.amber,
              )),
            ),
            const SizedBox(height: 12),
            if (review.comment != null && review.comment!.isNotEmpty)
              Text(review.comment!, style: AppTextStyles.base),
            const SizedBox(height: 24),
            AppButton(
              label: 'Close',
              variant: AppButtonVariant.outline,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(OrderStatus status) {
    Color color;
    switch (status) {
      case OrderStatus.pending: color = Colors.orange; break;
      case OrderStatus.accepted: color = AppColors.success; break;
      case OrderStatus.rejected: color = AppColors.error; break;
      case OrderStatus.completed: color = AppColors.primary600; break;
      case OrderStatus.cancelled: color = AppColors.neutral400; break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}
