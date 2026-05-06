import 'package:flutter/material.dart';
import '../../core/theme/app_text_styles.dart';
import '../buttons/app_button.dart';

class OrderActionDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final AppButtonType confirmType;
  final VoidCallback onConfirm;
  final bool isLoading;

  const OrderActionDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.confirmType = AppButtonType.primary,
    required this.onConfirm,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(title, style: AppTextStyles.h3),
      content: Text(message, style: AppTextStyles.bodyM),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      actions: [
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Cancel',
                type: AppButtonType.outline,
                onPressed: isLoading  ? null : () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(   
                label: confirmLabel,
                type: confirmType,
                isLoading: isLoading,
                onPressed: onConfirm,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
