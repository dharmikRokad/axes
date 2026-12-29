import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/countdown.dart';
import 'package:axes_server/models/event.dart';
import 'package:axes_server/models/habit.dart';
import 'package:axes_server/models/habit_log.dart';
import 'package:axes_server/repositories/countdown_repository.dart';
import 'package:axes_server/repositories/event_repository.dart';
import 'package:axes_server/repositories/habit_repository.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/services/countdown_service.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /calendar/feed` combining Events, Tasks, Habits & Countdowns.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.get) {
    return methodNotAllowed();
  }

  final authUser = context.read<AuthenticatedUser>();
  final listRepo = context.read<ListRepository>();
  final eventRepo = context.read<EventRepository>();
  final habitRepo = context.read<HabitRepository>();
  final habitService = context.read<HabitService>();
  final countdownRepo = context.read<CountdownRepository>();
  final countdownService = context.read<CountdownService>();

  final params = context.request.uri.queryParameters;
  final from =
      tryParseDateTime(params['from']) ?? tryParseDateKey(params['from']);
  final to = tryParseDateTime(params['to']) ?? tryParseDateKey(params['to']);

  if (from == null || to == null) {
    return jsonError(
      HttpStatus.badRequest,
      'from and to query parameters (ISO-8601 or yyyy-MM-dd) are required',
    );
  }
  if (to.isBefore(from)) {
    return jsonError(HttpStatus.badRequest, 'to must not be before from');
  }

  EventType? typeFilter;
  if (params['type'] != null) {
    for (final v in EventType.values) {
      if (v.name == params['type']) {
        typeFilter = v;
        break;
      }
    }
    if (typeFilter == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid type filter');
    }
  }

  var listIds = params['listIds']
      ?.split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  if (listIds == null || listIds.isEmpty) {
    final lists = await listRepo.getLists(authUser.id);
    final visibleIds =
        lists.where((l) => l.showInCalendar).map((l) => l.id).toList();
    if (visibleIds.isNotEmpty) {
      listIds = visibleIds;
    }
  }

  final includeHabits = params['includeHabits'] != 'false';
  final includeCountdowns = params['includeCountdowns'] != 'false';

  final eventsFuture = eventRepo.getEvents(
    ownerId: authUser.id,
    type: typeFilter,
    listIds: listIds,
    from: from,
    to: to,
  );
  final habitsFuture = includeHabits
      ? habitRepo.getHabits(authUser.id)
      : Future.value(<Habit>[]);
  final logsFuture = includeHabits
      ? habitRepo.getLogsForOwner(
          authUser.id,
          fromKey: formatDateKey(from),
          toKey: formatDateKey(to),
        )
      : Future.value(<HabitLog>[]);
  final countdownsFuture = includeCountdowns
      ? countdownRepo.getCountdowns(authUser.id)
      : Future.value(<Countdown>[]);

  final events = await eventsFuture;
  final habits = await habitsFuture;
  final logs = await logsFuture;
  final countdowns = await countdownsFuture;

  final logsByHabitAndDate = <String, Map<String, HabitLog>>{};
  for (final log in logs) {
    logsByHabitAndDate
        .putIfAbsent(log.habitId, () => {})[log.dateKey] = log;
  }

  final habitOccurrences = <Map<String, dynamic>>[];
  for (final habit in habits) {
    habitOccurrences.addAll(
      habitService.expandHabitCalendarOccurrences(
        habit: habit,
        rangeStart: from,
        rangeEnd: to,
        logsByDateKey: logsByHabitAndDate[habit.id] ?? const {},
      ),
    );
  }

  final countdownOccurrences = <Map<String, dynamic>>[];
  for (final countdown in countdowns) {
    countdownOccurrences.addAll(
      countdownService.expandForCalendarRange(
        countdown: countdown,
        rangeStart: from,
        rangeEnd: to,
      ),
    );
  }

  return Response.json(
    body: {
      'from': from.toUtc().toIso8601String(),
      'to': to.toUtc().toIso8601String(),
      'events': events.map((e) => e.toJson()).toList(),
      'habitOccurrences': habitOccurrences,
      'countdownOccurrences': countdownOccurrences,
    },
  );
}
