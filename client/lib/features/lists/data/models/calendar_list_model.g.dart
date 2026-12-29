// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CalendarListModel _$CalendarListModelFromJson(Map<String, dynamic> json) =>
    _CalendarListModel(
      id: json['_id'] as String,
      ownerId: json['ownerId'] as String,
      name: json['name'] as String,
      color: json['color'] as String? ?? '#3B82F6',
      icon: json['icon'] as String? ?? 'list',
      viewType:
          $enumDecodeNullable(_$ListViewTypeEnumMap, json['viewType']) ??
          ListViewType.list,
      isInbox: json['isInbox'] as bool? ?? false,
      showInCalendar: json['showInCalendar'] as bool? ?? true,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      incompleteCount: (json['incompleteCount'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CalendarListModelToJson(_CalendarListModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ownerId': instance.ownerId,
      'name': instance.name,
      'color': instance.color,
      'icon': instance.icon,
      'viewType': _$ListViewTypeEnumMap[instance.viewType]!,
      'isInbox': instance.isInbox,
      'showInCalendar': instance.showInCalendar,
      'sortOrder': instance.sortOrder,
      'incompleteCount': instance.incompleteCount,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$ListViewTypeEnumMap = {
  ListViewType.list: 'list',
  ListViewType.kanban: 'kanban',
  ListViewType.timeline: 'timeline',
};
