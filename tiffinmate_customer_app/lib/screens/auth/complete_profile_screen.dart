import 'package:flutter/material.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';
import '../../core/routes/app_routes.dart';

class CompleteProfileScreen extends StatelessWidget {
  const CompleteProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.s6),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primary100,
              child: Icon(Icons.person_add, size: 40, color: AppColors.primary600),
            ),
            const SizedBox(height: 24),
            Text('One last step!', style: AppTextStyles.heading2xl),
            const Text(
              'Please provide your details to personalize your experience.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.neutral600),
            ),
            const SizedBox(height: 32),
            const AppInput(
              label: 'Full Name',
              hintText: 'Enter your full name',
            ),
            const SizedBox(height: AppSpacing.s4),
            const AppInput(
              label: 'Phone Number',
              hintText: 'Enter your phone',
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: AppSpacing.s4),
            const AppInput(
              label: 'Default Delivery Area',
              hintText: 'e.g. Nikol, Naroda',
            ),
            const SizedBox(height: 40),
            AppButton(
              label: 'Complete Setup',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile setup complete.')),
                );
                Navigator.pushReplacementNamed(context, AppRoutes.home);
              },
            ),
          ],
        ),
      ),
    );
  }
}
