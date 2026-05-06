import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/admin_provider_approval_provider.dart';
import '../../providers/admin_user_provider.dart';
import '../../providers/admin_order_provider.dart';
import '../../providers/complaint_provider.dart';
import '../../models/admin_provider_model.dart';
import '../../models/admin_order_model.dart';
import '../../models/complaint_model.dart';
import '../../widgets/navigation/admin_layout.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/status/status_chip.dart';
import '../../core/utils/display_helper.dart';
import 'package:intl/intl.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      title: 'Dashboard',
      selectedIndex: 0,
      onSelected: (i) => _handleNavigation(context, i),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 900;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatGrid(context),
                const SizedBox(height: 32),
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildRecentActivity(context)),
                      const SizedBox(width: 24),
                      Expanded(flex: 1, child: _buildPendingProviders(context)),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildRecentActivity(context),
                      const SizedBox(height: 24),
                      _buildPendingProviders(context),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _handleNavigation(BuildContext context, int index) {
    switch (index) {
      case 0: break;
      case 1: Navigator.pushReplacementNamed(context, AppRoutes.providers); break;
      case 2: Navigator.pushReplacementNamed(context, AppRoutes.users); break;
      case 3: Navigator.pushReplacementNamed(context, AppRoutes.orders); break;
      case 4: Navigator.pushReplacementNamed(context, AppRoutes.complaints); break;
      case 5: Navigator.pushReplacementNamed(context, AppRoutes.profile); break;
    }
  }

  Widget _buildStatGrid(BuildContext context) {
    final providers = context.watch<AdminProviderApprovalProvider>().providers;
    final users = context.watch<AdminUserProvider>().users;
    final orders = context.watch<AdminOrderProvider>().orders;
    final complaints = context.watch<ComplaintProvider>().complaints;

    return GridView.count(
      crossAxisCount: MediaQuery.of(context).size.width >= 1200 ? 6 : (MediaQuery.of(context).size.width >= 900 ? 3 : 2),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildStatCard('Total Providers', providers.length.toString(), Icons.store, AppColors.info),
        _buildStatCard('Pending', providers.where((p) => p.status == ProviderStatus.pending).length.toString(), Icons.pending_actions, AppColors.warning),
        _buildStatCard('Approved', providers.where((p) => p.status == ProviderStatus.approved).length.toString(), Icons.check_circle, AppColors.success),
        _buildStatCard('Customers', users.where((u) => u.role == 'customer').length.toString(), Icons.people, AppColors.primary500),
        _buildStatCard('Orders', orders.length.toString(), Icons.receipt_long, AppColors.neutral700),
        _buildStatCard('Complaints', complaints.where((c) => c.status == ComplaintStatus.open).length.toString(), Icons.report_problem, AppColors.error),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return AppCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
          Text(value, style: AppTextStyles.h2),
          Text(title, style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral500)),
        ],
      ),
    );
  }

  Widget _buildRecentActivity(BuildContext context) {
    final recentOrders = context.watch<AdminOrderProvider>().getRecentOrders();
    final recentComplaints = context.watch<ComplaintProvider>().getRecentComplaints();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Recent Orders', style: AppTextStyles.h3),
        const SizedBox(height: 16),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ...recentOrders.map((o) => _buildOrderRow(o)),
              if (recentOrders.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('No recent orders'),
                ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text('Latest Complaints', style: AppTextStyles.h3),
        const SizedBox(height: 16),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ...recentComplaints.map((c) => _buildComplaintRow(c)),
              if (recentComplaints.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('No recent complaints'),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderRow(AdminOrderModel order) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.neutral100)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary50,
            child: Text(order.customerName[0], style: const TextStyle(color: AppColors.primary700, fontSize: 12)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(order.customerName, style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                Text('${order.providerName} • ${order.mealType}', style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
              ],
            ),
          ),
          Text(DateFormat('MMM d, h:mm a').format(order.date), style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
          const SizedBox(width: 16),
          _getStatusChip(order.status),
        ],
      ),
    );
  }

  Widget _buildComplaintRow(ComplaintModel complaint) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.neutral100)),
      ),
      child: Row(
        children: [
          const Icon(Icons.report_problem, color: AppColors.error, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(complaint.title, style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                Text('By ${complaint.userName} • ${DateFormat('MMM d').format(complaint.createdAt)}', style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
              ],
            ),
          ),
          _getComplaintStatusChip(complaint.status),
        ],
      ),
    );
  }

  Widget _buildPendingProviders(BuildContext context) {
    final pending = context.watch<AdminProviderApprovalProvider>().getPendingProviders();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Pending Approvals', style: AppTextStyles.h3),
        const SizedBox(height: 16),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ...pending.map((p) => ListTile(
                title: Text(p.kitchenName, style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                subtitle: Text(p.ownerName, style: AppTextStyles.xs),
                trailing: const Icon(Icons.arrow_forward_ios, size: 12),
                onTap: () => Navigator.pushNamed(context, AppRoutes.providerDetail, arguments: p),
              )),
              if (pending.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('All providers caught up!'),
                ),
            ],
          ),
        ),
      ],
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

  Widget _getComplaintStatusChip(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.open: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.error);
      case ComplaintStatus.inReview: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.warning);
      case ComplaintStatus.resolved: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.success);
      case ComplaintStatus.closed: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.neutral500);
    }
  }
}

