// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'countdown_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CountdownModel _$CountdownModelFromJson(Map<String, dynamic> json) =>
    _CountdownModel(
      id: json['_id'] as String,
      ownerId: json['ownerId'] as String,
      name: json['name'] as String,
      targetDate: DateTime.parse(json['targetDate'] as String),
      icon: json['icon'] as String? ?? 'hourglass',
      color: json['color'] as String? ?? '#3B82F6',
      type:
          $enumDecodeNullable(_$CountdownTypeEnumMap, json['type']) ??
          CountdownType.countdown,
      timerMode:
          $enumDecodeNullable(_$TimerModeEnumMap, json['timerMode']) ??
          TimerMode.countdown,
      repeatRule: json['repeatRule'] as String?,
      reminders:
          (json['reminders'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      constantReminder: json['constantReminder'] as bool? ?? false,
      showAge: json['showAge'] as bool? ?? false,
      showInSmartList: json['showInSmartList'] as String? ?? 'on_the_day',
      effectiveDate: json['effectiveDate'] == null
          ? null
          : DateTime.parse(json['effectiveDate'] as String),
      effectiveDateKey: json['effectiveDateKey'] as String?,
      daysDelta: (json['daysDelta'] as num?)?.toInt() ?? 0,
      label: json['label'] as String? ?? 'Days Left',
      ageYears: (json['ageYears'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CountdownModelToJson(_CountdownModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ownerId': instance.ownerId,
      'name': instance.name,
      'targetDate': instance.targetDate.toIso8601String(),
      'icon': instance.icon,
      'color': instance.color,
      'type': _$CountdownTypeEnumMap[instance.type]!,
      'timerMode': _$TimerModeEnumMap[instance.timerMode]!,
      'repeatRule': instance.repeatRule,
      'reminders': instance.reminders,
      'constantReminder': instance.constantReminder,
      'showAge': instance.showAge,
      'showInSmartList': instance.showInSmartList,
      'effectiveDate': instance.effectiveDate?.toIso8601String(),
      'effectiveDateKey': instance.effectiveDateKey,
      'daysDelta': instance.daysDelta,
      'label': instance.label,
      'ageYears': instance.ageYears,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$CountdownTypeEnumMap = {
  CountdownType.countdown: 'countdown',
  CountdownType.anniversary: 'anniversary',
  CountdownType.birthday: 'birthday',
  CountdownType.holiday: 'holiday',
};

const _$TimerModeEnumMap = {
  TimerMode.countdown: 'countdown',
  TimerMode.countUp: 'countUp',
};
