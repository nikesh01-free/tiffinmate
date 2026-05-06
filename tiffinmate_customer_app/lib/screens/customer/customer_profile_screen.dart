import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/mock_auth_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';
import '../../widgets/navigation/customer_bottom_nav.dart';
import '../../models/customer_model.dart';

class CustomerProfileScreen extends StatefulWidget {
  const CustomerProfileScreen({super.key});

  @override
  State<CustomerProfileScreen> createState() => _CustomerProfileScreenState();
}

class _CustomerProfileScreenState extends State<CustomerProfileScreen> {
  bool _isEditing = false;
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _areaController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _areaController.dispose();
    super.dispose();
  }

  void _initEdit(CustomerModel user) {
    _nameController.text = user.fullName;
    _phoneController.text = user.phone;
    _areaController.text = user.area;
    setState(() => _isEditing = true);
  }

  Future<void> _handleSave() async {
    if (_formKey.currentState!.validate()) {
      final success = await context.read<MockAuthProvider>().updateProfile(
        fullName: _nameController.text,
        phone: _phoneController.text,
        area: _areaController.text,
      );

      if (success && mounted) {
        setState(() => _isEditing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully.')),
        );
      }
    }
  }

  Future<void> _handleLogout() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout?'),
        content: const Text('Are you sure you want to logout from TiffinMate?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      context.read<MockAuthProvider>().logout();
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          if (!_isEditing)
            IconButton(
              onPressed: _handleLogout,
              icon: const Icon(Icons.logout, color: AppColors.error),
            ),
        ],
      ),
      body: Consumer<MockAuthProvider>(
        builder: (context, auth, child) {
          final user = auth.currentUser;

          if (user == null) {
            return const Center(
              child: Text('User profile not found. Please login again.'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.s4),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Profile Header
                  _buildProfileHeader(user),
                  const SizedBox(height: AppSpacing.s8),

                  if (_isEditing) ...[
                    AppInput(
                      label: 'Full Name',
                      controller: _nameController,
                      validator: (v) => v == null || v.length < 2
                          ? 'Please enter your full name.'
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    AppInput(
                      label: 'Phone Number',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      validator: (v) => v == null || v.length != 10
                          ? 'Please enter a valid 10-digit phone number.'
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    AppInput(
                      label: 'Area',
                      controller: _areaController,
                      validator: (v) => v == null || v.length < 2
                          ? 'Please enter your area.'
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: 'Cancel',
                            onPressed: () => setState(() => _isEditing = false),
                            variant: AppButtonVariant.outline,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppButton(
                            label: 'Save Changes',
                            onPressed: _handleSave,
                            isLoading: auth.isLoading,
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    _buildInfoCard(user),
                    const SizedBox(height: AppSpacing.s6),
                    AppButton(
                      label: 'Edit Profile',
                      onPressed: () => _initEdit(user),
                      variant: AppButtonVariant.outline,
                      leadingIcon: Icons.edit,
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    _buildSettingsSection(),
                  ],

                  const SizedBox(height: AppSpacing.s8),
                  Text(
                    'TiffinMate V1 Mock Mode',
                    style: AppTextStyles.xs.copyWith(
                      color: AppColors.neutral400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const CustomerBottomNav(currentIndex: 2),
    );
  }

  Widget _buildProfileHeader(CustomerModel user) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: AppColors.primary100,
          child: Text(
            user.fullName[0].toUpperCase(),
            style: AppTextStyles.heading4xl.copyWith(
              color: AppColors.primary700,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(user.fullName, style: AppTextStyles.heading2xl),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: user.isBlocked
                ? AppColors.errorLight
                : AppColors.successLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            user.isBlocked ? 'Blocked' : 'Active Account',
            style: AppTextStyles.xs.copyWith(
              color: user.isBlocked ? AppColors.error : AppColors.success,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(CustomerModel user) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.neutral200),
      ),
      child: Column(
        children: [
          _buildInfoTile(Icons.email_outlined, 'Email', user.email),
          const Divider(height: 1),
          _buildInfoTile(Icons.phone_outlined, 'Phone', user.phone),
          const Divider(height: 1),
          _buildInfoTile(Icons.location_on_outlined, 'Area', user.area),
          const Divider(height: 1),
          _buildInfoTile(Icons.badge_outlined, 'Role', 'Customer'),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: AppColors.neutral500, size: 20),
      title: Text(
        label,
        style: AppTextStyles.xs.copyWith(color: AppColors.neutral500),
      ),
      subtitle: Text(
        value,
        style: AppTextStyles.base.copyWith(fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Settings',
            style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        _buildSettingsTile(Icons.help_outline, 'Help & Support', () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Support is not available in demo mode.'),
            ),
          );
        }),
        _buildSettingsTile(Icons.info_outline, 'About TiffinMate', () {
          showDialog(
            context: context,
            builder: (context) => const AlertDialog(
              title: Text('About TiffinMate'),
              content: Text('TiffinMate V1\nFind homemade tiffin near you.'),
            ),
          );
        }),
        _buildSettingsTile(Icons.bug_report_outlined, 'Demo Mode', () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('You are using static mock data.')),
          );
        }),
      ],
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.neutral700),
      title: Text(title, style: AppTextStyles.base),
      trailing: const Icon(Icons.chevron_right, size: 20),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
    );
  }
}
