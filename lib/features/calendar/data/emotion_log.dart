import '../../../core/constants/hi_six_theme.dart';

/// A private entry for a date: a Hi Six theme and an optional note.
class EmotionLog {
  const EmotionLog({
    required this.id,
    required this.date,
    required this.theme,
    required this.createdAt,
    this.note = '',
  });

  /// A row of the `emotion_logs` table.
  factory EmotionLog.fromRow(Map<String, dynamic> row) {
    return EmotionLog(
      id: row['id'] as String,
      date: DateTime.parse(row['log_date'] as String),
      theme: HiSixTheme.values.byName(row['theme'] as String),
      note: row['note'] as String,
      createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
    );
  }

  final String id;

  /// The day the emotion belongs to, with no time of day.
  final DateTime date;
  final HiSixTheme theme;
  final DateTime createdAt;
  final String note;

  /// How long after logging an emotion it can still be deleted, to undo a
  /// mistake. The database enforces the same limit.
  static const Duration deleteWindow = Duration(hours: 5);

  /// Time left to delete this log, or null once the window has closed.
  Duration? deletableFor(DateTime now) {
    final left = deleteWindow - now.difference(createdAt);
    return left > Duration.zero ? left : null;
  }
}
