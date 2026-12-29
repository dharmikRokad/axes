import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/habit.dart';
import 'package:axes_server/repositories/habit_repository.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET`, `PATCH`, and `DELETE` for `/habits/:id`.
Future<Response> onRequest(RequestContext context, String id) async {
  final authUser = context.read<AuthenticatedUser>();
  final habitRepo = context.read<HabitRepository>();
  final habitService = context.read<HabitService>();

  if (context.request.method == HttpMethod.get) {
    final habit = await habitRepo.getHabitById(id, authUser.id);
    if (habit == null) {
      return jsonError(HttpStatus.notFound, 'Habit not found');
    }

    final logs = await habitRepo.getLogsForHabit(id, authUser.id);
    final json = habit.toJson();
    json['currentStreak'] = habitService.calculateCurrentStreak(
      habit,
      logs,
      DateTime.now().toUtc(),
    );
    json['logs'] = logs.map((l) => l.toJson()).toList();
    return Response.json(body: json);
  }

  if (context.request.method == HttpMethod.patch) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    if (body.containsKey('frequencyType') &&
        !HabitFrequencyType.values
            .any((f) => f.name == body['frequencyType'])) {
      return jsonError(HttpStatus.badRequest, 'Invalid frequencyType');
    }

    try {
      final updated = await habitRepo.updateHabit(id, authUser.id, body);
      if (updated == null) {
        return jsonError(HttpStatus.notFound, 'Habit not found');
      }
      return Response.json(body: updated.toJson());
    } on FormatException catch (e) {
      return jsonError(HttpStatus.badRequest, e.message);
    }
  }

  if (context.request.method == HttpMethod.delete) {
    final deleted = await habitRepo.deleteHabit(id, authUser.id);
    if (!deleted) {
      return jsonError(HttpStatus.notFound, 'Habit not found');
    }
    return Response(statusCode: HttpStatus.noContent);
  }

  return methodNotAllowed();
}
