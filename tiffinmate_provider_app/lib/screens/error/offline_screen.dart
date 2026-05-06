import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/buttons/app_button.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wifi_off, size: 80, color: AppColors.neutral300),
              const SizedBox(height: 24),
              Text('No internet connection', style: AppTextStyles.h2),
              const SizedBox(height: 12),
              Text(
                'Please check your connection and try again.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyM.copyWith(color: AppColors.neutral500),
              ),
              const SizedBox(height: 32),
              AppButton(
                label: 'Try Again',
                onPressed: () {
                  // Mock retry logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Checking connection...')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
