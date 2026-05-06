import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_text_styles.dart';

enum AppButtonType { primary, secondary, outline, text, danger }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool isLoading;
  final bool isDisabled;
  final Widget? icon;
  final double? width;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final bool effectiveDisabled = isDisabled || isLoading;

    Color backgroundColor;
    Color textColor;
    BorderSide? borderSide;

    switch (type) {
      case AppButtonType.primary:
        backgroundColor = effectiveDisabled ? AppColors.primary200 : AppColors.primary500;
        textColor = AppColors.white;
        break;
      case AppButtonType.secondary:
        backgroundColor = effectiveDisabled ? AppColors.primary50 : AppColors.primary100;
        textColor = AppColors.primary700;
        break;
      case AppButtonType.outline:
        backgroundColor = Colors.transparent;
        textColor = effectiveDisabled ? AppColors.neutral400 : AppColors.primary500;
        borderSide = BorderSide(color: effectiveDisabled ? AppColors.neutral200 : AppColors.primary500);
        break;
      case AppButtonType.danger:
        backgroundColor = effectiveDisabled ? AppColors.errorLight : AppColors.error;
        textColor = AppColors.white;
        break;
      case AppButtonType.text:
        backgroundColor = Colors.transparent;
        textColor = effectiveDisabled ? AppColors.neutral400 : AppColors.primary500;
        break;
    }

    return SizedBox(
      width: width ?? double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: effectiveDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
            side: borderSide ?? BorderSide.none,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: isLoading
            ? SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    icon!,
                    const SizedBox(width: 8),
                  ],
                  Text(label, style: AppTextStyles.button.copyWith(color: textColor)),
                ],
              ),
      ),
    );
  }
}
