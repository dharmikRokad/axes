import 'package:axes_server/models/habit.dart';
import 'package:axes_server/models/habit_log.dart';
import 'package:axes_server/utils/mongo_helpers.dart';

/// Pure scheduling, streak calculation, and calendar expansion for habits.
class HabitService {
  /// Returns `true` if [habit] is scheduled for the calendar date of [date].
  bool isHabitDueOnDate(Habit habit, DateTime date) {
    if (habit.archived) return false;

    final day = _dateOnlyUtc(date);
    final start = _dateOnlyUtc(habit.startDate);
    if (day.isBefore(start)) return false;

    final daysSinceStart = day.difference(start).inDays;
    if (habit.goalDays != null && daysSinceStart >= habit.goalDays!) {
      return false;
    }

    switch (habit.frequencyType) {
      case HabitFrequencyType.daily:
        if (habit.weekDays.isEmpty) return true;
        return habit.weekDays.contains(day.weekday);
      case HabitFrequencyType.interval:
        final step = habit.intervalDays < 1 ? 1 : habit.intervalDays;
        return daysSinceStart % step == 0;
      case HabitFrequencyType.weekly:
        return true;
    }
  }

  /// Calculates the current consecutive streak for [habit] as of [asOfDate].
  int calculateCurrentStreak(
    Habit habit,
    List<HabitLog> logs,
    DateTime asOfDate,
  ) {
    final completedKeys = <String>{
      for (final log in logs)
        if (log.completed) log.dateKey,
    };

    if (habit.frequencyType == HabitFrequencyType.weekly) {
      return _calculateWeeklyStreak(habit, completedKeys, asOfDate);
    }

    final today = _dateOnlyUtc(asOfDate);
    final start = _dateOnlyUtc(habit.startDate);
    if (today.isBefore(start)) return 0;

    var cursor = today;
    if (isHabitDueOnDate(habit, today) &&
        !completedKeys.contains(formatDateKey(today))) {
      cursor = today.subtract(const Duration(days: 1));
    }

    var streak = 0;
    for (var i = 0; i < 3650 && !cursor.isBefore(start); i++) {
      if (isHabitDueOnDate(habit, cursor)) {
        if (completedKeys.contains(formatDateKey(cursor))) {
          streak++;
        } else {
          break;
        }
      }
      cursor = cursor.subtract(const Duration(days: 1));
    }

    return streak;
  }

  int _calculateWeeklyStreak(
    Habit habit,
    Set<String> completedKeys,
    DateTime asOfDate,
  ) {
    final target = habit.weeklyTarget < 1 ? 1 : habit.weeklyTarget;
    final start = _dateOnlyUtc(habit.startDate);
    final startWeek = _startOfIsoWeek(start);
    var weekCursor = _startOfIsoWeek(_dateOnlyUtc(asOfDate));
    if (weekCursor.isBefore(startWeek)) return 0;

    int countWeekCompletions(DateTime weekStart) {
      var count = 0;
      for (var d = 0; d < 7; d++) {
        final day = weekStart.add(Duration(days: d));
        if (completedKeys.contains(formatDateKey(day))) count++;
      }
      return count;
    }

    if (countWeekCompletions(weekCursor) < target) {
      weekCursor = weekCursor.subtract(const Duration(days: 7));
    }

    var streak = 0;
    for (var i = 0; i < 520 && !weekCursor.isBefore(startWeek); i++) {
      if (countWeekCompletions(weekCursor) >= target) {
        streak++;
        weekCursor = weekCursor.subtract(const Duration(days: 7));
      } else {
        break;
      }
    }
    return streak;
  }

  /// Expands [habit] into calendar feed entries for `[rangeStart, rangeEnd]`.
  List<Map<String, dynamic>> expandHabitCalendarOccurrences({
    required Habit habit,
    required DateTime rangeStart,
    required DateTime rangeEnd,
    Map<String, HabitLog> logsByDateKey = const {},
  }) {
    if (!habit.showInCalendar || habit.archived) return [];

    final startDay = _dateOnlyUtc(rangeStart);
    final endDay = _dateOnlyUtc(rangeEnd);
    final occurrences = <Map<String, dynamic>>[];

    for (var day = startDay;
        !day.isAfter(endDay);
        day = day.add(const Duration(days: 1))) {
      if (!isHabitDueOnDate(habit, day)) continue;

      final key = formatDateKey(day);
      final log = logsByDateKey[key];

      if (habit.reminders.isEmpty) {
        occurrences.add({
          'id': '${habit.id}_$key',
          'habitId': habit.id,
          'name': habit.name,
          'icon': habit.icon,
          'color': habit.color,
          'section': habit.section,
          'dateKey': key,
          'reminderTime': null,
          'allDay': true,
          'scheduledDateTime': day.toIso8601String(),
          'completed': log?.completed ?? false,
          'value': log?.value ?? 0,
          'goal': habit.goal.toJson(),
        });
        continue;
      }

      for (final timeStr in habit.reminders) {
        final hm = _parseHourMinute(timeStr);
        if (hm == null) continue;
        final dt = DateTime.utc(day.year, day.month, day.day, hm.$1, hm.$2);
        if (dt.isBefore(rangeStart.toUtc()) || dt.isAfter(rangeEnd.toUtc())) {
          continue;
        }
        occurrences.add({
          'id': '${habit.id}_${key}_$timeStr',
          'habitId': habit.id,
          'name': habit.name,
          'icon': habit.icon,
          'color': habit.color,
          'section': habit.section,
          'dateKey': key,
          'reminderTime': timeStr,
          'allDay': false,
          'scheduledDateTime': dt.toIso8601String(),
          'completed': log?.completed ?? false,
          'value': log?.value ?? 0,
          'goal': habit.goal.toJson(),
        });
      }
    }

    return occurrences;
  }

  DateTime _dateOnlyUtc(DateTime d) {
    final utc = d.toUtc();
    return DateTime.utc(utc.year, utc.month, utc.day);
  }

  DateTime _startOfIsoWeek(DateTime day) {
    return day.subtract(Duration(days: day.weekday - 1));
  }

  (int, int)? _parseHourMinute(String value) {
    final match = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(value.trim());
    if (match == null) return null;
    final h = int.parse(match.group(1)!);
    final m = int.parse(match.group(2)!);
    if (h < 0 || h > 23 || m < 0 || m > 59) return null;
    return (h, m);
  }
}
