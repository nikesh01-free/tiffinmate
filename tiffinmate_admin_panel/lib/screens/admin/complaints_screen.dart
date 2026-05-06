import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../models/complaint_model.dart';
import '../../providers/complaint_provider.dart';
import '../../widgets/navigation/admin_layout.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/status/status_chip.dart';
import '../../widgets/buttons/app_button.dart';
import '../../core/utils/display_helper.dart';
import 'package:intl/intl.dart';

class ComplaintsScreen extends StatefulWidget {
  const ComplaintsScreen({super.key});

  @override
  State<ComplaintsScreen> createState() => _ComplaintsScreenState();
}

class _ComplaintsScreenState extends State<ComplaintsScreen> {
  ComplaintStatus? _filterStatus;

  @override
  Widget build(BuildContext context) {
    final complaintProvider = context.watch<ComplaintProvider>();
    final allComplaints = complaintProvider.complaints;
    
    final filteredComplaints = _filterStatus == null 
        ? allComplaints 
        : allComplaints.where((c) => c.status == _filterStatus).toList();

    return AdminLayout(
      title: 'Complaints',
      selectedIndex: 4,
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
                child: filteredComplaints.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text('No complaints found for this filter.'),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filteredComplaints.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final complaint = filteredComplaints[index];
                          return _buildComplaintRow(complaint);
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
      case 3: Navigator.pushReplacementNamed(context, AppRoutes.orders); break;
      case 4: break;
      case 5: Navigator.pushReplacementNamed(context, AppRoutes.profile); break;
    }
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _filterChip('All', null),
          const SizedBox(width: 8),
          _filterChip('Open', ComplaintStatus.open),
          const SizedBox(width: 8),
          _filterChip('In Review', ComplaintStatus.inReview),
          const SizedBox(width: 8),
          _filterChip('Resolved', ComplaintStatus.resolved),
          const SizedBox(width: 8),
          _filterChip('Closed', ComplaintStatus.closed),
        ],
      ),
    );
  }

  Widget _filterChip(String label, ComplaintStatus? status) {
    final isSelected = _filterStatus == status;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _filterStatus = selected ? status : null;
        });
      },
      selectedColor: AppColors.primary500,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.white : AppColors.neutral700,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildComplaintRow(ComplaintModel complaint) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;
        
        if (isDesktop) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.report_problem, color: AppColors.error),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(complaint.title, style: AppTextStyles.h3),
                      const SizedBox(height: 4),
                      Text(complaint.message, style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral600)),
                      const SizedBox(height: 12),
                      Text(
                        'By ${complaint.userName} • Order: ${complaint.orderId ?? 'N/A'} • ${DateFormat('MMM d, yyyy').format(complaint.createdAt)}',
                        style: AppTextStyles.xs.copyWith(color: AppColors.neutral400),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Status', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      const SizedBox(height: 4),
                      _getStatusChip(complaint.status),
                    ],
                  ),
                ),
                Column(
                  children: [
                    if (complaint.status == ComplaintStatus.open)
                      AppButton(
                        text: 'Mark In Review',
                        isOutlined: true,
                        onPressed: () => _updateStatus(complaint.id, ComplaintStatus.inReview),
                      ),
                    if (complaint.status == ComplaintStatus.inReview)
                      AppButton(
                        text: 'Resolve',
                        color: AppColors.success,
                        onPressed: () => _updateStatus(complaint.id, ComplaintStatus.resolved),
                      ),
                    if (complaint.status == ComplaintStatus.resolved)
                      AppButton(
                        text: 'Close',
                        isOutlined: true,
                        onPressed: () => _updateStatus(complaint.id, ComplaintStatus.closed),
                      ),
                  ],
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.report_problem, color: AppColors.error),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(complaint.title, style: AppTextStyles.h3),
                        const SizedBox(height: 4),
                        Text(complaint.message, style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral600)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  Text(
                    'By ${complaint.userName} • Order: ${complaint.orderId ?? 'N/A'}',
                    style: AppTextStyles.xs.copyWith(color: AppColors.neutral400),
                  ),
                  Text(
                    DateFormat('MMM d, yyyy').format(complaint.createdAt),
                    style: AppTextStyles.xs.copyWith(color: AppColors.neutral400),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _getStatusChip(complaint.status),
                  if (complaint.status == ComplaintStatus.open)
                    AppButton(
                      text: 'Mark In Review',
                      isOutlined: true,
                      onPressed: () => _updateStatus(complaint.id, ComplaintStatus.inReview),
                    )
                  else if (complaint.status == ComplaintStatus.inReview)
                    AppButton(
                      text: 'Resolve',
                      color: AppColors.success,
                      onPressed: () => _updateStatus(complaint.id, ComplaintStatus.resolved),
                    )
                  else if (complaint.status == ComplaintStatus.resolved)
                    AppButton(
                      text: 'Close',
                      isOutlined: true,
                      onPressed: () => _updateStatus(complaint.id, ComplaintStatus.closed),
                    )
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _updateStatus(String id, ComplaintStatus status) {
    context.read<ComplaintProvider>().updateComplaintStatus(id, status);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Complaint status updated to ${DisplayHelper.getComplaintStatusLabel(status)}')),
    );
  }

  Widget _getStatusChip(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.open: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.error);
      case ComplaintStatus.inReview: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.warning);
      case ComplaintStatus.resolved: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.success);
      case ComplaintStatus.closed: return StatusChip(label: DisplayHelper.getComplaintStatusLabel(status), color: AppColors.neutral500);
    }
  }
}
