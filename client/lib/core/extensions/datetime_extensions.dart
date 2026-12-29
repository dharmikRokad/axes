import 'package:intl/intl.dart';

/// Date and time utility helpers aligned with backend `yyyy-MM-dd` keys.
extension DateTimeX on DateTime {
  /// Returns `yyyy-MM-dd` using local calendar date components.
  String get dateKey {
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  DateTime get startOfDay => DateTime(year, month, day);

  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  bool isSameCalendarDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  /// Formats time respecting user preference (`12h`, `24h`, or `system`).
  String formatTime({String timeFormat = 'system', bool use24Hour = false}) {
    final twentyFour = switch (timeFormat) {
      '24h' => true,
      '12h' => false,
      _ => use24Hour,
    };
    return twentyFour ? DateFormat('HH:mm').format(this) : DateFormat('h:mm a').format(this);
  }

  /// Formats short relative date labels (`Today`, `Tomorrow`, `Yesterday`, `Dec 25`).
  String formatRelativeLabel([DateTime? reference]) {
    final now = reference ?? DateTime.now();
    final today = now.startOfDay;
    final diff = startOfDay.difference(today).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff == -1) return 'Yesterday';
    return DateFormat('MMM d').format(this);
  }

  /// Parses user's `startWeekOn` preference string into ISO weekday integer.
  static int parseStartWeekOn(String value) {
    return switch (value) {
      'sunday' => DateTime.sunday,
      'saturday' => DateTime.saturday,
      _ => DateTime.monday,
    };
  }
}
