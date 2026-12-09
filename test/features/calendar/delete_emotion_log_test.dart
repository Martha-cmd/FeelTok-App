import 'package:feeltok/core/constants/hi_six_theme.dart';
import 'package:feeltok/core/utils/date_labels.dart';
import 'package:feeltok/features/calendar/data/emotion_log.dart';
import 'package:feeltok/features/calendar/data/emotion_log_store.dart';
import 'package:flutter_test/flutter_test.dart';

EmotionLog _logMadeAgo(Duration ago, DateTime now) => EmotionLog(
  id: 'x',
  date: DateLabels.dateOnly(now),
  theme: HiSixTheme.love,
  createdAt: now.subtract(ago),
);

void main() {
  final now = DateTime(2026, 12, 9, 15);

  test('a fresh log can be deleted for the whole 5 hours', () {
    final left = _logMadeAgo(Duration.zero, now).deletableFor(now);
    expect(left, const Duration(hours: 5));
  });

  test('the time left counts down', () {
    final left = _logMadeAgo(const Duration(hours: 3), now).deletableFor(now);
    expect(left, const Duration(hours: 2));
  });

  test('after 5 hours it can no longer be deleted', () {
    expect(
      _logMadeAgo(const Duration(hours: 5), now).deletableFor(now),
      isNull,
    );
    expect(
      _logMadeAgo(const Duration(hours: 9), now).deletableFor(now),
      isNull,
    );
  });

  test('deleting removes the log from the calendar', () async {
    final today = DateLabels.dateOnly(DateTime.now());
    await EmotionLogStore.instance.add(
      theme: HiSixTheme.gratitude,
      date: today,
      note: 'Oops',
    );
    final log = EmotionLogStore.instance
        .logsOn(today)
        .firstWhere((l) => l.note == 'Oops');

    expect(log.deletableFor(DateTime.now()), isNotNull);
    await EmotionLogStore.instance.delete(log.id);

    expect(
      EmotionLogStore.instance.logsOn(today).any((l) => l.note == 'Oops'),
      isFalse,
    );
  });
}
