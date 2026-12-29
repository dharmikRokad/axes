import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/event.dart';
import 'package:axes_server/models/habit_log.dart';
import 'package:axes_server/repositories/countdown_repository.dart';
import 'package:axes_server/repositories/event_repository.dart';
import 'package:axes_server/repositories/habit_repository.dart';
import 'package:axes_server/services/countdown_service.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /today` aggregating Overdue, Events, Tasks, Habits,
/// Countdowns, and Completed items.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.get) {
    return methodNotAllowed();
  }

  final authUser = context.read<AuthenticatedUser>();
  final eventRepo = context.read<EventRepository>();
  final habitRepo = context.read<HabitRepository>();
  final habitService = context.read<HabitService>();
  final countdownRepo = context.read<CountdownRepository>();
  final countdownService = context.read<CountdownService>();

  final params = context.request.uri.queryParameters;
  final rawDate = params['date'];
  final targetDate = tryParseDateKey(rawDate) ??
      tryParseDateTime(rawDate) ??
      DateTime.now().toUtc();
  if (rawDate != null &&
      tryParseDateKey(rawDate) == null &&
      tryParseDateTime(rawDate) == null) {
    return jsonError(
      HttpStatus.badRequest,
      'Invalid date parameter (expected yyyy-MM-dd or ISO-8601)',
    );
  }

  final dayStart =
      DateTime.utc(targetDate.year, targetDate.month, targetDate.day);
  final dayEnd = DateTime.utc(
    targetDate.year,
    targetDate.month,
    targetDate.day,
    23,
    59,
    59,
    999,
  );
  final dateKey = formatDateKey(dayStart);

  final listIds = params['listIds']
      ?.split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  final overdueFuture = eventRepo.getEvents(
    ownerId: authUser.id,
    listIds: listIds,
    overdueOnly: true,
    overdueBefore: dayStart,
    expandRecurrence: false,
  );
  final todayItemsFuture = eventRepo.getEvents(
    ownerId: authUser.id,
    listIds: listIds,
    from: dayStart,
    to: dayEnd,
  );
  final completedFuture = eventRepo.getEvents(
    ownerId: authUser.id,
    listIds: listIds,
    isCompleted: true,
    expandRecurrence: false,
  );
  final habitsFuture = habitRepo.getHabits(authUser.id);
  final logsFuture = habitRepo.getLogsForOwner(authUser.id);
  final countdownsFuture = countdownRepo.getCountdowns(authUser.id);

  final overdue = await overdueFuture;
  final todayItems = await todayItemsFuture;
  final allCompleted = await completedFuture;
  final habits = await habitsFuture;
  final habitLogs = await logsFuture;
  final countdowns = await countdownsFuture;

  final events = todayItems
      .where((e) => !e.isCompleted && e.type == EventType.event)
      .toList();
  final tasks = todayItems
      .where((e) => !e.isCompleted && e.type == EventType.task)
      .toList();

  final completedById = <String, Event>{};
  for (final e in todayItems) {
    if (e.isCompleted) completedById[e.id] = e;
  }
  for (final e in allCompleted) {
    final doneAt = e.completedAt?.toUtc();
    if (doneAt != null &&
        !doneAt.isBefore(dayStart) &&
        !doneAt.isAfter(dayEnd)) {
      completedById[e.id] = e;
    }
  }
  final completed = completedById.values.toList();

  final logsByHabit = <String, List<HabitLog>>{};
  for (final log in habitLogs) {
    logsByHabit.putIfAbsent(log.habitId, () => []).add(log);
  }

  final todayHabits = <Map<String, dynamic>>[];
  var pendingHabitCount = 0;
  for (final habit in habits) {
    if (!habitService.isHabitDueOnDate(habit, dayStart)) continue;

    final logs = logsByHabit[habit.id] ?? const <HabitLog>[];
    HabitLog? todayLog;
    for (final l in logs) {
      if (l.dateKey == dateKey) {
        todayLog = l;
        break;
      }
    }
    if (!(todayLog?.completed ?? false)) {
      pendingHabitCount++;
    }

    final json = habit.toJson();
    json['currentStreak'] =
        habitService.calculateCurrentStreak(habit, logs, dayStart);
    json['dateLog'] = todayLog?.toJson();
    todayHabits.add(json);
  }

  final todayCountdowns = <Map<String, dynamic>>[];
  for (final countdown in countdowns) {
    if (countdownService.isVisibleInSmartList(countdown, dayStart)) {
      todayCountdowns.add(countdownService.toEnrichedJson(countdown, dayStart));
    }
  }

  return Response.json(
    body: {
      'date': dateKey,
      'overdue': overdue.map((e) => e.toJson()).toList(),
      'events': events.map((e) => e.toJson()).toList(),
      'tasks': tasks.map((e) => e.toJson()).toList(),
      'habits': todayHabits,
      'countdowns': todayCountdowns,
      'completed': completed.map((e) => e.toJson()).toList(),
      'counts': {
        'overdue': overdue.length,
        'events': events.length,
        'tasks': tasks.length,
        'habits': todayHabits.length,
        'countdowns': todayCountdowns.length,
        'completed': completed.length,
        'activeTotal': overdue.length +
            events.length +
            tasks.length +
            pendingHabitCount +
            todayCountdowns.length,
      },
    },
  );
}
