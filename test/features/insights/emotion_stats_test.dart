import 'package:feeltok/core/constants/hi_six_theme.dart';
import 'package:feeltok/features/calendar/data/emotion_log.dart';
import 'package:feeltok/features/insights/domain/emotion_stats.dart';
import 'package:flutter_test/flutter_test.dart';

EmotionLog log(DateTime date, HiSixTheme theme) => EmotionLog(
  id: '${date.toIso8601String()}${theme.name}',
  date: date,
  theme: theme,
  createdAt: date,
);

void main() {
  // Wednesday 2 December 2026.
  final today = DateTime(2026, 12, 2);

  test('counts only logs in the chosen month', () {
    final logs = [
      log(DateTime(2026, 12, 1), HiSixTheme.gratitude),
      log(DateTime(2026, 12, 2), HiSixTheme.gratitude),
      log(DateTime(2026, 11, 30), HiSixTheme.love),
    ];
    final stats = EmotionStats.compute(
      logs,
      today: today,
      period: StatsPeriod.month,
    );

    expect(stats.total, 2);
    expect(stats.counts[HiSixTheme.gratitude], 2);
    expect(stats.counts[HiSixTheme.love], 0);
  });

  test('week runs Monday to Sunday', () {
    final logs = [
      log(DateTime(2026, 11, 30), HiSixTheme.love), // Monday
      log(DateTime(2026, 12, 6), HiSixTheme.love), // Sunday
      log(DateTime(2026, 11, 29), HiSixTheme.love), // previous Sunday
    ];
    final stats = EmotionStats.compute(
      logs,
      today: today,
      period: StatsPeriod.week,
    );

    expect(stats.total, 2);
  });

  test('streak counts days in a row ending today', () {
    final logs = [
      log(DateTime(2026, 12, 2), HiSixTheme.love),
      log(DateTime(2026, 12, 1), HiSixTheme.love),
      log(DateTime(2026, 11, 30), HiSixTheme.love),
      log(DateTime(2026, 11, 28), HiSixTheme.love),
    ];
    final stats = EmotionStats.compute(
      logs,
      today: today,
      period: StatsPeriod.month,
    );

    expect(stats.streak, 3);
  });

  test('streak counts back from yesterday when today is empty', () {
    final logs = [
      log(DateTime(2026, 12, 1), HiSixTheme.love),
      log(DateTime(2026, 11, 30), HiSixTheme.love),
    ];
    final stats = EmotionStats.compute(
      logs,
      today: today,
      period: StatsPeriod.month,
    );

    expect(stats.streak, 2);
  });

  test('no logs gives zeros', () {
    final stats = EmotionStats.compute(
      [],
      today: today,
      period: StatsPeriod.month,
    );

    expect(stats.total, 0);
    expect(stats.streak, 0);
    expect(stats.counts.values.every((count) => count == 0), isTrue);
  });
}
