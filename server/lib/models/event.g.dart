// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Subtask _$SubtaskFromJson(Map<String, dynamic> json) => _Subtask(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SubtaskToJson(_Subtask instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'isCompleted': instance.isCompleted,
      'sortOrder': instance.sortOrder,
    };

_EventAttachment _$EventAttachmentFromJson(Map<String, dynamic> json) =>
    _EventAttachment(
      id: json['id'] as String,
      name: json['name'] as String,
      url: json['url'] as String,
      mimeType: json['mimeType'] as String? ?? 'application/octet-stream',
      sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EventAttachmentToJson(_EventAttachment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'mimeType': instance.mimeType,
      'sizeBytes': instance.sizeBytes,
    };

_Event _$EventFromJson(Map<String, dynamic> json) => _Event(
      id: json['_id'] as String,
      ownerId: json['ownerId'] as String,
      listId: json['listId'] as String,
      title: json['title'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      type: $enumDecodeNullable(_$EventTypeEnumMap, json['type']) ??
          EventType.event,
      priority: $enumDecodeNullable(_$EventPriorityEnumMap, json['priority']) ??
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
      subtasks: (json['subtasks'] as List<dynamic>?)
              ?.map((e) => Subtask.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      attachments: (json['attachments'] as List<dynamic>?)
              ?.map((e) => EventAttachment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isNote: json['isNote'] as bool? ?? false,
      baseEventId: json['baseEventId'] as String?,
      recurrenceRule: json['recurrenceRule'] as String?,
      isException: json['isException'] as bool? ?? false,
      recurrenceExceptionDate: json['recurrenceExceptionDate'] == null
          ? null
          : DateTime.parse(json['recurrenceExceptionDate'] as String),
      reminders: (json['reminders'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$EventToJson(_Event instance) => <String, dynamic>{
      '_id': instance.id,
      'ownerId': instance.ownerId,
      'listId': instance.listId,
      'title': instance.title,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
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
      'recurrenceExceptionDate':
          instance.recurrenceExceptionDate?.toIso8601String(),
      'reminders': instance.reminders,
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };

const _$EventTypeEnumMap = {
  EventType.event: 'event',
  EventType.task: 'task',
};

const _$EventPriorityEnumMap = {
  EventPriority.none: 'none',
  EventPriority.low: 'low',
  EventPriority.medium: 'medium',
  EventPriority.high: 'high',
};
