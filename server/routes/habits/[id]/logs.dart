import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/repositories/habit_repository.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /habits/:id/logs` and `POST /habits/:id/logs`.
Future<Response> onRequest(RequestContext context, String id) async {
  final authUser = context.read<AuthenticatedUser>();
  final habitRepo = context.read<HabitRepository>();
  final habitService = context.read<HabitService>();

  final habit = await habitRepo.getHabitById(id, authUser.id);
  if (habit == null) {
    return jsonError(HttpStatus.notFound, 'Habit not found');
  }

  if (context.request.method == HttpMethod.get) {
    final params = context.request.uri.queryParameters;
    final logs = await habitRepo.getLogsForHabit(
      id,
      authUser.id,
      fromKey: params['from'],
      toKey: params['to'],
    );
    return Response.json(body: logs.map((l) => l.toJson()).toList());
  }

  if (context.request.method == HttpMethod.post) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    final rawDateKey = body['dateKey'] as String?;
    final parsedKeyDate = tryParseDateKey(rawDateKey) ??
        tryParseDateTime(body['date']) ??
        DateTime.now().toUtc();
    if (rawDateKey != null && tryParseDateKey(rawDateKey) == null) {
      return jsonError(
        HttpStatus.badRequest,
        'dateKey must be formatted as yyyy-MM-dd',
      );
    }
    final dateKey = rawDateKey ?? formatDateKey(parsedKeyDate);

    final log = await habitRepo.upsertHabitLog(
      habit: habit,
      ownerId: authUser.id,
      dateKey: dateKey,
      value: (body['value'] as num?)?.toDouble(),
      incrementBy: (body['incrementBy'] as num?)?.toDouble(),
      completed: body['completed'] as bool?,
      note: body['note'] as String?,
    );

    final allLogs = await habitRepo.getLogsForHabit(id, authUser.id);
    final streak = habitService.calculateCurrentStreak(
      habit,
      allLogs,
      parsedKeyDate,
    );

    return Response.json(
      body: {
        'log': log.toJson(),
        'currentStreak': streak,
      },
    );
  }

  return methodNotAllowed();
}
