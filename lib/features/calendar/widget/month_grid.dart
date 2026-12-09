import 'package:flutter/cupertino.dart';

import '../../../core/styles/app_spacing.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../core/utils/date_labels.dart';
import '../domain/calendar_month.dart';
import 'day_cell.dart';

/// A Monday-first grid of the days in [month].
class MonthGrid extends StatelessWidget {
  const MonthGrid({
    super.key,
    required this.month,
    required this.selectedDay,
    required this.markerColorOn,
    required this.onDaySelected,
  });

  final DateTime month;
  final DateTime selectedDay;

  /// The colour to fill a day with, or null when nothing is logged on it.
  final Color? Function(DateTime day) markerColorOn;
  final ValueChanged<DateTime> onDaySelected;

  static const double _rowHeight = 44;

  @override
  Widget build(BuildContext context) {
    final cells = buildMonthCells(month);
    final today = DateTime.now();

    return Column(
      children: [
        Row(
          children: [
            for (final name in DateLabels.weekdayHeaders)
              Expanded(
                child: Center(
                  child: Text(
                    name,
                    style: AppTextStyles.caption.secondary(context),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        for (var start = 0; start < cells.length; start += 7)
          SizedBox(
            height: _rowHeight,
            child: Row(
              children: [
                for (final day in cells.sublist(start, start + 7))
                  Expanded(
                    child: day == null
                        ? const SizedBox.shrink()
                        : DayCell(
                            day: day,
                            markerColor: markerColorOn(day),
                            isSelected: DateLabels.sameDay(day, selectedDay),
                            isToday: DateLabels.sameDay(day, today),
                            onTap: () => onDaySelected(day),
                          ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
