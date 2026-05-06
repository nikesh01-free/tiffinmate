import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_text_styles.dart';

enum AppButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  danger,
  success,
}

enum AppButtonSize {
  sm,
  md,
  lg,
}

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final IconData? leadingIcon;
  final String? semanticLabel;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.isLoading = false,
    this.leadingIcon,
    this.semanticLabel,
  });

  double get _height {
    switch (size) {
      case AppButtonSize.sm:
        return 36;
      case AppButtonSize.md:
        return 48;
      case AppButtonSize.lg:
        return 56;
    }
  }

  double get _horizontalPadding {
    switch (size) {
      case AppButtonSize.sm:
        return 12;
      case AppButtonSize.md:
        return 16;
      case AppButtonSize.lg:
        return 20;
    }
  }

  TextStyle get _textStyle {
    switch (size) {
      case AppButtonSize.sm:
        return AppTextStyles.button.copyWith(fontSize: 14);
      case AppButtonSize.md:
        return AppTextStyles.button.copyWith(fontSize: 16);
      case AppButtonSize.lg:
        return AppTextStyles.button.copyWith(fontSize: 18);
    }
  }

  Color get _backgroundColor {
    switch (variant) {
      case AppButtonVariant.primary:
        return AppColors.primary600;
      case AppButtonVariant.secondary:
        return AppColors.neutral800;
      case AppButtonVariant.outline:
        return AppColors.white;
      case AppButtonVariant.ghost:
        return Colors.transparent;
      case AppButtonVariant.danger:
        return AppColors.error;
      case AppButtonVariant.success:
        return AppColors.success;
    }
  }

  Color get _foregroundColor {
    switch (variant) {
      case AppButtonVariant.primary:
      case AppButtonVariant.secondary:
      case AppButtonVariant.danger:
      case AppButtonVariant.success:
        return AppColors.white;
      case AppButtonVariant.outline:
        return AppColors.neutral800;
      case AppButtonVariant.ghost:
        return AppColors.primary700;
    }
  }

  BorderSide get _borderSide {
    switch (variant) {
      case AppButtonVariant.outline:
        return const BorderSide(color: AppColors.neutral300, width: 1);
      default:
        return BorderSide.none;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null || isLoading;

    return Semantics(
      button: true,
      label: semanticLabel ?? label,
      enabled: !disabled,
      child: SizedBox(
        height: _height,
        child: ElevatedButton(
          onPressed: disabled ? null : onPressed,
          style: ButtonStyle(
            elevation: WidgetStateProperty.all(0),
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.disabled)) {
                return AppColors.neutral200;
              }
              if (states.contains(WidgetState.pressed)) {
                if (variant == AppButtonVariant.primary) {
                  return AppColors.primary700;
                }
                if (variant == AppButtonVariant.danger) {
                  return AppColors.errorDark;
                }
                if (variant == AppButtonVariant.success) {
                  return AppColors.successDark;
                }
              }
              return _backgroundColor;
            }),
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.disabled)) {
                return AppColors.neutral500;
              }
              return _foregroundColor;
            }),
            side: WidgetStateProperty.all(_borderSide),
            padding: WidgetStateProperty.all(
              EdgeInsets.symmetric(horizontal: _horizontalPadding),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            overlayColor: WidgetStateProperty.all(
              AppColors.primary900.withValues(alpha: 0.08),
            ),
          ),
          child: isLoading
              ? SizedBox(
                  height: size == AppButtonSize.sm ? 16 : 20,
                  width: size == AppButtonSize.sm ? 16 : 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(_foregroundColor),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (leadingIcon != null) ...[
                      Icon(leadingIcon, size: size == AppButtonSize.sm ? 16 : 20),
                      const SizedBox(width: 8),
                    ],
                    Text(label, style: _textStyle.copyWith(color: _foregroundColor)),
                  ],
                ),
        ),
      ),
    );
  }
}
