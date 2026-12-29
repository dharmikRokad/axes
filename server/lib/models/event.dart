import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';
part 'event.g.dart';

/// Distinguishes time-blocked events from lightweight checklist tasks.
enum EventType {
  /// Standard calendar event blocking a time slot or day.
  event,

  /// Lightweight task/reminder item (scheduled or Inbox).
  task,
}

/// Importance level for an event or task.
enum EventPriority {
  /// No priority assigned.
  none,

  /// Low priority.
  low,

  /// Medium priority.
  medium,

  /// High priority.
  high,
}

/// Checklist sub-item attached to a task or event.
@freezed
abstract class Subtask with _$Subtask {
  /// Creates a [Subtask].
  const factory Subtask({
    required String id,
    required String title,
    @Default(false) bool isCompleted,
    @Default(0) int sortOrder,
  }) = _Subtask;

  /// Deserializes a [Subtask] from JSON.
  factory Subtask.fromJson(Map<String, dynamic> json) =>
      _$SubtaskFromJson(json);
}

/// Attachment metadata stored on a task or event.
@freezed
abstract class EventAttachment with _$EventAttachment {
  /// Creates an [EventAttachment].
  const factory EventAttachment({
    required String id,
    required String name,
    required String url,
    @Default('application/octet-stream') String mimeType,
    int? sizeBytes,
  }) = _EventAttachment;

  /// Deserializes an [EventAttachment] from JSON.
  factory EventAttachment.fromJson(Map<String, dynamic> json) =>
      _$EventAttachmentFromJson(json);
}

/// Unified Event / Task record stored in MongoDB `events` collection.
@freezed
abstract class Event with _$Event {
  /// Creates an [Event] or task item.
  const factory Event({
    @JsonKey(name: '_id') required String id,
    required String ownerId,
    required String listId,
    required String title,
    required DateTime createdAt,
    required DateTime updatedAt,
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
    @Default([]) List<Subtask> subtasks,
    @Default([]) List<EventAttachment> attachments,
    @Default(false) bool isNote,
    String? baseEventId,
    String? recurrenceRule,
    @Default(false) bool isException,
    DateTime? recurrenceExceptionDate,
    @Default([]) List<Map<String, dynamic>> reminders,
    DateTime? deletedAt,
  }) = _Event;

  /// Deserializes an [Event] from JSON.
  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}
