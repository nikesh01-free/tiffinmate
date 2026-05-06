import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ProviderSettingsScreen extends StatelessWidget {
  const ProviderSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          _buildSettingTile(
            Icons.notifications_none_outlined,
            'Notifications',
            'Manage order alerts and updates',
            onTap: () {},
          ),
          _buildSettingTile(
            Icons.lock_outline,
            'Security',
            'Password and account security',
            onTap: () {},
          ),
          _buildSettingTile(
            Icons.help_outline,
            'Help & Support',
            'Get help or contact us',
            onTap: () {},
          ),
          _buildSettingTile(
            Icons.info_outline,
            'About',
            'App version and legal information',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, String subtitle, {required VoidCallback onTap}) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.neutral100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.neutral700),
      ),
      title: Text(title, style: AppTextStyles.base.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: AppTextStyles.xs),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.neutral400),
      onTap: onTap,
    );
  }
}
