import 'package:flutter/material.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reset Password'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.s6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_reset_outlined, size: 80, color: AppColors.primary600),
            const SizedBox(height: 24),
            Text('Forgot Password?', style: AppTextStyles.heading2xl),
            const SizedBox(height: 12),
            const Text(
              'Enter your email address and we will send you a code to reset your password.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.neutral600),
            ),
            const SizedBox(height: 32),
            const AppInput(
              label: 'Email Address',
              hintText: 'Enter your registered email',
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            AppButton(
              label: 'Send Reset Link',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Reset link sent to your email.')),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
