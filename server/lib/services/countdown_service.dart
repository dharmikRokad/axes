import 'package:axes_server/models/countdown.dart';
import 'package:axes_server/models/recurrence_rule.dart';
import 'package:axes_server/utils/mongo_helpers.dart';

/// Pure calculation helpers for countdowns, count-ups, ages, and calendar feed.
class CountdownService {
  /// Computes display metadata (`effectiveDate`, `daysDelta`, `ageYears`).
  Map<String, dynamic> computeStatus(Countdown countdown, DateTime asOfDate) {
    final today = _dateOnlyUtc(asOfDate);
    final baseDay = _dateOnlyUtc(countdown.targetDate);

    if (countdown.timerMode == TimerMode.countUp) {
      final daysSince = today.difference(baseDay).inDays;
      return {
        'effectiveDate': baseDay.toIso8601String(),
        'effectiveDateKey': formatDateKey(baseDay),
        'daysDelta': daysSince,
        'label': daysSince == 1 ? 'Day Since' : 'Days Since',
        if (countdown.showAge)
          'ageYears': _completedYears(baseDay, today),
      };
    }

    final nextDate = _nextOccurrenceOnOrAfter(countdown, today);
    final daysLeft = nextDate.difference(today).inDays;
    final ageYears =
        countdown.showAge ? (nextDate.year - baseDay.year) : null;

    return {
      'effectiveDate': nextDate.toIso8601String(),
      'effectiveDateKey': formatDateKey(nextDate),
      'daysDelta': daysLeft,
      'label': daysLeft == 1 ? 'Day Left' : 'Days Left',
      if (ageYears != null && ageYears >= 0) 'ageYears': ageYears,
    };
  }

  /// Returns `true` if [countdown] should appear in Today on [asOfDate].
  bool isVisibleInSmartList(Countdown countdown, DateTime asOfDate) {
    switch (countdown.showInSmartList) {
      case 'never':
        return false;
      case 'always':
        return true;
      case 'on_the_day':
      default:
        final status = computeStatus(countdown, asOfDate);
        return status['daysDelta'] == 0;
    }
  }

  /// Enriches [countdown] JSON with computed status fields as of [asOfDate].
  Map<String, dynamic> toEnrichedJson(Countdown countdown, DateTime asOfDate) {
    return countdown.toJson()..addAll(computeStatus(countdown, asOfDate));
  }

  /// Expands [countdown] occurrences overlapping `[rangeStart, rangeEnd]`.
  List<Map<String, dynamic>> expandForCalendarRange({
    required Countdown countdown,
    required DateTime rangeStart,
    required DateTime rangeEnd,
  }) {
    final startDay = _dateOnlyUtc(rangeStart);
    final endDay = _dateOnlyUtc(rangeEnd);
    final baseDay = _dateOnlyUtc(countdown.targetDate);
    final occurrences = <Map<String, dynamic>>[];

    final rule = _parseRepeatRule(countdown.repeatRule);
    if (rule == null) {
      if (!baseDay.isBefore(startDay) && !baseDay.isAfter(endDay)) {
        occurrences.add(_occurrenceJson(countdown, baseDay));
      }
      return occurrences;
    }

    var cursor = baseDay;
    for (var guard = 0; guard < 1000 && !cursor.isAfter(endDay); guard++) {
      if (rule.until != null && cursor.isAfter(_dateOnlyUtc(rule.until!))) {
        break;
      }
      if (!cursor.isBefore(startDay)) {
        occurrences.add(_occurrenceJson(countdown, cursor));
      }
      if (rule.count != null && guard + 1 >= rule.count!) break;
      final next = _stepDate(cursor, rule, baseDay.day);
      if (!next.isAfter(cursor)) break;
      cursor = next;
    }

    return occurrences;
  }

  Map<String, dynamic> _occurrenceJson(Countdown countdown, DateTime day) {
    return {
      'id': '${countdown.id}_${formatDateKey(day)}',
      'countdownId': countdown.id,
      'name': countdown.name,
      'icon': countdown.icon,
      'color': countdown.color,
      'type': countdown.type.name,
      'timerMode': countdown.timerMode.name,
      'dateKey': formatDateKey(day),
      'scheduledDateTime': day.toIso8601String(),
      'allDay': true,
      if (countdown.showAge)
        'ageYears': (day.year - _dateOnlyUtc(countdown.targetDate).year),
    };
  }

  DateTime _nextOccurrenceOnOrAfter(Countdown countdown, DateTime today) {
    final baseDay = _dateOnlyUtc(countdown.targetDate);
    if (!baseDay.isBefore(today)) return baseDay;

    final rule = _parseRepeatRule(countdown.repeatRule);
    if (rule == null) return baseDay;

    var cursor = baseDay;
    for (var guard = 0; guard < 1000 && cursor.isBefore(today); guard++) {
      if (rule.until != null && cursor.isAfter(_dateOnlyUtc(rule.until!))) {
        return cursor;
      }
      final next = _stepDate(cursor, rule, baseDay.day);
      if (!next.isAfter(cursor)) break;
      cursor = next;
    }
    return cursor;
  }

  RecurrenceRule? _parseRepeatRule(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final trimmed = raw.trim().toUpperCase();
    if (trimmed == 'NONE') return null;
    if (!trimmed.contains('=')) {
      return RecurrenceRule.fromRRULE('FREQ=$trimmed');
    }
    return RecurrenceRule.fromRRULE(trimmed);
  }

  DateTime _stepDate(DateTime current, RecurrenceRule rule, int anchorDay) {
    switch (rule.frequency) {
      case Frequency.daily:
        return current.add(Duration(days: rule.interval));
      case Frequency.weekly:
        return current.add(Duration(days: 7 * rule.interval));
      case Frequency.monthly:
        return _addMonthsClamped(current, rule.interval, anchorDay);
      case Frequency.yearly:
        return _addMonthsClamped(current, 12 * rule.interval, anchorDay);
    }
  }

  DateTime _addMonthsClamped(DateTime current, int monthsToAdd, int anchorDay) {
    final totalMonths = (current.year * 12 + (current.month - 1)) + monthsToAdd;
    final targetYear = totalMonths ~/ 12;
    final targetMonth = (totalMonths % 12) + 1;
    final daysInMonth = DateTime.utc(targetYear, targetMonth + 1, 0).day;
    final day = anchorDay > daysInMonth ? daysInMonth : anchorDay;
    return DateTime.utc(targetYear, targetMonth, day);
  }

  int _completedYears(DateTime from, DateTime to) {
    var years = to.year - from.year;
    if (to.month < from.month ||
        (to.month == from.month && to.day < from.day)) {
      years--;
    }
    return years < 0 ? 0 : years;
  }

  DateTime _dateOnlyUtc(DateTime d) {
    final utc = d.toUtc();
    return DateTime.utc(utc.year, utc.month, utc.day);
  }
}
