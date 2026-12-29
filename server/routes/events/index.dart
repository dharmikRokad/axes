import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/event.dart';
import 'package:axes_server/repositories/event_repository.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /events` and `POST /events`.
Future<Response> onRequest(RequestContext context) async {
  final authUser = context.read<AuthenticatedUser>();

  if (context.request.method == HttpMethod.get) {
    return _getEvents(context, authUser.id);
  }
  if (context.request.method == HttpMethod.post) {
    return _createEvent(context, authUser.id);
  }
  return methodNotAllowed();
}

Future<Response> _getEvents(RequestContext context, String userId) async {
  final eventRepo = context.read<EventRepository>();
  final params = context.request.uri.queryParameters;

  final type = _parseEnum(EventType.values, params['type']);
  if (params.containsKey('type') && type == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid type filter');
  }

  final priority = _parseEnum(EventPriority.values, params['priority']);
  if (params.containsKey('priority') && priority == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid priority filter');
  }

  final rawListIds = params['listIds'] ?? params['calendarIds'];
  final listIds = rawListIds
      ?.split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  final from = tryParseDateTime(params['from']);
  final to = tryParseDateTime(params['to']);
  final completed = _parseBool(params['completed']);
  final overdueOnly = _parseBool(params['overdue']);
  final unscheduledOnly = _parseBool(params['unscheduled']);
  final expandRecurrence = _parseBool(params['expand']) ?? true;

  final events = await eventRepo.getEvents(
    ownerId: userId,
    type: type,
    listIds: listIds,
    from: from,
    to: to,
    isCompleted: completed,
    overdueOnly: overdueOnly,
    unscheduledOnly: unscheduledOnly,
    tag: params['tag'],
    priority: priority,
    expandRecurrence: expandRecurrence,
  );

  return Response.json(body: events.map((e) => e.toJson()).toList());
}

Future<Response> _createEvent(RequestContext context, String userId) async {
  final eventRepo = context.read<EventRepository>();
  final listRepo = context.read<ListRepository>();

  final body = await readJsonMap(context);
  if (body == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
  }

  final title = (body['title'] as String?)?.trim();
  if (title == null || title.isEmpty) {
    return jsonError(HttpStatus.badRequest, 'title is required');
  }

  final type = _parseEnum(EventType.values, body['type'] as String?) ??
      EventType.event;
  if (body.containsKey('type') &&
      _parseEnum(EventType.values, body['type'] as String?) == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid event type');
  }

  final priority =
      _parseEnum(EventPriority.values, body['priority'] as String?) ??
          EventPriority.none;
  if (body.containsKey('priority') &&
      _parseEnum(EventPriority.values, body['priority'] as String?) == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid priority');
  }

  var listId = (body['listId'] as String?) ?? (body['calendarId'] as String?);
  if (listId == null || listId.isEmpty) {
    final inbox = await listRepo.ensureInboxList(userId);
    listId = inbox.id;
  } else {
    final list = await listRepo.getListById(listId, userId);
    if (list == null) {
      return jsonError(HttpStatus.notFound, 'Target list not found');
    }
  }

  final start = tryParseDateTime(body['startDateTime']);
  var end = tryParseDateTime(body['endDateTime']);
  if (body['startDateTime'] != null && start == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid startDateTime');
  }
  if (body['endDateTime'] != null && end == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid endDateTime');
  }
  if (type == EventType.event && start != null && end == null) {
    end = start.add(const Duration(hours: 1));
  }

  final rawTags = body['tags'];
  final tags = rawTags is List
      ? rawTags.map((e) => e.toString()).toList()
      : const <String>[];

  final rawSubtasks = body['subtasks'];
  final subtasks = rawSubtasks is List
      ? rawSubtasks
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .map(Subtask.fromJson)
          .toList()
      : const <Subtask>[];

  final rawAttachments = body['attachments'];
  final attachments = rawAttachments is List
      ? rawAttachments
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .map(EventAttachment.fromJson)
          .toList()
      : const <EventAttachment>[];

  final rawReminders = body['reminders'];
  final reminders = rawReminders is List
      ? rawReminders
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .toList()
      : const <Map<String, dynamic>>[];

  final now = DateTime.now().toUtc();
  final event = Event(
    id: '',
    ownerId: userId,
    listId: listId,
    title: title,
    type: type,
    priority: priority,
    description: (body['description'] as String?) ?? '',
    location: (body['location'] as String?) ?? '',
    startDateTime: start,
    endDateTime: end,
    hasTime: (body['hasTime'] as bool?) ?? false,
    allDay: (body['allDay'] as bool?) ?? false,
    timezone: (body['timezone'] as String?) ?? 'UTC',
    isCompleted: (body['isCompleted'] as bool?) ?? false,
    completedAt: tryParseDateTime(body['completedAt']),
    tags: tags,
    subtasks: subtasks,
    attachments: attachments,
    isNote: (body['isNote'] as bool?) ?? false,
    baseEventId: body['baseEventId'] as String?,
    recurrenceRule: body['recurrenceRule'] as String?,
    isException: (body['isException'] as bool?) ?? false,
    recurrenceExceptionDate: tryParseDateTime(body['recurrenceExceptionDate']),
    reminders: reminders,
    createdAt: now,
    updatedAt: now,
  );

  final created = await eventRepo.createEvent(event);
  return Response.json(
    statusCode: HttpStatus.created,
    body: created.toJson(),
  );
}

T? _parseEnum<T extends Enum>(List<T> values, String? raw) {
  if (raw == null || raw.isEmpty) return null;
  for (final v in values) {
    if (v.name == raw) return v;
  }
  return null;
}

bool? _parseBool(String? raw) {
  if (raw == 'true') return true;
  if (raw == 'false') return false;
  return null;
}
