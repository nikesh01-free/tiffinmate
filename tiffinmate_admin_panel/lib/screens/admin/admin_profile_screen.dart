import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/mock_admin_auth_provider.dart';
import '../../widgets/navigation/admin_layout.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/buttons/app_button.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<MockAdminAuthProvider>();
    final admin = authProvider.adminUser;

    return AdminLayout(
      title: 'Profile',
      selectedIndex: 5,
      onSelected: (i) => _handleNavigation(context, i),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                AppCard(
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColors.primary100,
                        child: Icon(Icons.person, size: 60, color: AppColors.primary700),
                      ),
                      const SizedBox(height: 24),
                      Text(admin?.fullName ?? 'Admin User', style: AppTextStyles.h2),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary500,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'ADMINISTRATOR',
                          style: TextStyle(color: AppColors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                        ),
                      ),
                      const SizedBox(height: 32),
                      _buildInfoTile(Icons.email_outlined, 'Email', admin?.email ?? 'admin@test.com'),
                      _buildInfoTile(Icons.security, 'Role', 'System Administrator'),
                      _buildInfoTile(Icons.info_outline, 'App Version', 'TiffinMate Admin V1.0.0'),
                      const SizedBox(height: 40),
                      AppButton(
                        text: 'Logout',
                        color: AppColors.error,
                        isOutlined: true,
                        width: double.infinity,
                        onPressed: () => _showLogoutDialog(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
      case 4: Navigator.pushReplacementNamed(context, AppRoutes.complaints); break;
      case 5: break;
      case -1: _showLogoutDialog(context); break;
    }
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.neutral500, size: 20),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.xs.copyWith(color: AppColors.neutral500)),
              Text(value, style: AppTextStyles.bodyM.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout from the admin panel?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.read<MockAdminAuthProvider>().logout();
              Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
            },
            child: const Text('Logout', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
