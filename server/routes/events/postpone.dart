import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/repositories/event_repository.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `POST /events/postpone` to reschedule overdue or selected tasks/events.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return methodNotAllowed();
  }

  final authUser = context.read<AuthenticatedUser>();
  final eventRepo = context.read<EventRepository>();

  final body = await readJsonMap(context);
  if (body == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
  }

  final targetDate = tryParseDateTime(body['targetDate']) ??
      tryParseDateKey(body['targetDateKey'] as String?) ??
      DateTime.now().toUtc();

  final rawIds = body['eventIds'];
  final eventIds = rawIds is List
      ? rawIds.map((e) => e.toString()).toList()
      : null;

  final overdueBefore = tryParseDateTime(body['overdueBefore']);

  final updated = await eventRepo.postponeEvents(
    ownerId: authUser.id,
    targetDate: targetDate,
    eventIds: eventIds,
    overdueBefore: overdueBefore,
  );

  return Response.json(
    body: {
      'updatedCount': updated.length,
      'events': updated.map((e) => e.toJson()).toList(),
    },
  );
}
