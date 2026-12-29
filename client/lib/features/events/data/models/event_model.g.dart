// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubtaskModel _$SubtaskModelFromJson(Map<String, dynamic> json) =>
    _SubtaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SubtaskModelToJson(_SubtaskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'isCompleted': instance.isCompleted,
      'sortOrder': instance.sortOrder,
    };

_EventAttachmentModel _$EventAttachmentModelFromJson(
  Map<String, dynamic> json,
) => _EventAttachmentModel(
  id: json['id'] as String,
  name: json['name'] as String,
  url: json['url'] as String,
  mimeType: json['mimeType'] as String? ?? 'application/octet-stream',
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
);

Map<String, dynamic> _$EventAttachmentModelToJson(
  _EventAttachmentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'url': instance.url,
  'mimeType': instance.mimeType,
  'sizeBytes': instance.sizeBytes,
};

_EventModel _$EventModelFromJson(Map<String, dynamic> json) => _EventModel(
  id: json['_id'] as String,
  ownerId: json['ownerId'] as String,
  listId: json['listId'] as String,
  title: json['title'] as String,
  type:
      $enumDecodeNullable(_$EventTypeEnumMap, json['type']) ?? EventType.event,
  priority:
      $enumDecodeNullable(_$EventPriorityEnumMap, json['priority']) ??
      EventPriority.none,
  description: json['description'] as String? ?? '',
  location: json['location'] as String? ?? '',
  startDateTime: json['startDateTime'] == null
      ? null
      : DateTime.parse(json['startDateTime'] as String),
  endDateTime: json['endDateTime'] == null
      ? null
      : DateTime.parse(json['endDateTime'] as String),
  hasTime: json['hasTime'] as bool? ?? false,
  allDay: json['allDay'] as bool? ?? false,
  timezone: json['timezone'] as String? ?? 'UTC',
  isCompleted: json['isCompleted'] as bool? ?? false,
  completedAt: json['completedAt'] == null
      ? null
      : DateTime.parse(json['completedAt'] as String),
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  subtasks:
      (json['subtasks'] as List<dynamic>?)
          ?.map((e) => SubtaskModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  attachments:
      (json['attachments'] as List<dynamic>?)
          ?.map((e) => EventAttachmentModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  isNote: json['isNote'] as bool? ?? false,
  baseEventId: json['baseEventId'] as String?,
  recurrenceRule: json['recurrenceRule'] as String?,
  isException: json['isException'] as bool? ?? false,
  recurrenceExceptionDate: json['recurrenceExceptionDate'] == null
      ? null
      : DateTime.parse(json['recurrenceExceptionDate'] as String),
  reminders:
      (json['reminders'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const [],
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$EventModelToJson(_EventModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ownerId': instance.ownerId,
      'listId': instance.listId,
      'title': instance.title,
      'type': _$EventTypeEnumMap[instance.type]!,
      'priority': _$EventPriorityEnumMap[instance.priority]!,
      'description': instance.description,
      'location': instance.location,
      'startDateTime': instance.startDateTime?.toIso8601String(),
      'endDateTime': instance.endDateTime?.toIso8601String(),
      'hasTime': instance.hasTime,
      'allDay': instance.allDay,
      'timezone': instance.timezone,
      'isCompleted': instance.isCompleted,
      'completedAt': instance.completedAt?.toIso8601String(),
      'tags': instance.tags,
      'subtasks': instance.subtasks.map((e) => e.toJson()).toList(),
      'attachments': instance.attachments.map((e) => e.toJson()).toList(),
      'isNote': instance.isNote,
      'baseEventId': instance.baseEventId,
      'recurrenceRule': instance.recurrenceRule,
      'isException': instance.isException,
      'recurrenceExceptionDate': instance.recurrenceExceptionDate
          ?.toIso8601String(),
      'reminders': instance.reminders,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$EventTypeEnumMap = {EventType.event: 'event', EventType.task: 'task'};

const _$EventPriorityEnumMap = {
  EventPriority.none: 'none',
  EventPriority.low: 'low',
  EventPriority.medium: 'medium',
  EventPriority.high: 'high',
};
