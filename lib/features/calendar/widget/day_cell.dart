import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_palette.dart';
import '../../../core/styles/app_text_styles.dart';

/// One day in the month grid. A day with logged emotions is filled with the
/// colour of its emotion, and the selected day has an outline.
class DayCell extends StatelessWidget {
  const DayCell({
    super.key,
    required this.day,
    required this.markerColor,
    required this.isSelected,
    required this.isToday,
    required this.onTap,
  });

  final DateTime day;

  /// The colour of the day's emotion, or null when nothing is logged.
  final Color? markerColor;
  final bool isSelected;
  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasLogs = markerColor != null;
    final textColor = hasLogs ? AppColors.onAccent : context.palette.label;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${day.day}${hasLogs ? ', has logged emotions' : ''}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: markerColor,
              borderRadius: BorderRadius.circular(8),
              border: isSelected
                  ? Border.all(color: context.palette.label, width: 1.5)
                  : null,
            ),
            child: ExcludeSemantics(
              child: Text(
                '${day.day}',
                style: (isToday ? AppTextStyles.label : AppTextStyles.subhead)
                    .copyWith(color: textColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
