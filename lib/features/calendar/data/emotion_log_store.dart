import 'package:flutter/foundation.dart';

import '../../../core/constants/hi_six_theme.dart';
import '../../../core/utils/date_labels.dart';
import 'emotion_log.dart';

/// Holds emotion logs in memory while the backend is mocked. Both the
/// calendar and the Emotions Index read from it.
class EmotionLogStore extends ChangeNotifier {
  EmotionLogStore._() {
    final today = DateLabels.dateOnly(DateTime.now());
    // Made-up history: (days ago, theme, note).
    const sample = [
      (0, HiSixTheme.gratitude, 'Thanked my sister for helping with the move'),
      (1, HiSixTheme.love, 'Long call with my grandmother'),
      (2, HiSixTheme.gratitude, 'Coffee with a friend who listened'),
      (3, HiSixTheme.thankYou, 'Thanked my mentor'),
      (4, HiSixTheme.appreciation, ''),
      (6, HiSixTheme.gratitude, 'A quiet, good day'),
      (9, HiSixTheme.love, ''),
      (10, HiSixTheme.mindfulness, 'Ten minutes of breathing before work'),
      (13, HiSixTheme.gratitude, ''),
      (15, HiSixTheme.apology, 'Said sorry to my brother'),
      (18, HiSixTheme.thankYou, ''),
      (21, HiSixTheme.love, ''),
      (24, HiSixTheme.gratitude, ''),
    ];
    for (final (daysAgo, theme, note) in sample) {
      final date = today.subtract(Duration(days: daysAgo));
      _logs.add(
        EmotionLog(
          id: 's$daysAgo${theme.name}',
          date: date,
          theme: theme,
          note: note,
          createdAt: date.add(const Duration(hours: 12, minutes: 6)),
        ),
      );
    }
  }

  static final EmotionLogStore instance = EmotionLogStore._();

  final List<EmotionLog> _logs = [];

  List<EmotionLog> get all => List.unmodifiable(_logs);

  List<EmotionLog> logsOn(DateTime day) {
    return _logs.where((log) => DateLabels.sameDay(log.date, day)).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  bool hasLogsOn(DateTime day) => logsOn(day).isNotEmpty;

  void add({
    required HiSixTheme theme,
    required DateTime date,
    String note = '',
  }) {
    final now = DateTime.now();
    _logs.add(
      EmotionLog(
        id: 'l${now.microsecondsSinceEpoch}',
        date: DateLabels.dateOnly(date),
        theme: theme,
        note: note.trim(),
        createdAt: DateLabels.sameDay(date, now) ? now : date,
      ),
    );
    notifyListeners();
  }
}
