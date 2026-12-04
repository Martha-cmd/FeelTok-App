import 'package:feeltok/features/calendar/domain/calendar_month.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('December 2026 starts on a Tuesday, so one blank comes first', () {
    final cells = buildMonthCells(DateTime(2026, 12, 1));

    expect(cells.first, isNull);
    expect(cells[1], DateTime(2026, 12, 1));
    expect(cells.whereType<DateTime>().length, 31);
  });

  test('every row has seven cells', () {
    for (var month = 1; month <= 12; month++) {
      expect(buildMonthCells(DateTime(2026, month, 1)).length % 7, 0);
    }
  });

  test('shiftMonth moves across year ends', () {
    expect(shiftMonth(DateTime(2026, 12, 15), 1), DateTime(2027, 1, 1));
    expect(shiftMonth(DateTime(2026, 1, 15), -1), DateTime(2025, 12, 1));
  });
}
