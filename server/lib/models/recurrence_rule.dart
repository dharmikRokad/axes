import 'package:freezed_annotation/freezed_annotation.dart';

part 'recurrence_rule.freezed.dart';
part 'recurrence_rule.g.dart';

/// Recurrence cadence for repeating events, tasks, or countdowns.
enum Frequency {
  /// Repeats every N days.
  daily,

  /// Repeats every N weeks (optionally on specific [RecurrenceRule.byWeekDay]).
  weekly,

  /// Repeats every N months.
  monthly,

  /// Repeats every N years.
  yearly,
}

/// Parsed representation of a simplified iCalendar RRULE string.
@freezed
abstract class RecurrenceRule with _$RecurrenceRule {
  /// Creates a [RecurrenceRule].
  const factory RecurrenceRule({
    required Frequency frequency,
    @Default(1) int interval,
    int? count,
    DateTime? until,
    @Default([]) List<int> byWeekDay,
    @Default([]) List<int> byMonthDay,
    @Default([]) List<int> byMonth,
  }) = _RecurrenceRule;

  /// Deserializes a [RecurrenceRule] from JSON.
  factory RecurrenceRule.fromJson(Map<String, dynamic> json) =>
      _$RecurrenceRuleFromJson(json);

  /// Parses an RRULE string such as `FREQ=WEEKLY;INTERVAL=1;BYDAY=MO,WE`.
  factory RecurrenceRule.fromRRULE(String rrule) {
    final parts = rrule.split(';');
    Frequency? freq;
    var interval = 1;
    int? count;
    DateTime? until;
    final byWeekDay = <int>[];
    final byMonthDay = <int>[];
    final byMonth = <int>[];

    for (final part in parts) {
      final kv = part.split('=');
      if (kv.length != 2) continue;

      final key = kv[0].trim().toUpperCase();
      final value = kv[1].trim();

      switch (key) {
        case 'FREQ':
          freq = Frequency.values.firstWhere(
            (f) => f.name.toUpperCase() == value.toUpperCase(),
            orElse: () => Frequency.daily,
          );
        case 'INTERVAL':
          final parsed = int.tryParse(value);
          if (parsed != null && parsed > 0) interval = parsed;
        case 'COUNT':
          count = int.tryParse(value);
        case 'UNTIL':
          until = DateTime.tryParse(value);
        case 'BYDAY':
          for (final day in value.split(',')) {
            final idx = _dayCodeToIndex(day.trim().toUpperCase());
            if (idx != null && !byWeekDay.contains(idx)) {
              byWeekDay.add(idx);
            }
          }
        case 'BYMONTHDAY':
          for (final s in value.split(',')) {
            final day = int.tryParse(s.trim());
            if (day != null) byMonthDay.add(day);
          }
        case 'BYMONTH':
          for (final s in value.split(',')) {
            final month = int.tryParse(s.trim());
            if (month != null) byMonth.add(month);
          }
      }
    }

    return RecurrenceRule(
      frequency: freq ?? Frequency.daily,
      interval: interval,
      count: count,
      until: until,
      byWeekDay: byWeekDay..sort(),
      byMonthDay: byMonthDay,
      byMonth: byMonth,
    );
  }
}

int? _dayCodeToIndex(String code) {
  switch (code) {
    case 'SU':
      return 0;
    case 'MO':
      return 1;
    case 'TU':
      return 2;
    case 'WE':
      return 3;
    case 'TH':
      return 4;
    case 'FR':
      return 5;
    case 'SA':
      return 6;
    default:
      return null;
  }
}

/// Serialization helper converting [RecurrenceRule] back to RRULE format.
extension ToRRULE on RecurrenceRule {
  /// Formats this rule as an RRULE string.
  String toRRULE() {
    final parts = <String>['FREQ=${frequency.name.toUpperCase()}'];

    if (interval > 1) {
      parts.add('INTERVAL=$interval');
    }
    if (count != null) {
      parts.add('COUNT=$count');
    }
    if (until != null) {
      parts.add('UNTIL=${until!.toUtc().toIso8601String()}');
    }
    if (byWeekDay.isNotEmpty) {
      const dayNames = ['SU', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA'];
      final days = byWeekDay
          .where((d) => d >= 0 && d < 7)
          .map((d) => dayNames[d])
          .join(',');
      if (days.isNotEmpty) {
        parts.add('BYDAY=$days');
      }
    }
    if (byMonthDay.isNotEmpty) {
      parts.add('BYMONTHDAY=${byMonthDay.join(',')}');
    }
    if (byMonth.isNotEmpty) {
      parts.add('BYMONTH=${byMonth.join(',')}');
    }

    return parts.join(';');
  }
}
