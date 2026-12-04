import 'package:flutter/cupertino.dart';

import '../core/constants/hi_six_theme.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_palette.dart';
import '../core/styles/app_spacing.dart';
import '../core/styles/app_text_styles.dart';

/// The six Hi Six themes as pills in a three-column grid. One can be chosen.
class HiSixPicker extends StatelessWidget {
  const HiSixPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final HiSixTheme? selected;
  final ValueChanged<HiSixTheme> onChanged;

  static const int _columns = 3;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = AppSpacing.sm;
        final width = (constraints.maxWidth - gap * (_columns - 1)) / _columns;

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final theme in HiSixTheme.values)
              SizedBox(width: width, child: _chip(context, theme)),
          ],
        );
      },
    );
  }

  Widget _chip(BuildContext context, HiSixTheme theme) {
    final isSelected = theme == selected;

    return Semantics(
      button: true,
      selected: isSelected,
      label: theme.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(theme),
        child: Container(
          height: AppSizes.controlHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.green : context.palette.surface,
            borderRadius: BorderRadius.circular(AppRadii.bar),
            border: Border.all(color: context.palette.border, width: 0.5),
          ),
          child: ExcludeSemantics(
            child: Text(
              theme.label,
              style: AppTextStyles.label.copyWith(
                color: isSelected ? AppColors.onAccent : context.palette.label,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
