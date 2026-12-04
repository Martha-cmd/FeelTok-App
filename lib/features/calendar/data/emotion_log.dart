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

  final String id;

  /// The day the emotion belongs to, with no time of day.
  final DateTime date;
  final HiSixTheme theme;
  final DateTime createdAt;
  final String note;
}
