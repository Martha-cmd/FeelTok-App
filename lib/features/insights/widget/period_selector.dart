import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../domain/emotion_stats.dart';

/// An iOS segmented control to switch between this week and this month.
class PeriodSelector extends StatelessWidget {
  const PeriodSelector({
    super.key,
    required this.period,
    required this.onChanged,
  });

  final StatsPeriod period;
  final ValueChanged<StatsPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    return CupertinoSlidingSegmentedControl<StatsPeriod>(
      groupValue: period,
      backgroundColor: context.palette.surface,
      thumbColor: AppColors.green,
      padding: const EdgeInsets.all(AppSpacing.xs),
      onValueChanged: (value) {
        if (value != null) onChanged(value);
      },
      children: {
        StatsPeriod.week: _label(context, 'This week', StatsPeriod.week),
        StatsPeriod.month: _label(context, 'This month', StatsPeriod.month),
      },
    );
  }

  Widget _label(BuildContext context, String text, StatsPeriod value) {
    final isSelected = value == period;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Text(
        text,
        style: AppTextStyles.label.copyWith(
          color: isSelected ? AppColors.onAccent : context.palette.label,
        ),
      ),
    );
  }
}
