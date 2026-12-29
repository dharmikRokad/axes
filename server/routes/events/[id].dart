import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/event.dart';
import 'package:axes_server/repositories/event_repository.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /events/:id`, `PATCH /events/:id`, and `DELETE /events/:id`.
Future<Response> onRequest(RequestContext context, String id) async {
  final authUser = context.read<AuthenticatedUser>();
  final eventRepo = context.read<EventRepository>();
  final listRepo = context.read<ListRepository>();

  if (context.request.method == HttpMethod.get) {
    final event = await eventRepo.getEventById(id, authUser.id);
    if (event == null) {
      return jsonError(HttpStatus.notFound, 'Event not found');
    }
    return Response.json(body: event.toJson());
  }

  if (context.request.method == HttpMethod.patch) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    if (body.containsKey('calendarId') && !body.containsKey('listId')) {
      body['listId'] = body['calendarId'];
    }

    if (body['listId'] is String) {
      final targetList = await listRepo.getListById(
        body['listId'] as String,
        authUser.id,
      );
      if (targetList == null) {
        return jsonError(HttpStatus.notFound, 'Target list not found');
      }
    }

    if (body.containsKey('type') &&
        !EventType.values.any((t) => t.name == body['type'])) {
      return jsonError(HttpStatus.badRequest, 'Invalid event type');
    }
    if (body.containsKey('priority') &&
        !EventPriority.values.any((p) => p.name == body['priority'])) {
      return jsonError(HttpStatus.badRequest, 'Invalid priority');
    }

    try {
      final updated = await eventRepo.updateEvent(id, authUser.id, body);
      if (updated == null) {
        return jsonError(HttpStatus.notFound, 'Event not found');
      }
      return Response.json(body: updated.toJson());
    } on FormatException catch (e) {
      return jsonError(HttpStatus.badRequest, e.message);
    }
  }

  if (context.request.method == HttpMethod.delete) {
    final deleted = await eventRepo.deleteEvent(id, authUser.id);
    if (!deleted) {
      return jsonError(HttpStatus.notFound, 'Event not found');
    }
    return Response(statusCode: HttpStatus.noContent);
  }

  return methodNotAllowed();
}
