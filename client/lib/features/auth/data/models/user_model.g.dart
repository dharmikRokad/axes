// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPreferencesModel _$UserPreferencesModelFromJson(
  Map<String, dynamic> json,
) => _UserPreferencesModel(
  themeMode: json['themeMode'] as String? ?? 'system',
  colorSeries: json['colorSeries'] as String? ?? 'default',
  appIcon: json['appIcon'] as String? ?? 'default',
  fontSize: json['fontSize'] as String? ?? 'default',
  showSidebarCount: json['showSidebarCount'] as bool? ?? true,
  hideNote: json['hideNote'] as bool? ?? false,
  showListColor: json['showListColor'] as bool? ?? true,
  completedTaskStyle: json['completedTaskStyle'] as String? ?? 'default',
  timeFormat: json['timeFormat'] as String? ?? 'system',
  startWeekOn: json['startWeekOn'] as String? ?? 'monday',
  additionalCalendar: json['additionalCalendar'] as String? ?? 'none',
  showWeekNumbers: json['showWeekNumbers'] as bool? ?? false,
  timeZoneEnabled: json['timeZoneEnabled'] as bool? ?? false,
  tabBarOrder:
      (json['tabBarOrder'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const ['today', 'calendar', 'habits', 'countdown', 'settings'],
  extra: json['extra'] as Map<String, dynamic>? ?? const {},
);

Map<String, dynamic> _$UserPreferencesModelToJson(
  _UserPreferencesModel instance,
) => <String, dynamic>{
  'themeMode': instance.themeMode,
  'colorSeries': instance.colorSeries,
  'appIcon': instance.appIcon,
  'fontSize': instance.fontSize,
  'showSidebarCount': instance.showSidebarCount,
  'hideNote': instance.hideNote,
  'showListColor': instance.showListColor,
  'completedTaskStyle': instance.completedTaskStyle,
  'timeFormat': instance.timeFormat,
  'startWeekOn': instance.startWeekOn,
  'additionalCalendar': instance.additionalCalendar,
  'showWeekNumbers': instance.showWeekNumbers,
  'timeZoneEnabled': instance.timeZoneEnabled,
  'tabBarOrder': instance.tabBarOrder,
  'extra': instance.extra,
};

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['_id'] as String,
  email: json['email'] as String,
  name: json['name'] as String? ?? '',
  avatarUrl: json['avatarUrl'] as String?,
  timezone: json['timezone'] as String? ?? 'UTC',
  preferences: json['preferences'] == null
      ? const UserPreferencesModel()
      : UserPreferencesModel.fromJson(
          json['preferences'] as Map<String, dynamic>,
        ),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'email': instance.email,
      'name': instance.name,
      'avatarUrl': instance.avatarUrl,
      'timezone': instance.timezone,
      'preferences': instance.preferences.toJson(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
