import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/habit.dart';
import 'package:axes_server/models/habit_log.dart';
import 'package:axes_server/repositories/habit_repository.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /habits` and `POST /habits`.
Future<Response> onRequest(RequestContext context) async {
  final authUser = context.read<AuthenticatedUser>();

  if (context.request.method == HttpMethod.get) {
    return _getHabits(context, authUser.id);
  }
  if (context.request.method == HttpMethod.post) {
    return _createHabit(context, authUser.id);
  }
  return methodNotAllowed();
}

Future<Response> _getHabits(RequestContext context, String userId) async {
  final habitRepo = context.read<HabitRepository>();
  final habitService = context.read<HabitService>();
  final params = context.request.uri.queryParameters;

  final includeArchived = params['includeArchived'] == 'true';
  final targetDate = tryParseDateKey(params['date']) ??
      tryParseDateTime(params['date']) ??
      DateTime.now().toUtc();
  final dateKey = formatDateKey(targetDate);

  final habits = await habitRepo.getHabits(
    userId,
    includeArchived: includeArchived,
  );
  final logs = await habitRepo.getLogsForOwner(
    userId,
    habitIds: habits.map((h) => h.id).toList(),
  );

  final logsByHabit = <String, List<HabitLog>>{};
  for (final log in logs) {
    logsByHabit.putIfAbsent(log.habitId, () => []).add(log);
  }

  final body = habits.map((habit) {
    final habitLogs = logsByHabit[habit.id] ?? const <HabitLog>[];
    HabitLog? todayLog;
    for (final l in habitLogs) {
      if (l.dateKey == dateKey) {
        todayLog = l;
        break;
      }
    }

    final json = habit.toJson();
    json['currentStreak'] = habitService.calculateCurrentStreak(
      habit,
      habitLogs,
      targetDate,
    );
    json['isDueOnDate'] = habitService.isHabitDueOnDate(habit, targetDate);
    json['dateLog'] = todayLog?.toJson();
    return json;
  }).toList();

  return Response.json(body: body);
}

Future<Response> _createHabit(RequestContext context, String userId) async {
  final habitRepo = context.read<HabitRepository>();

  final body = await readJsonMap(context);
  if (body == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
  }

  final name = (body['name'] as String?)?.trim();
  if (name == null || name.isEmpty) {
    return jsonError(HttpStatus.badRequest, 'Habit name is required');
  }

  final freqStr = body['frequencyType'] as String?;
  final frequencyType = HabitFrequencyType.values.firstWhere(
    (f) => f.name == freqStr,
    orElse: () => HabitFrequencyType.daily,
  );
  if (body.containsKey('frequencyType') &&
      !HabitFrequencyType.values.any((f) => f.name == freqStr)) {
    return jsonError(HttpStatus.badRequest, 'Invalid frequencyType');
  }

  final startDate =
      tryParseDateTime(body['startDate']) ??
      tryParseDateKey(body['startDate'] as String?) ??
      DateTime.now().toUtc();

  final rawWeekDays = body['weekDays'];
  final weekDays = rawWeekDays is List
      ? rawWeekDays.whereType<num>().map((e) => e.toInt()).toList()
      : const [1, 2, 3, 4, 5, 6, 7];

  final rawReminders = body['reminders'];
  final reminders = rawReminders is List
      ? rawReminders.map((e) => e.toString()).toList()
      : const <String>[];

  final goal = body['goal'] is Map
      ? HabitGoal.fromJson(Map<String, dynamic>.from(body['goal'] as Map))
      : const HabitGoal();

  final now = DateTime.now().toUtc();
  final habit = Habit(
    id: '',
    ownerId: userId,
    name: name,
    startDate: startDate,
    description: (body['description'] as String?) ?? '',
    icon: (body['icon'] as String?) ?? 'check',
    color: (body['color'] as String?) ?? '#3B82F6',
    section: (body['section'] as String?) ?? 'Others',
    frequencyType: frequencyType,
    weekDays: weekDays,
    intervalDays: (body['intervalDays'] as num?)?.toInt() ?? 1,
    weeklyTarget: (body['weeklyTarget'] as num?)?.toInt() ?? 1,
    goalDays: (body['goalDays'] as num?)?.toInt(),
    goal: goal,
    reminders: reminders,
    constantReminder: (body['constantReminder'] as bool?) ?? false,
    autoPopupLog: (body['autoPopupLog'] as bool?) ?? false,
    showInCalendar: (body['showInCalendar'] as bool?) ?? true,
    archived: (body['archived'] as bool?) ?? false,
    sortOrder: (body['sortOrder'] as num?)?.toInt() ?? 0,
    createdAt: now,
    updatedAt: now,
  );

  final created = await habitRepo.createHabit(habit);
  final json = created.toJson();
  json['currentStreak'] = 0;
  return Response.json(statusCode: HttpStatus.created, body: json);
}
