import 'package:flutter/cupertino.dart';

import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// A small outlined pill that names a Hi Six theme.
class ThemeTag extends StatelessWidget {
  const ThemeTag({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.input),
        border: Border.all(color: palette.border, width: 0.5),
      ),
      child: Text(label, style: AppTextStyles.caption),
    );
  }
}
