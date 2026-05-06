import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class AdminSidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelected;

  const AdminSidebar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: AppColors.neutral900,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                const Icon(Icons.lunch_dining, color: AppColors.primary500, size: 32),
                const SizedBox(width: 12),
                Text(
                  'TiffinMate',
                  style: AppTextStyles.h3.copyWith(color: AppColors.white),
                ),
              ],
            ),
          ),
          const Divider(color: AppColors.neutral800),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                _SidebarItem(
                  icon: Icons.dashboard_outlined,
                  label: 'Dashboard',
                  isSelected: selectedIndex == 0,
                  onTap: () => onSelected(0),
                ),
                _SidebarItem(
                  icon: Icons.store_outlined,
                  label: 'Providers',
                  isSelected: selectedIndex == 1,
                  onTap: () => onSelected(1),
                ),
                _SidebarItem(
                  icon: Icons.people_outline,
                  label: 'Users',
                  isSelected: selectedIndex == 2,
                  onTap: () => onSelected(2),
                ),
                _SidebarItem(
                  icon: Icons.receipt_long_outlined,
                  label: 'Orders',
                  isSelected: selectedIndex == 3,
                  onTap: () => onSelected(3),
                ),
                _SidebarItem(
                  icon: Icons.report_problem_outlined,
                  label: 'Complaints',
                  isSelected: selectedIndex == 4,
                  onTap: () => onSelected(4),
                ),
                _SidebarItem(
                  icon: Icons.person_outline,
                  label: 'Profile',
                  isSelected: selectedIndex == 5,
                  onTap: () => onSelected(5),
                ),
              ],
            ),
          ),
          const Divider(color: AppColors.neutral800),
          _SidebarItem(
            icon: Icons.logout,
            label: 'Logout',
            isSelected: false,
            onTap: () => onSelected(-1), // Handle logout separately
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary500.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: isSelected ? AppColors.primary500 : AppColors.neutral400,
          size: 20,
        ),
        title: Text(
          label,
          style: AppTextStyles.bodyS.copyWith(
            color: isSelected ? AppColors.primary500 : AppColors.neutral400,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        dense: true,
      ),
    );
  }
}
