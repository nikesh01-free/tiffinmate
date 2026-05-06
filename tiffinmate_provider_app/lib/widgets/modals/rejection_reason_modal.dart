import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/validators.dart';
import '../buttons/app_button.dart';

class RejectionReasonModal extends StatefulWidget {
  final Function(String) onConfirm;
  final bool isLoading;

  const RejectionReasonModal({
    super.key,
    required this.onConfirm,
    this.isLoading = false,
  });

  @override
  State<RejectionReasonModal> createState() => _RejectionReasonModalState();
}

class _RejectionReasonModalState extends State<RejectionReasonModal> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Reason for Rejection', style: AppTextStyles.h2),
              const SizedBox(height: 16),
              Text(
                'Please provide a reason for rejecting this request. This will be shared with the customer.',
                style: AppTextStyles.bodyM.copyWith(color: AppColors.neutral600),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _reasonController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Enter reason here...',
                  alignLabelWithHint: true,
                ),
                validator: AppValidators.validateRejectionReason,
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Cancel',
                      type: AppButtonType.outline,
                      onPressed: widget.isLoading ? null : () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: AppButton(
                      label: 'Reject',
                      type: AppButtonType.danger,
                      isLoading: widget.isLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          widget.onConfirm(_reasonController.text.trim());
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
