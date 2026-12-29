import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_entity.freezed.dart';

enum EventType { event, task }

enum EventPriority { none, low, medium, high }

@freezed
abstract class SubtaskEntity with _$SubtaskEntity {
  const factory SubtaskEntity({
    required String id,
    required String title,
    @Default(false) bool isCompleted,
    @Default(0) int sortOrder,
  }) = _SubtaskEntity;
}

@freezed
abstract class EventAttachmentEntity with _$EventAttachmentEntity {
  const factory EventAttachmentEntity({
    required String id,
    required String name,
    required String url,
    @Default('application/octet-stream') String mimeType,
    int? sizeBytes,
  }) = _EventAttachmentEntity;
}

/// Pure Dart entity representing either a time-blocked Event or a lightweight Task.
@freezed
abstract class EventEntity with _$EventEntity {
  const factory EventEntity({
    required String id,
    required String ownerId,
    required String listId,
    required String title,
    @Default(EventType.event) EventType type,
    @Default(EventPriority.none) EventPriority priority,
    @Default('') String description,
    @Default('') String location,
    DateTime? startDateTime,
    DateTime? endDateTime,
    @Default(false) bool hasTime,
    @Default(false) bool allDay,
    @Default('UTC') String timezone,
    @Default(false) bool isCompleted,
    DateTime? completedAt,
    @Default([]) List<String> tags,
    @Default([]) List<SubtaskEntity> subtasks,
    @Default([]) List<EventAttachmentEntity> attachments,
    @Default(false) bool isNote,
    String? baseEventId,
    String? recurrenceRule,
    @Default(false) bool isException,
    DateTime? recurrenceExceptionDate,
    @Default([]) List<Map<String, dynamic>> reminders,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventEntity;
}
