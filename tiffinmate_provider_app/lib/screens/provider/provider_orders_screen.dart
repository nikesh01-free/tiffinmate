import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/provider_order_provider.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/status/status_chip.dart';
import '../../widgets/navigation/provider_bottom_nav.dart';
import '../../models/provider_order_model.dart';

class ProviderOrdersScreen extends StatefulWidget {
  const ProviderOrdersScreen({super.key});

  @override
  State<ProviderOrdersScreen> createState() => _ProviderOrdersScreenState();
}

class _ProviderOrdersScreenState extends State<ProviderOrdersScreen> {
  OrderStatus? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<ProviderOrderProvider>(context);
    final orders = orderProvider.getOrdersByStatus(_selectedStatus);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
      ),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(
            child: orders.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.screenPadding),
                    itemCount: orders.length,
                    itemBuilder: (context, index) => _buildOrderCard(context, orders[index]),
                  ),
          ),
        ],
      ),
      bottomNavigationBar: const ProviderBottomNav(currentIndex: 1),
    );
  }

  Widget _buildFilters() {
    final statuses = [null, ...OrderStatus.values];
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: statuses.length,
        itemBuilder: (context, index) {
          final status = statuses[index];
          final isSelected = _selectedStatus == status;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(status == null ? 'All' : status.name.toUpperCase()),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedStatus = selected ? status : null);
              },
              selectedColor: AppColors.primary500,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.white : AppColors.neutral700,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
              showCheckmark: false,
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined, size: 64, color: AppColors.neutral200),
          const SizedBox(height: 16),
          Text('No orders found', style: AppTextStyles.lg),
          Text(
            _selectedStatus == null ? 'You don\'t have any orders yet.' : 'No orders with this status.',
            style: AppTextStyles.sm,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, ProviderOrderModel order) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: AppCard(
        onTap: () => Navigator.pushNamed(context, AppRoutes.orderDetail, arguments: order.id),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(order.customerName, style: AppTextStyles.lg),
                _buildOrderStatusChip(order.status),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildTypeBadge(order.orderType),
                const SizedBox(width: 8),
                _buildMealBadge(order.mealType),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 14, color: AppColors.neutral400),
                const SizedBox(width: 4),
                Text(
                  DateFormat('dd MMM, hh:mm a').format(order.orderDate),
                  style: AppTextStyles.xs.copyWith(color: AppColors.neutral500),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 14, color: AppColors.neutral400),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    order.customerAddress,
                    style: AppTextStyles.xs.copyWith(color: AppColors.neutral500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'VIEW DETAILS',
                style: AppTextStyles.sm.copyWith(
                  color: AppColors.primary500,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderStatusChip(OrderStatus status) {
    Color color;
    switch (status) {
      case OrderStatus.pending:
        color = AppColors.warning;
        break;
      case OrderStatus.accepted:
        color = AppColors.info;
        break;
      case OrderStatus.rejected:
        color = AppColors.error;
        break;
      case OrderStatus.delivered:
        color = AppColors.success;
        break;
      case OrderStatus.cancelled:
        color = AppColors.neutral400;
        break;
    }
    return StatusChip(label: status.name, color: color);
  }

  Widget _buildTypeBadge(OrderType type) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.neutral100,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        type.name.toUpperCase(),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.neutral700),
      ),
    );
  }

  Widget _buildMealBadge(MealType type) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        type.name.toUpperCase(),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary700),
      ),
    );
  }
}
