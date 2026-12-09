/// Plain-language date and time labels, written by hand so the app needs no
/// date-formatting package.
abstract final class DateLabels {
  static const List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  static const List<String> _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// Monday first, as in the calendar design.
  static const List<String> weekdayHeaders = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  /// The date as the database stores it, for example 2026-12-08.
  static String isoDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static String monthName(int month) => _months[month - 1];

  static String monthYear(DateTime date) =>
      '${monthName(date.month)} ${date.year}';

  /// "Thursday 14 Nov"
  static String dayLong(DateTime date) {
    final weekday = _weekdays[date.weekday - 1];
    return '$weekday ${date.day} ${monthName(date.month).substring(0, 3)}';
  }

  /// "8:00 AM"
  static String time(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final suffix = date.hour < 12 ? 'AM' : 'PM';
    return '$hour:$minute $suffix';
  }

  /// "2h ago", "Yesterday", "3d ago"
  static String relative(DateTime date, DateTime now) {
    final difference = now.difference(date);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    if (difference.inDays == 1) return 'Yesterday';
    return '${difference.inDays}d ago';
  }
}
