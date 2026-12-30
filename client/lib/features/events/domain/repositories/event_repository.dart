import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';

class CreateEventParams {
  const CreateEventParams({
    required this.title,
    this.listId,
    this.type = EventType.task,
    this.priority = EventPriority.none,
    this.description = '',
    this.location = '',
    this.startDateTime,
    this.endDateTime,
    this.hasTime = false,
    this.allDay = false,
    this.timezone = 'UTC',
    this.isCompleted = false,
    this.tags = const [],
    this.subtasks = const [],
    this.attachments = const [],
    this.isNote = false,
    this.baseEventId,
    this.recurrenceRule,
    this.isException = false,
    this.recurrenceExceptionDate,
    this.reminders = const [],
  });

  final String title;
  final String? listId;
  final EventType type;
  final EventPriority priority;
  final String description;
  final String location;
  final DateTime? startDateTime;
  final DateTime? endDateTime;
  final bool hasTime;
  final bool allDay;
  final String timezone;
  final bool isCompleted;
  final List<String> tags;
  final List<SubtaskEntity> subtasks;
  final List<EventAttachmentEntity> attachments;
  final bool isNote;
  final String? baseEventId;
  final String? recurrenceRule;
  final bool isException;
  final DateTime? recurrenceExceptionDate;
  final List<Map<String, dynamic>> reminders;
}

class UpdateEventParams {
  const UpdateEventParams({
    required this.id,
    this.listId,
    this.type,
    this.priority,
    this.title,
    this.description,
    this.location,
    this.startDateTime,
    this.clearStartDateTime = false,
    this.endDateTime,
    this.clearEndDateTime = false,
    this.hasTime,
    this.allDay,
    this.isCompleted,
    this.tags,
    this.subtasks,
    this.attachments,
    this.isNote,
    this.recurrenceRule,
    this.reminders,
  });

  final String id;
  final String? listId;
  final EventType? type;
  final EventPriority? priority;
  final String? title;
  final String? description;
  final String? location;
  final DateTime? startDateTime;
  final bool clearStartDateTime;
  final DateTime? endDateTime;
  final bool clearEndDateTime;
  final bool? hasTime;
  final bool? allDay;
  final bool? isCompleted;
  final List<String>? tags;
  final List<SubtaskEntity>? subtasks;
  final List<EventAttachmentEntity>? attachments;
  final bool? isNote;
  final String? recurrenceRule;
  final List<Map<String, dynamic>>? reminders;
}

abstract interface class EventRepository {
  Future<Either<Failure, List<EventEntity>>> getEvents({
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

  Future<Either<Failure, EventEntity>> createEvent(CreateEventParams params);

  Future<Either<Failure, EventEntity>> updateEvent(UpdateEventParams params);

  Future<Either<Failure, Unit>> deleteEvent(String id);

  Future<Either<Failure, List<EventEntity>>> postponeEvents({
    required DateTime targetDate,
    List<String>? eventIds,
    DateTime? overdueBefore,
  });
}
