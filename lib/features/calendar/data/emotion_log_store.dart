import 'package:flutter/foundation.dart';

import '../../../core/config/dev_flags.dart';
import '../../../core/constants/hi_six_theme.dart';
import '../../../core/utils/date_labels.dart';
import 'emotion_log.dart';
import 'emotion_log_repository.dart';

/// The person's emotion logs, read by the calendar and the Emotions Index.
/// Made up with the mock backend, from Supabase otherwise.
class EmotionLogStore extends ChangeNotifier {
  EmotionLogStore._();

  static final EmotionLogStore instance = EmotionLogStore._();

  final EmotionLogRepository _repository = EmotionLogRepository();

  late List<EmotionLog> _logs = _initialLogs();
  bool _isLoaded = false;

  bool get isLoaded => DevFlags.mockBackend || _isLoaded;

  List<EmotionLog> get all => List.unmodifiable(_logs);

  List<EmotionLog> logsOn(DateTime day) {
    return _logs.where((log) => DateLabels.sameDay(log.date, day)).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  bool hasLogsOn(DateTime day) => logsOn(day).isNotEmpty;

  Future<void> load() async {
    if (DevFlags.mockBackend) return;
    _logs = await _repository.mine();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> add({
    required HiSixTheme theme,
    required DateTime date,
    String note = '',
  }) async {
    final EmotionLog log;
    if (DevFlags.mockBackend) {
      final now = DateTime.now();
      log = EmotionLog(
        id: 'l${now.microsecondsSinceEpoch}',
        date: DateLabels.dateOnly(date),
        theme: theme,
        note: note.trim(),
        createdAt: DateLabels.sameDay(date, now) ? now : date,
      );
    } else {
      log = await _repository.create(
        theme: theme,
        date: date,
        note: note.trim(),
      );
    }
    _logs = [..._logs, log];
    notifyListeners();
  }

  void clear() {
    _logs = _initialLogs();
    _isLoaded = false;
    notifyListeners();
  }

  static List<EmotionLog> _initialLogs() =>
      DevFlags.mockBackend ? _sampleLogs() : [];

  static List<EmotionLog> _sampleLogs() {
    final today = DateLabels.dateOnly(DateTime.now());
    final logs = <EmotionLog>[];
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
      logs.add(
        EmotionLog(
          id: 's$daysAgo${theme.name}',
          date: date,
          theme: theme,
          note: note,
          createdAt: date.add(const Duration(hours: 12, minutes: 6)),
        ),
      );
    }
    return logs;
  }
}
