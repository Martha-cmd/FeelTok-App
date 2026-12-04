import 'package:flutter/cupertino.dart';

import '../core/styles/app_colors.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// Primary is green, secondary is white, outlined has only a border.
enum AppButtonStyle { primary, secondary, outlined }

/// A full-width pill button.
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
    final isOutlined = style == AppButtonStyle.outlined;
    final labelColor = isOutlined ? context.palette.label : AppColors.onAccent;
    final background = switch (style) {
      AppButtonStyle.primary => AppColors.green,
      AppButtonStyle.secondary => AppColors.white,
      AppButtonStyle.outlined => null,
    };

    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadii.bar),
          border: isOutlined
              ? Border.all(color: context.palette.border, width: 1)
              : null,
        ),
        child: CupertinoButton(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          color: background,
          disabledColor: _disabledColor(background),
          borderRadius: BorderRadius.circular(AppRadii.bar),
          minimumSize: const Size.fromHeight(AppSizes.controlHeight),
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? CupertinoActivityIndicator(color: labelColor)
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: AppTextStyles.button.copyWith(color: labelColor),
                    ),
                    if (icon != null) ...[
                      const SizedBox(width: AppSpacing.sm),
                      Icon(icon, size: 16, color: labelColor),
                    ],
                  ],
                ),
        ),
      ),
    );
  }

  Color _disabledColor(Color? background) {
    if (background == null) return CupertinoColors.transparent;
    return isLoading ? background : background.withValues(alpha: 0.5);
  }
}
