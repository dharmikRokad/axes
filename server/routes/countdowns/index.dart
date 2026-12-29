import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/countdown.dart';
import 'package:axes_server/repositories/countdown_repository.dart';
import 'package:axes_server/services/countdown_service.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /countdowns` and `POST /countdowns`.
Future<Response> onRequest(RequestContext context) async {
  final authUser = context.read<AuthenticatedUser>();

  if (context.request.method == HttpMethod.get) {
    return _getCountdowns(context, authUser.id);
  }
  if (context.request.method == HttpMethod.post) {
    return _createCountdown(context, authUser.id);
  }
  return methodNotAllowed();
}

Future<Response> _getCountdowns(RequestContext context, String userId) async {
  final repo = context.read<CountdownRepository>();
  final service = context.read<CountdownService>();
  final params = context.request.uri.queryParameters;

  final asOf = tryParseDateKey(params['date']) ??
      tryParseDateTime(params['date']) ??
      DateTime.now().toUtc();

  final typeFilter = params['type'];
  if (typeFilter != null &&
      !CountdownType.values.any((t) => t.name == typeFilter)) {
    return jsonError(HttpStatus.badRequest, 'Invalid countdown type filter');
  }

  final items = await repo.getCountdowns(userId);
  final filtered = typeFilter == null
      ? items
      : items.where((c) => c.type.name == typeFilter).toList();

  return Response.json(
    body: filtered.map((c) => service.toEnrichedJson(c, asOf)).toList(),
  );
}

Future<Response> _createCountdown(RequestContext context, String userId) async {
  final repo = context.read<CountdownRepository>();
  final service = context.read<CountdownService>();

  final body = await readJsonMap(context);
  if (body == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
  }

  final name = (body['name'] as String?)?.trim();
  if (name == null || name.isEmpty) {
    return jsonError(HttpStatus.badRequest, 'name is required');
  }

  final targetDate = tryParseDateTime(body['targetDate']) ??
      tryParseDateKey(body['targetDate'] as String?);
  if (targetDate == null) {
    return jsonError(
      HttpStatus.badRequest,
      'Valid targetDate (ISO-8601 or yyyy-MM-dd) is required',
    );
  }

  final type = _parseEnum(CountdownType.values, body['type'] as String?) ??
      CountdownType.countdown;
  if (body.containsKey('type') &&
      _parseEnum(CountdownType.values, body['type'] as String?) == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid countdown type');
  }

  final timerMode =
      _parseEnum(TimerMode.values, body['timerMode'] as String?) ??
          TimerMode.countdown;
  if (body.containsKey('timerMode') &&
      _parseEnum(TimerMode.values, body['timerMode'] as String?) == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid timerMode');
  }

  final rawReminders = body['reminders'];
  final reminders = rawReminders is List
      ? rawReminders
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .toList()
      : const <Map<String, dynamic>>[];

  final now = DateTime.now().toUtc();
  final countdown = Countdown(
    id: '',
    ownerId: userId,
    name: name,
    targetDate: targetDate,
    icon: (body['icon'] as String?) ?? 'hourglass',
    color: (body['color'] as String?) ?? '#3B82F6',
    type: type,
    timerMode: timerMode,
    repeatRule: body['repeatRule'] as String?,
    reminders: reminders,
    constantReminder: (body['constantReminder'] as bool?) ?? false,
    showAge: (body['showAge'] as bool?) ?? false,
    showInSmartList: (body['showInSmartList'] as String?) ?? 'on_the_day',
    createdAt: now,
    updatedAt: now,
  );

  final created = await repo.createCountdown(countdown);
  return Response.json(
    statusCode: HttpStatus.created,
    body: service.toEnrichedJson(created, now),
  );
}

T? _parseEnum<T extends Enum>(List<T> values, String? raw) {
  if (raw == null || raw.isEmpty) return null;
  for (final v in values) {
    if (v.name == raw) return v;
  }
  return null;
}
