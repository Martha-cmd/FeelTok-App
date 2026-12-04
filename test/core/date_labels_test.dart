import 'package:feeltok/core/utils/date_labels.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('dayLong writes weekday, day and short month', () {
    expect(DateLabels.dayLong(DateTime(2026, 11, 14)), 'Saturday 14 Nov');
  });

  test('time uses a 12-hour clock', () {
    expect(DateLabels.time(DateTime(2026, 12, 2, 8)), '8:00 AM');
    expect(DateLabels.time(DateTime(2026, 12, 2, 0, 5)), '12:05 AM');
    expect(DateLabels.time(DateTime(2026, 12, 2, 15, 30)), '3:30 PM');
  });

  test('relative gives short ago labels', () {
    final now = DateTime(2026, 12, 2, 12);
    expect(
      DateLabels.relative(now.subtract(const Duration(minutes: 5)), now),
      '5m ago',
    );
    expect(
      DateLabels.relative(now.subtract(const Duration(hours: 2)), now),
      '2h ago',
    );
    expect(
      DateLabels.relative(now.subtract(const Duration(days: 1)), now),
      'Yesterday',
    );
    expect(
      DateLabels.relative(now.subtract(const Duration(days: 3)), now),
      '3d ago',
    );
  });
}
