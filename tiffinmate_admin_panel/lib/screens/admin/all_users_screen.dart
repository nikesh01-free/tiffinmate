import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../models/admin_user_model.dart';
import '../../providers/admin_user_provider.dart';
import '../../widgets/navigation/admin_layout.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/status/status_chip.dart';
import '../../widgets/buttons/app_button.dart';

class AllUsersScreen extends StatefulWidget {
  const AllUsersScreen({super.key});

  @override
  State<AllUsersScreen> createState() => _AllUsersScreenState();
}

class _AllUsersScreenState extends State<AllUsersScreen> {
  String? _filterRole;

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<AdminUserProvider>();
    final allUsers = userProvider.users;
    
    final filteredUsers = _filterRole == null 
        ? allUsers 
        : allUsers.where((u) => u.role == _filterRole).toList();

    return AdminLayout(
      title: 'Users',
      selectedIndex: 2,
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
                child: filteredUsers.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text('No users found for this filter.'),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filteredUsers.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final user = filteredUsers[index];
                          return _buildUserRow(user);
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
      case 2: break;
      case 3: Navigator.pushReplacementNamed(context, AppRoutes.orders); break;
      case 4: Navigator.pushReplacementNamed(context, AppRoutes.complaints); break;
      case 5: Navigator.pushReplacementNamed(context, AppRoutes.profile); break;
    }
  }

  Widget _buildFilters() {
    return Row(
      children: [
        _filterChip('All Users', null),
        const SizedBox(width: 8),
        _filterChip('Customers', 'customer'),
        const SizedBox(width: 8),
        _filterChip('Providers', 'provider'),
      ],
    );
  }

  Widget _filterChip(String label, String? role) {
    final isSelected = _filterRole == role;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _filterRole = selected ? role : null;
        });
      },
      selectedColor: AppColors.primary500,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.white : AppColors.neutral700,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildUserRow(AdminUserModel user) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;
        
        if (isDesktop) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: user.role == 'customer' ? AppColors.primary50 : AppColors.infoLight,
                  child: Text(user.fullName[0], style: TextStyle(color: user.role == 'customer' ? AppColors.primary700 : AppColors.infoDark, fontSize: 14)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.fullName, style: AppTextStyles.h3),
                      Text(user.email, style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral500)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Role', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(user.role.toUpperCase(), style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Area', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(user.area ?? 'N/A', style: AppTextStyles.bodyS),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Status', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      const SizedBox(height: 4),
                      user.isBlocked 
                          ? const StatusChip(label: 'Blocked', color: AppColors.error)
                          : const StatusChip(label: 'Active', color: AppColors.success),
                    ],
                  ),
                ),
                AppButton(
                  text: user.isBlocked ? 'Unblock' : 'Block',
                  isOutlined: true,
                  color: user.isBlocked ? AppColors.success : AppColors.error,
                  onPressed: () => user.isBlocked ? _unblock(user.id) : _block(user.id),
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
                children: [
                  CircleAvatar(
                    backgroundColor: user.role == 'customer' ? AppColors.primary50 : AppColors.infoLight,
                    child: Text(user.fullName[0], style: TextStyle(color: user.role == 'customer' ? AppColors.primary700 : AppColors.infoDark, fontSize: 14)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.fullName, style: AppTextStyles.h3),
                        Text(user.email, style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral500)),
                      ],
                    ),
                  ),
                  user.isBlocked 
                      ? const StatusChip(label: 'Blocked', color: AppColors.error)
                      : const StatusChip(label: 'Active', color: AppColors.success),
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
                      Text('Role', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(user.role.toUpperCase(), style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Area', style: AppTextStyles.xs.copyWith(color: AppColors.neutral400)),
                      Text(user.area ?? 'N/A', style: AppTextStyles.bodyS),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  text: user.isBlocked ? 'Unblock' : 'Block',
                  isOutlined: true,
                  color: user.isBlocked ? AppColors.success : AppColors.error,
                  onPressed: () => user.isBlocked ? _unblock(user.id) : _block(user.id),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _block(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Block User'),
        content: const Text('Are you sure you want to block this user? They will not be able to log in.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.read<AdminUserProvider>().blockUser(id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('User blocked successfully.')),
              );
            },
            child: const Text('Block', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  void _unblock(String id) {
    context.read<AdminUserProvider>().unblockUser(id);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('User unblocked successfully.')),
    );
  }
}
