import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/mock_admin_auth_provider.dart';
import 'admin_sidebar.dart';

class AdminLayout extends StatefulWidget {
  final Widget child;
  final String title;
  final int selectedIndex;
  final Function(int) onSelected;

  const AdminLayout({
    super.key,
    required this.child,
    required this.title,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  State<AdminLayout> createState() => _AdminLayoutState();
}

class _AdminLayoutState extends State<AdminLayout> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _handleNavigation(int index) {
    if (index == -1) {
      _showLogoutDialog();
      return;
    }
    if (index == widget.selectedIndex) {
      return;
    }
    widget.onSelected(index);
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.white,
            ),
            onPressed: () {
              context.read<MockAdminAuthProvider>().logout();
              Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      key: _scaffoldKey,
      drawer: !isDesktop
          ? AdminSidebar(
              selectedIndex: widget.selectedIndex,
              onSelected: (i) {
                _scaffoldKey.currentState?.closeDrawer();
                _handleNavigation(i);
              },
            )
          : null,
      body: Row(
        children: [
          if (isDesktop)
            AdminSidebar(
              selectedIndex: widget.selectedIndex,
              onSelected: _handleNavigation,
            ),
          Expanded(
            child: Column(
              children: [
                // Header
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    border: Border(bottom: BorderSide(color: AppColors.neutral200)),
                  ),
                  child: Row(
                    children: [
                      if (!isDesktop) ...[
                        IconButton(
                          icon: const Icon(Icons.menu),
                          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                        ),
                        const SizedBox(width: 12),
                      ],
                      Text(widget.title, style: AppTextStyles.h3),
                      const Spacer(),
                      const Icon(Icons.notifications_none, color: AppColors.neutral500),
                      const SizedBox(width: 16),
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.primary100,
                        child: Text('A', style: TextStyle(color: AppColors.primary700, fontSize: 12)),
                      ),
                      const SizedBox(width: 8),
                      Text('Admin', style: AppTextStyles.bodyS.copyWith(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                // Main Content
                Expanded(
                  child: Container(
                    color: AppColors.neutral50,
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
