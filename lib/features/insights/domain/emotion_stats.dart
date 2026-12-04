import '../../../core/constants/hi_six_theme.dart';
import '../../../core/utils/date_labels.dart';
import '../../calendar/data/emotion_log.dart';

enum StatsPeriod { week, month }

/// Counts per Hi Six theme for a period, the total, and the day streak.
/// Plain Dart so it can be unit tested.
class EmotionStats {
  const EmotionStats({
    required this.total,
    required this.counts,
    required this.streak,
  });

  final int total;
  final Map<HiSixTheme, int> counts;

  /// Days in a row, ending today, with at least one logged emotion. If today
  /// has none yet, the streak is counted back from yesterday.
  final int streak;

  static EmotionStats compute(
    List<EmotionLog> logs, {
    required DateTime today,
    required StatsPeriod period,
  }) {
    final day = DateLabels.dateOnly(today);
    final start = switch (period) {
      StatsPeriod.week => day.subtract(Duration(days: day.weekday - 1)),
      StatsPeriod.month => DateTime(day.year, day.month, 1),
    };
    final end = switch (period) {
      StatsPeriod.week => start.add(const Duration(days: 6)),
      StatsPeriod.month => DateTime(day.year, day.month + 1, 0),
    };

    final counts = {for (final theme in HiSixTheme.values) theme: 0};
    var total = 0;
    for (final log in logs) {
      final date = DateLabels.dateOnly(log.date);
      if (date.isBefore(start) || date.isAfter(end)) continue;
      counts[log.theme] = counts[log.theme]! + 1;
      total++;
    }

    return EmotionStats(
      total: total,
      counts: counts,
      streak: _streak(logs, day),
    );
  }

  static int _streak(List<EmotionLog> logs, DateTime today) {
    final days = {for (final log in logs) DateLabels.dateOnly(log.date)};
    var cursor = days.contains(today)
        ? today
        : today.subtract(const Duration(days: 1));

    var streak = 0;
    while (days.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }
}
