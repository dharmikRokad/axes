// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    _UserPreferences(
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
      tabBarOrder: (json['tabBarOrder'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const ['today', 'calendar', 'habits', 'countdown', 'settings'],
      extra: json['extra'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$UserPreferencesToJson(_UserPreferences instance) =>
    <String, dynamic>{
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
