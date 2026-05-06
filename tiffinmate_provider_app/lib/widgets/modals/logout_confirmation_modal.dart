import 'package:flutter/material.dart';
import 'app_modal.dart';

class LogoutConfirmationModal extends StatelessWidget {
  final VoidCallback onConfirm;
  final bool isLoading;

  const LogoutConfirmationModal({
    super.key,
    required this.onConfirm,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppModal(
      title: 'Logout',
      message: 'Are you sure you want to log out of your provider account?',
      confirmLabel: 'Logout',
      cancelLabel: 'Cancel',
      isDanger: true,
      isLoading: isLoading,
      onConfirm: onConfirm,
    );
  }
}
