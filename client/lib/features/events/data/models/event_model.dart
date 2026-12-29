import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/events/domain/entities/event_entity.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

@freezed
abstract class SubtaskModel with _$SubtaskModel {
  const SubtaskModel._();

  const factory SubtaskModel({
    required String id,
    required String title,
    @Default(false) bool isCompleted,
    @Default(0) int sortOrder,
  }) = _SubtaskModel;

  factory SubtaskModel.fromJson(Map<String, dynamic> json) =>
      _$SubtaskModelFromJson(json);

  factory SubtaskModel.fromEntity(SubtaskEntity e) => SubtaskModel(
        id: e.id,
        title: e.title,
        isCompleted: e.isCompleted,
        sortOrder: e.sortOrder,
      );

  SubtaskEntity toEntity() => SubtaskEntity(
        id: id,
        title: title,
        isCompleted: isCompleted,
        sortOrder: sortOrder,
      );
}

@freezed
abstract class EventAttachmentModel with _$EventAttachmentModel {
  const EventAttachmentModel._();

  const factory EventAttachmentModel({
    required String id,
    required String name,
    required String url,
    @Default('application/octet-stream') String mimeType,
    int? sizeBytes,
  }) = _EventAttachmentModel;

  factory EventAttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$EventAttachmentModelFromJson(json);

  factory EventAttachmentModel.fromEntity(EventAttachmentEntity e) =>
      EventAttachmentModel(
        id: e.id,
        name: e.name,
        url: e.url,
        mimeType: e.mimeType,
        sizeBytes: e.sizeBytes,
      );

  EventAttachmentEntity toEntity() => EventAttachmentEntity(
        id: id,
        name: name,
        url: url,
        mimeType: mimeType,
        sizeBytes: sizeBytes,
      );
}

@freezed
abstract class EventModel with _$EventModel {
  const EventModel._();

  const factory EventModel({
    @JsonKey(name: '_id') required String id,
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
    @Default([]) List<SubtaskModel> subtasks,
    @Default([]) List<EventAttachmentModel> attachments,
    @Default(false) bool isNote,
    String? baseEventId,
    String? recurrenceRule,
    @Default(false) bool isException,
    DateTime? recurrenceExceptionDate,
    @Default([]) List<Map<String, dynamic>> reminders,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);

  EventEntity toEntity() {
    return EventEntity(
      id: id,
      ownerId: ownerId,
      listId: listId,
      title: title,
      type: type,
      priority: priority,
      description: description,
      location: location,
      startDateTime: startDateTime?.toLocal(),
      endDateTime: endDateTime?.toLocal(),
      hasTime: hasTime,
      allDay: allDay,
      timezone: timezone,
      isCompleted: isCompleted,
      completedAt: completedAt?.toLocal(),
      tags: tags,
      subtasks: subtasks.map((s) => s.toEntity()).toList(),
      attachments: attachments.map((a) => a.toEntity()).toList(),
      isNote: isNote,
      baseEventId: baseEventId,
      recurrenceRule: recurrenceRule,
      isException: isException,
      recurrenceExceptionDate: recurrenceExceptionDate?.toLocal(),
      reminders: reminders,
      createdAt: createdAt?.toLocal(),
      updatedAt: updatedAt?.toLocal(),
    );
  }
}
