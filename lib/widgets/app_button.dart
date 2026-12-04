import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

enum AppButtonStyle { primary, secondary }

/// A full-width pill button. Primary is green, secondary is white.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = AppButtonStyle.primary,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonStyle style;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final background = style == AppButtonStyle.primary
        ? AppColors.green
        : AppColors.white;

    return SizedBox(
      width: double.infinity,
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        color: background,
        disabledColor: isLoading
            ? background
            : background.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppRadii.bar),
        minimumSize: const Size.fromHeight(AppSizes.controlHeight),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const CupertinoActivityIndicator(color: AppColors.black)
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(label, style: AppTextStyles.button),
                  if (icon != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Icon(icon, size: 16, color: AppColors.black),
                  ],
                ],
              ),
      ),
    );
  }
}
