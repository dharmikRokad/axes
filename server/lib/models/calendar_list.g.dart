// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CalendarList _$CalendarListFromJson(Map<String, dynamic> json) =>
    _CalendarList(
      id: json['_id'] as String,
      ownerId: json['ownerId'] as String,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      color: json['color'] as String? ?? '#3B82F6',
      icon: json['icon'] as String? ?? 'list',
      viewType: $enumDecodeNullable(_$ListViewTypeEnumMap, json['viewType']) ??
          ListViewType.list,
      isInbox: json['isInbox'] as bool? ?? false,
      showInCalendar: json['showInCalendar'] as bool? ?? true,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CalendarListToJson(_CalendarList instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ownerId': instance.ownerId,
      'name': instance.name,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'color': instance.color,
      'icon': instance.icon,
      'viewType': _$ListViewTypeEnumMap[instance.viewType]!,
      'isInbox': instance.isInbox,
      'showInCalendar': instance.showInCalendar,
      'sortOrder': instance.sortOrder,
    };

const _$ListViewTypeEnumMap = {
  ListViewType.list: 'list',
  ListViewType.kanban: 'kanban',
  ListViewType.timeline: 'timeline',
};
