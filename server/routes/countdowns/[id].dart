import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/countdown.dart';
import 'package:axes_server/repositories/countdown_repository.dart';
import 'package:axes_server/services/countdown_service.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /countdowns/:id`, `PATCH /countdowns/:id`, and `DELETE /countdowns/:id`.
Future<Response> onRequest(RequestContext context, String id) async {
  final authUser = context.read<AuthenticatedUser>();
  final repo = context.read<CountdownRepository>();
  final service = context.read<CountdownService>();

  if (context.request.method == HttpMethod.get) {
    final item = await repo.getCountdownById(id, authUser.id);
    if (item == null) {
      return jsonError(HttpStatus.notFound, 'Countdown not found');
    }
    return Response.json(
      body: service.toEnrichedJson(item, DateTime.now().toUtc()),
    );
  }

  if (context.request.method == HttpMethod.patch) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    if (body.containsKey('type') &&
        !CountdownType.values.any((t) => t.name == body['type'])) {
      return jsonError(HttpStatus.badRequest, 'Invalid countdown type');
    }
    if (body.containsKey('timerMode') &&
        !TimerMode.values.any((m) => m.name == body['timerMode'])) {
      return jsonError(HttpStatus.badRequest, 'Invalid timerMode');
    }

    try {
      final updated = await repo.updateCountdown(id, authUser.id, body);
      if (updated == null) {
        return jsonError(HttpStatus.notFound, 'Countdown not found');
      }
      return Response.json(
        body: service.toEnrichedJson(updated, DateTime.now().toUtc()),
      );
    } on FormatException catch (e) {
      return jsonError(HttpStatus.badRequest, e.message);
    }
  }

  if (context.request.method == HttpMethod.delete) {
    final deleted = await repo.deleteCountdown(id, authUser.id);
    if (!deleted) {
      return jsonError(HttpStatus.notFound, 'Countdown not found');
    }
    return Response(statusCode: HttpStatus.noContent);
  }

  return methodNotAllowed();
}
