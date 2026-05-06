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
import '../../core/utils/display_helper.dart';
import 'package:intl/intl.dart';

class ProviderApprovalScreen extends StatefulWidget {
  const ProviderApprovalScreen({super.key});

  @override
  State<ProviderApprovalScreen> createState() => _ProviderApprovalScreenState();
}

class _ProviderApprovalScreenState extends State<ProviderApprovalScreen> {
  ProviderStatus? _filterStatus;

  @override
  Widget build(BuildContext context) {
    final providerApproval = context.watch<AdminProviderApprovalProvider>();
    final allProviders = providerApproval.providers;
    
    final filteredProviders = _filterStatus == null 
        ? allProviders 
        : allProviders.where((p) => p.status == _filterStatus).toList();

    return AdminLayout(
      title: 'Providers',
      selectedIndex: 1,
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
                child: filteredProviders.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text('No providers found for this filter.'),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filteredProviders.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final provider = filteredProviders[index];
                          return _buildProviderRow(provider);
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
      case 1: break;
      case 2: Navigator.pushReplacementNamed(context, AppRoutes.users); break;
      case 3: Navigator.pushReplacementNamed(context, AppRoutes.orders); break;
      case 4: Navigator.pushReplacementNamed(context, AppRoutes.complaints); break;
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
          _filterChip('Pending', ProviderStatus.pending),
          const SizedBox(width: 8),
          _filterChip('Approved', ProviderStatus.approved),
          const SizedBox(width: 8),
          _filterChip('Rejected', ProviderStatus.rejected),
          const SizedBox(width: 8),
          _filterChip('Blocked', ProviderStatus.blocked),
        ],
      ),
    );
  }

  Widget _filterChip(String label, ProviderStatus? status) {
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

  Widget _buildProviderRow(AdminProviderModel provider) {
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
                      Text(provider.kitchenName, style: AppTextStyles.h3),
                      const SizedBox(height: 4),
                      Text('By ${provider.ownerName}', style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral500)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Area', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(provider.area, style: AppTextStyles.bodyS),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Phone', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(provider.phone, style: AppTextStyles.bodyS),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Status', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      const SizedBox(height: 4),
                      _getStatusChip(provider.status),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Submitted', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(DateFormat('MMM d, yyyy').format(provider.submittedDate), style: AppTextStyles.bodyS),
                    ],
                  ),
                ),
                AppButton(
                  text: 'View Details',
                  isOutlined: true,
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.providerDetail, arguments: provider),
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
                        Text(provider.kitchenName, style: AppTextStyles.h3),
                        const SizedBox(height: 4),
                        Text('By ${provider.ownerName}', style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral500)),
                      ],
                    ),
                  ),
                  _getStatusChip(provider.status),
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
                      Text('Area', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(provider.area, style: AppTextStyles.bodyS),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Phone', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(provider.phone, style: AppTextStyles.bodyS),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  text: 'View Details',
                  isOutlined: true,
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.providerDetail, arguments: provider),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _getStatusChip(ProviderStatus status) {
    switch (status) {
      case ProviderStatus.pending: return StatusChip(label: DisplayHelper.getProviderStatusLabel(status), color: AppColors.warning);
      case ProviderStatus.approved: return StatusChip(label: DisplayHelper.getProviderStatusLabel(status), color: AppColors.success);
      case ProviderStatus.rejected: return StatusChip(label: DisplayHelper.getProviderStatusLabel(status), color: AppColors.error);
      case ProviderStatus.blocked: return StatusChip(label: DisplayHelper.getProviderStatusLabel(status), color: AppColors.neutral700);
    }
  }
}
