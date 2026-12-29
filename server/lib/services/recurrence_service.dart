import 'package:axes_server/models/event.dart';
import 'package:axes_server/models/recurrence_rule.dart';

/// Expands recurring [Event] series into occurrences inside a date window.
class RecurrenceService {
  /// Expands [masterEvent] into occurrences in `[rangeStart, rangeEnd]`.
  List<Event> expandRecurringEvent({
    required Event masterEvent,
    required DateTime rangeStart,
    required DateTime rangeEnd,
    List<DateTime> exceptions = const [],
  }) {
    final start = masterEvent.startDateTime;
    if (start == null ||
        masterEvent.recurrenceRule == null ||
        masterEvent.recurrenceRule!.isEmpty) {
      return [masterEvent];
    }

    final instances = <Event>[];
    final rrule = RecurrenceRule.fromRRULE(masterEvent.recurrenceRule!);
    final startUtc = start.toUtc();
    final duration = masterEvent.endDateTime?.difference(start);
    final maxInstances = rrule.count ?? 365;

    var currentDate = startUtc;
    var instanceCount = 0;

    while (!currentDate.isAfter(rangeEnd) && instanceCount < maxInstances) {
      if (rrule.until != null && currentDate.isAfter(rrule.until!)) {
        break;
      }

      final instanceEnd = duration != null ? currentDate.add(duration) : null;
      final overlapsRange = !currentDate.isAfter(rangeEnd) &&
          !(instanceEnd ?? currentDate).isBefore(rangeStart);

      if (overlapsRange && !_isException(currentDate, exceptions)) {
        instances.add(
          masterEvent.copyWith(
            id: '${masterEvent.id}_${currentDate.toIso8601String()}',
            startDateTime: currentDate,
            endDateTime: instanceEnd,
            baseEventId: masterEvent.id,
          ),
        );
      }

      instanceCount++;
      if (rrule.count != null && instanceCount >= rrule.count!) {
        break;
      }

      final nextDate = _getNextOccurrence(
        currentDate,
        rrule,
        anchorDay: startUtc.day,
      );
      if (!nextDate.isAfter(currentDate)) {
        break;
      }
      currentDate = nextDate;
    }

    return instances;
  }

  DateTime _getNextOccurrence(
    DateTime current,
    RecurrenceRule rrule, {
    required int anchorDay,
  }) {
    switch (rrule.frequency) {
      case Frequency.daily:
        return current.add(Duration(days: rrule.interval));

      case Frequency.weekly:
        final validDays =
            rrule.byWeekDay.where((d) => d >= 0 && d < 7).toSet();
        if (validDays.isNotEmpty) {
          var next = current.add(const Duration(days: 1));
          for (var guard = 0; guard < 14 * rrule.interval; guard++) {
            if (next.weekday % 7 == 0 && rrule.interval > 1) {
              next = next.add(Duration(days: 7 * (rrule.interval - 1)));
            }
            if (validDays.contains(next.weekday % 7)) {
              return next;
            }
            next = next.add(const Duration(days: 1));
          }
        }
        return current.add(Duration(days: 7 * rrule.interval));

      case Frequency.monthly:
        final targetDay = rrule.byMonthDay.isNotEmpty
            ? rrule.byMonthDay.first
            : anchorDay;
        return _addMonthsClamped(current, rrule.interval, targetDay);

      case Frequency.yearly:
        return _addMonthsClamped(current, 12 * rrule.interval, anchorDay);
    }
  }

  DateTime _addMonthsClamped(DateTime current, int monthsToAdd, int targetDay) {
    final totalMonths = (current.year * 12 + (current.month - 1)) + monthsToAdd;
    final targetYear = totalMonths ~/ 12;
    final targetMonth = (totalMonths % 12) + 1;
    final daysInTargetMonth = DateTime.utc(targetYear, targetMonth + 1, 0).day;
    final clampedDay =
        targetDay > daysInTargetMonth ? daysInTargetMonth : targetDay;
    return DateTime.utc(
      targetYear,
      targetMonth,
      clampedDay,
      current.hour,
      current.minute,
      current.second,
      current.millisecond,
    );
  }

  bool _isException(DateTime date, List<DateTime> exceptions) {
    return exceptions.any(
      (ex) =>
          ex.year == date.year && ex.month == date.month && ex.day == date.day,
    );
  }
}
