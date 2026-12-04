import '../../../core/utils/date_labels.dart';

/// The cells of one month in a Monday-first grid. Leading and trailing blanks
/// are null, so every row has seven cells.
List<DateTime?> buildMonthCells(DateTime month) {
  final first = DateTime(month.year, month.month, 1);
  final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
  final leadingBlanks = first.weekday - 1;

  final cells = <DateTime?>[
    for (var i = 0; i < leadingBlanks; i++) null,
    for (var day = 1; day <= daysInMonth; day++)
      DateTime(month.year, month.month, day),
  ];
  while (cells.length % 7 != 0) {
    cells.add(null);
  }
  return cells;
}

/// The first day of the month before or after [month].
DateTime shiftMonth(DateTime month, int delta) =>
    DateLabels.dateOnly(DateTime(month.year, month.month + delta, 1));
