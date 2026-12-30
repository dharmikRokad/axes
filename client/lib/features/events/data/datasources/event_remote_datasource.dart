import 'package:dio/dio.dart';

import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/events/data/models/event_model.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';

abstract interface class EventRemoteDataSource {
  Future<List<EventModel>> getEvents({
    EventType? type,
    List<String>? listIds,
    DateTime? from,
    DateTime? to,
    bool? completed,
    bool? overdue,
    bool? unscheduled,
    String? tag,
    EventPriority? priority,
  });

  Future<EventModel> createEvent(CreateEventParams params);
  Future<EventModel> updateEvent(UpdateEventParams params);
  Future<void> deleteEvent(String id);
  Future<List<EventModel>> postponeEvents({
    required DateTime targetDate,
    List<String>? eventIds,
    DateTime? overdueBefore,
  });
}

class EventRemoteDataSourceImpl implements EventRemoteDataSource {
  EventRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<EventModel>> getEvents({
    EventType? type,
    List<String>? listIds,
    DateTime? from,
    DateTime? to,
    bool? completed,
    bool? overdue,
    bool? unscheduled,
    String? tag,
    EventPriority? priority,
  }) async {
    try {
      final query = <String, dynamic>{
        if (type != null) 'type': type.name,
        if (listIds != null && listIds.isNotEmpty)
          'listIds': listIds.join(','),
        if (from != null) 'from': from.toUtc().toIso8601String(),
        if (to != null) 'to': to.toUtc().toIso8601String(),
        if (completed != null) 'completed': completed.toString(),
        if (overdue != null) 'overdue': overdue.toString(),
        if (unscheduled != null) 'unscheduled': unscheduled.toString(),
        if (tag != null && tag.isNotEmpty) 'tag': tag,
        if (priority != null) 'priority': priority.name,
      };
      final response =
          await _dio.get<List<dynamic>>('/events', queryParameters: query);
      return (response.data ?? const [])
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .map(EventModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<EventModel> createEvent(CreateEventParams params) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/events',
        data: {
          'title': params.title.trim(),
          if (params.listId != null) 'listId': params.listId,
          'type': params.type.name,
          'priority': params.priority.name,
          'description': params.description,
          'location': params.location,
          if (params.startDateTime != null)
            'startDateTime': params.startDateTime!.toUtc().toIso8601String(),
          if (params.endDateTime != null)
            'endDateTime': params.endDateTime!.toUtc().toIso8601String(),
          'hasTime': params.hasTime,
          'allDay': params.allDay,
          'timezone': params.timezone,
          'tags': params.tags,
          'subtasks': params.subtasks
              .map((s) => SubtaskModel.fromEntity(s).toJson())
              .toList(),
          'attachments': params.attachments
              .map((a) => EventAttachmentModel.fromEntity(a).toJson())
              .toList(),
          'isNote': params.isNote,
          if (params.isCompleted) 'isCompleted': true,
          if (params.baseEventId != null && params.baseEventId!.isNotEmpty)
            'baseEventId': params.baseEventId,
          if (params.isException) 'isException': true,
          if (params.recurrenceExceptionDate != null)
            'recurrenceExceptionDate':
                params.recurrenceExceptionDate!.toUtc().toIso8601String(),
          if (params.recurrenceRule != null && params.recurrenceRule!.isNotEmpty)
            'recurrenceRule': params.recurrenceRule,
          'reminders': params.reminders,
        },
      );
      return EventModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<EventModel> updateEvent(UpdateEventParams params) async {
    try {
      final payload = <String, dynamic>{
        if (params.listId != null) 'listId': params.listId,
        if (params.type != null) 'type': params.type!.name,
        if (params.priority != null) 'priority': params.priority!.name,
        if (params.title != null) 'title': params.title!.trim(),
        if (params.description != null) 'description': params.description,
        if (params.location != null) 'location': params.location,
        if (params.clearStartDateTime)
          'startDateTime': null
        else if (params.startDateTime != null)
          'startDateTime': params.startDateTime!.toUtc().toIso8601String(),
        if (params.clearEndDateTime)
          'endDateTime': null
        else if (params.endDateTime != null)
          'endDateTime': params.endDateTime!.toUtc().toIso8601String(),
        if (params.hasTime != null) 'hasTime': params.hasTime,
        if (params.allDay != null) 'allDay': params.allDay,
        if (params.isCompleted != null) 'isCompleted': params.isCompleted,
        if (params.tags != null) 'tags': params.tags,
        if (params.subtasks != null)
          'subtasks': params.subtasks!
              .map((s) => SubtaskModel.fromEntity(s).toJson())
              .toList(),
        if (params.attachments != null)
          'attachments': params.attachments!
              .map((a) => EventAttachmentModel.fromEntity(a).toJson())
              .toList(),
        if (params.isNote != null) 'isNote': params.isNote,
        if (params.recurrenceRule != null)
          'recurrenceRule': params.recurrenceRule,
        if (params.reminders != null) 'reminders': params.reminders,
      };
      final response = await _dio.patch<Map<String, dynamic>>(
        '/events/${params.id}',
        data: payload,
      );
      return EventModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> deleteEvent(String id) async {
    try {
      await _dio.delete<void>('/events/$id');
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<List<EventModel>> postponeEvents({
    required DateTime targetDate,
    List<String>? eventIds,
    DateTime? overdueBefore,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/events/postpone',
        data: {
          'targetDate': targetDate.toUtc().toIso8601String(),
          if (eventIds != null && eventIds.isNotEmpty) 'eventIds': eventIds,
          if (overdueBefore != null)
            'overdueBefore': overdueBefore.toUtc().toIso8601String(),
        },
      );
      final list = response.data?['events'] as List<dynamic>? ?? const [];
      return list
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .map(EventModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
