import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/notifications/scheduled_reminder_spec.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';

/// Pure Dart planner converting Events, Tasks, Habits, and Countdowns
/// into upcoming local notification specifications.
class ReminderScheduleCalculator {
  const ReminderScheduleCalculator();

  static const int defaultMaxNotifications = 56;
  static const int defaultHabitHorizonDays = 7;

  /// Generates a deterministic positive 32-bit notification ID from [key].
  static int stableNotificationId(String key) {
    var hash = 0x811c9dc5;
    for (final unit in key.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xFFFFFFFF;
    }
    final positive = hash & 0x7FFFFFFF;
    return positive == 0 ? 1 : positive;
  }

  /// Evaluates whether [habit] is scheduled on calendar [date], mirroring
  /// backend habit cadence rules.
  bool isHabitDueOnDate(HabitEntity habit, DateTime date) {
    if (habit.archived) return false;

    final dayUtc = DateTime.utc(date.year, date.month, date.day);
    final localStart = habit.startDate.toLocal();
    final startUtc = DateTime.utc(
      localStart.year,
      localStart.month,
      localStart.day,
    );
    if (dayUtc.isBefore(startUtc)) return false;

    final daysSinceStart = dayUtc.difference(startUtc).inDays;
    if (habit.goalDays != null && daysSinceStart >= habit.goalDays!) {
      return false;
    }

    switch (habit.frequencyType) {
      case HabitFrequencyType.daily:
        return habit.weekDays.isEmpty ||
            habit.weekDays.contains(dayUtc.weekday);
      case HabitFrequencyType.interval:
        final step = habit.intervalDays < 1 ? 1 : habit.intervalDays;
        return daysSinceStart % step == 0;
      case HabitFrequencyType.weekly:
        return true;
    }
  }

  /// Builds a chronologically ordered list of upcoming local notifications
  /// capped at [maxCount] so platform limits (e.g., iOS 64) are never exceeded.
  List<ScheduledReminderSpec> buildSchedule({
    required DateTime now,
    List<EventEntity> events = const [],
    List<HabitEntity> habits = const [],
    List<CountdownEntity> countdowns = const [],
    bool use24HourTime = false,
    int habitHorizonDays = defaultHabitHorizonDays,
    int maxCount = defaultMaxNotifications,
  }) {
    final specs = <ScheduledReminderSpec>[];
    final seenIds = <int>{};

    void addUnique(ScheduledReminderSpec spec) {
      if (!spec.triggerAt.isAfter(now)) return;
      if (seenIds.add(spec.id)) {
        specs.add(spec);
      }
    }

    for (final event in events) {
      _collectEventReminders(
        event: event,
        now: now,
        use24HourTime: use24HourTime,
        emit: addUnique,
      );
    }

    for (final habit in habits) {
      _collectHabitReminders(
        habit: habit,
        now: now,
        horizonDays: habitHorizonDays,
        use24HourTime: use24HourTime,
        emit: addUnique,
      );
    }

    for (final countdown in countdowns) {
      _collectCountdownReminders(
        countdown: countdown,
        now: now,
        emit: addUnique,
      );
    }

    specs.sort((a, b) {
      final timeCompare = a.triggerAt.compareTo(b.triggerAt);
      if (timeCompare != 0) return timeCompare;
      return a.id.compareTo(b.id);
    });

    if (specs.length > maxCount) {
      return specs.sublist(0, maxCount);
    }
    return specs;
  }

  void _collectEventReminders({
    required EventEntity event,
    required DateTime now,
    required bool use24HourTime,
    required void Function(ScheduledReminderSpec spec) emit,
  }) {
    if (event.isCompleted ||
        event.startDateTime == null ||
        event.reminders.isEmpty) {
      return;
    }

    final startLocal = event.startDateTime!.toLocal();
    final isTimed = event.hasTime && !event.allDay;
    final anchor = isTimed
        ? startLocal
        : DateTime(startLocal.year, startLocal.month, startLocal.day, 9, 0);

    final baseIdentity = event.baseEventId ?? event.id;
    final kind = event.type == EventType.task
        ? ReminderEntityKind.task
        : ReminderEntityKind.event;
    final payload = startLocal.isSameCalendarDay(now) ? '/today' : '/calendar';
    final locationSuffix =
        event.location.trim().isNotEmpty ? ' • ${event.location.trim()}' : '';
    final timeLabel = anchor.formatTime(use24Hour: use24HourTime);

    final seenOffsets = <int>{};
    for (final reminder in event.reminders) {
      final offsetMinutes = _parseInt(reminder['offsetMinutes']);
      if (offsetMinutes == null || offsetMinutes < 0) continue;
      if (!seenOffsets.add(offsetMinutes)) continue;

      final triggerAt = anchor.subtract(Duration(minutes: offsetMinutes));
      final body = _buildEventBody(
        kind: kind,
        isTimed: isTimed,
        offsetMinutes: offsetMinutes,
        timeLabel: timeLabel,
        locationSuffix: locationSuffix,
      );

      final id = stableNotificationId(
        '${kind.name}:$baseIdentity:${startLocal.millisecondsSinceEpoch}:$offsetMinutes',
      );

      emit(
        ScheduledReminderSpec(
          id: id,
          kind: kind,
          entityId: event.id,
          triggerAt: triggerAt,
          title: event.title,
          body: body,
          payload: payload,
          highUrgency: event.priority == EventPriority.high,
        ),
      );
    }
  }

  void _collectHabitReminders({
    required HabitEntity habit,
    required DateTime now,
    required int horizonDays,
    required bool use24HourTime,
    required void Function(ScheduledReminderSpec spec) emit,
  }) {
    if (habit.archived || habit.reminders.isEmpty || horizonDays <= 0) return;

    final today = now.startOfDay;
    final completedKeys = <String>{
      if (habit.dateLog?.completed ?? false) habit.dateLog!.dateKey,
      for (final log in habit.logs)
        if (log.completed) log.dateKey,
    };

    for (var dayOffset = 0; dayOffset < horizonDays; dayOffset++) {
      final day = DateTime(today.year, today.month, today.day + dayOffset);
      final dayKey = day.dateKey;
      if (completedKeys.contains(dayKey)) continue;
      if (!isHabitDueOnDate(habit, day)) continue;

      for (final rawTime in habit.reminders) {
        final parsed = _parseHourMinute(rawTime);
        if (parsed == null) continue;

        final triggerAt = DateTime(
          day.year,
          day.month,
          day.day,
          parsed.hour,
          parsed.minute,
        );
        final timeLabel = triggerAt.formatTime(use24Hour: use24HourTime);

        emit(
          ScheduledReminderSpec(
            id: stableNotificationId(
              'habit:${habit.id}:$dayKey:$rawTime:0',
            ),
            kind: ReminderEntityKind.habit,
            entityId: habit.id,
            triggerAt: triggerAt,
            title: habit.name,
            body: '${habit.section} habit • $timeLabel',
            payload: '/habits/${habit.id}',
            highUrgency: habit.constantReminder,
          ),
        );

        if (habit.constantReminder && dayOffset <= 1) {
          emit(
            ScheduledReminderSpec(
              id: stableNotificationId(
                'habit:${habit.id}:$dayKey:$rawTime:1',
              ),
              kind: ReminderEntityKind.habit,
              entityId: habit.id,
              triggerAt: triggerAt.add(const Duration(minutes: 10)),
              title: '${habit.name} (Reminder)',
              body: 'Still due for ${habit.section} today',
              payload: '/habits/${habit.id}',
              highUrgency: true,
            ),
          );
        }
      }
    }
  }

  void _collectCountdownReminders({
    required CountdownEntity countdown,
    required DateTime now,
    required void Function(ScheduledReminderSpec spec) emit,
  }) {
    if (countdown.reminders.isEmpty) return;

    final baseDay = (countdown.effectiveDate ?? countdown.targetDate).startOfDay;
    final ageSuffix = countdown.showAge && countdown.ageYears != null
        ? ' (${countdown.ageYears} yrs)'
        : '';

    final seenEntries = <String>{};
    for (final reminder in countdown.reminders) {
      final daysBefore = _parseInt(reminder['daysBefore']) ?? 0;
      if (daysBefore < 0) continue;

      final rawTime = (reminder['time'] as String?)?.trim() ?? '09:00';
      final parsed = _parseHourMinute(rawTime) ?? (hour: 9, minute: 0);
      final dedupeKey = '$daysBefore:${parsed.hour}:${parsed.minute}';
      if (!seenEntries.add(dedupeKey)) continue;

      final triggerDay = DateTime(
        baseDay.year,
        baseDay.month,
        baseDay.day - daysBefore,
      );
      final triggerAt = DateTime(
        triggerDay.year,
        triggerDay.month,
        triggerDay.day,
        parsed.hour,
        parsed.minute,
      );

      final body = daysBefore == 0
          ? '${countdown.name} is today!$ageSuffix'
          : 'In $daysBefore ${daysBefore == 1 ? 'day' : 'days'} • ${countdown.name}$ageSuffix';

      emit(
        ScheduledReminderSpec(
          id: stableNotificationId(
            'countdown:${countdown.id}:${baseDay.dateKey}:$dedupeKey:0',
          ),
          kind: ReminderEntityKind.countdown,
          entityId: countdown.id,
          triggerAt: triggerAt,
          title: countdown.name,
          body: body,
          payload: '/countdowns/${countdown.id}',
          highUrgency: countdown.constantReminder,
        ),
      );

      if (countdown.constantReminder && daysBefore == 0) {
        emit(
          ScheduledReminderSpec(
            id: stableNotificationId(
              'countdown:${countdown.id}:${baseDay.dateKey}:$dedupeKey:1',
            ),
            kind: ReminderEntityKind.countdown,
            entityId: countdown.id,
            triggerAt: triggerAt.add(const Duration(minutes: 15)),
            title: '${countdown.name} (Follow-up)',
            body: body,
            payload: '/countdowns/${countdown.id}',
            highUrgency: true,
          ),
        );
      }
    }
  }

  String _buildEventBody({
    required ReminderEntityKind kind,
    required bool isTimed,
    required int offsetMinutes,
    required String timeLabel,
    required String locationSuffix,
  }) {
    final kindLabel = kind == ReminderEntityKind.task ? 'Task' : 'Event';
    if (!isTimed) {
      if (offsetMinutes == 0) {
        return '$kindLabel scheduled for today$locationSuffix';
      }
      return '$kindLabel reminder (${_formatOffset(offsetMinutes)} early)$locationSuffix';
    }

    if (offsetMinutes == 0) {
      return '$kindLabel starting at $timeLabel$locationSuffix';
    }
    return 'In ${_formatOffset(offsetMinutes)} ($timeLabel)$locationSuffix';
  }

  String _formatOffset(int minutes) {
    if (minutes % 1440 == 0 && minutes >= 1440) {
      final days = minutes ~/ 1440;
      return '$days ${days == 1 ? 'day' : 'days'}';
    }
    if (minutes % 60 == 0 && minutes >= 60) {
      final hours = minutes ~/ 60;
      return '$hours ${hours == 1 ? 'hr' : 'hrs'}';
    }
    return '$minutes min';
  }

  int? _parseInt(Object? raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw.trim());
    return null;
  }

  ({int hour, int minute})? _parseHourMinute(String raw) {
    final parts = raw.trim().split(':');
    if (parts.length != 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null ||
        minute == null ||
        hour < 0 ||
        hour > 23 ||
        minute < 0 ||
        minute > 59) {
      return null;
    }
    return (hour: hour, minute: minute);
  }
}
