import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../models/admin_order_model.dart';
import '../../providers/admin_order_provider.dart';
import '../../widgets/navigation/admin_layout.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/status/status_chip.dart';
import '../../core/utils/display_helper.dart';
import 'package:intl/intl.dart';

class AllOrdersScreen extends StatefulWidget {
  const AllOrdersScreen({super.key});

  @override
  State<AllOrdersScreen> createState() => _AllOrdersScreenState();
}

class _AllOrdersScreenState extends State<AllOrdersScreen> {
  OrderStatus? _filterStatus;
  OrderType? _filterType;

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<AdminOrderProvider>();
    var filteredOrders = orderProvider.orders;
    
    if (_filterStatus != null) {
      filteredOrders = filteredOrders.where((o) => o.status == _filterStatus).toList();
    }
    if (_filterType != null) {
      filteredOrders = filteredOrders.where((o) => o.type == _filterType).toList();
    }

    return AdminLayout(
      title: 'Orders',
      selectedIndex: 3,
      onSelected: (i) => _handleNavigation(context, i),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFilters(),
            const SizedBox(height: 24),
            Expanded(
              child: AppCard(
                padding: EdgeInsets.zero,
                child: filteredOrders.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text('No orders found for this filter.'),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filteredOrders.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final order = filteredOrders[index];
                          return _buildOrderRow(order);
                        },
                      ),
              ),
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
      case 3: break;
      case 4: Navigator.pushReplacementNamed(context, AppRoutes.complaints); break;
      case 5: Navigator.pushReplacementNamed(context, AppRoutes.profile); break;
    }
  }

  Widget _buildFilters() {
    return Row(
      children: [
        _buildDropdown<OrderStatus>(
          'Status',
          _filterStatus,
          OrderStatus.values,
          (v) => setState(() => _filterStatus = v),
          (status) => DisplayHelper.getOrderStatusLabel(status),
        ),
        const SizedBox(width: 16),
        _buildDropdown<OrderType>(
          'Type',
          _filterType,
          OrderType.values,
          (v) => setState(() => _filterType = v),
          (type) => DisplayHelper.getOrderTypeLabel(type),
        ),
        const SizedBox(width: 16),
        TextButton(
          onPressed: () => setState(() {
            _filterStatus = null;
            _filterType = null;
          }),
          child: const Text('Reset Filters'),
        ),
      ],
    );
  }

  Widget _buildDropdown<T>(String label, T? value, List<T> items, Function(T?) onChanged, String Function(T) labelBuilder) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.neutral200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: Text(label),
          onChanged: onChanged,
          items: [
            DropdownMenuItem<T>(value: null, child: Text('All $label')),
            ...items.map((item) => DropdownMenuItem<T>(
              value: item,
              child: Text(labelBuilder(item)),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderRow(AdminOrderModel order) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;
        
        if (isDesktop) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.id, style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral500)),
                      Text(order.customerName, style: AppTextStyles.h3),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Provider', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(order.providerName, style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Type', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(DisplayHelper.getOrderTypeLabel(order.type), style: AppTextStyles.bodyS),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Status', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      const SizedBox(height: 4),
                      _getStatusChip(order.status),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Date', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(DateFormat('MMM d, yyyy').format(order.date), style: AppTextStyles.bodyS),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.info_outline, color: AppColors.primary500),
                  onPressed: () => _showOrderDetails(order),
                ),
              ],
            ),
          );
        }

        // Mobile layout
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order.id, style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
                        Text(order.customerName, style: AppTextStyles.h3),
                      ],
                    ),
                  ),
                  _getStatusChip(order.status),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Provider', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(order.providerName, style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Type', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(DisplayHelper.getOrderTypeLabel(order.type), style: AppTextStyles.bodyS),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Date', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(DateFormat('MMM d, yyyy').format(order.date), style: AppTextStyles.bodyS),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _showOrderDetails(order),
                  child: const Text('View Details'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showOrderDetails(AdminOrderModel order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Order Details: ${order.id}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailText('Customer Phone', order.customerPhone),
            _buildDetailText('Delivery Address', order.customerAddress),
            _buildDetailText('Meal Type', order.mealType),
            if (order.notes != null) _buildDetailText('Customer Notes', order.notes!),
            if (order.rejectionReason != null) _buildDetailText('Rejection Reason', order.rejectionReason!, color: AppColors.error),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  Widget _buildDetailText(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          style: AppTextStyles.bodyS,
          children: [
            TextSpan(text: '$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value, style: TextStyle(color: color)),
          ],
        ),
      ),
    );
  }

  Widget _getStatusChip(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending: return StatusChip(label: DisplayHelper.getOrderStatusLabel(status), color: AppColors.warning);
      case OrderStatus.accepted: return StatusChip(label: DisplayHelper.getOrderStatusLabel(status), color: AppColors.info);
      case OrderStatus.delivered: return StatusChip(label: DisplayHelper.getOrderStatusLabel(status), color: AppColors.success);
      case OrderStatus.rejected: return StatusChip(label: DisplayHelper.getOrderStatusLabel(status), color: AppColors.error);
      case OrderStatus.cancelled: return StatusChip(label: DisplayHelper.getOrderStatusLabel(status), color: AppColors.neutral500);
    }
  }
}
