// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'countdown.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Countdown _$CountdownFromJson(Map<String, dynamic> json) => _Countdown(
      id: json['_id'] as String,
      ownerId: json['ownerId'] as String,
      name: json['name'] as String,
      targetDate: DateTime.parse(json['targetDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      icon: json['icon'] as String? ?? 'hourglass',
      color: json['color'] as String? ?? '#3B82F6',
      type: $enumDecodeNullable(_$CountdownTypeEnumMap, json['type']) ??
          CountdownType.countdown,
      timerMode: $enumDecodeNullable(_$TimerModeEnumMap, json['timerMode']) ??
          TimerMode.countdown,
      repeatRule: json['repeatRule'] as String?,
      reminders: (json['reminders'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      constantReminder: json['constantReminder'] as bool? ?? false,
      showAge: json['showAge'] as bool? ?? false,
      showInSmartList: json['showInSmartList'] as String? ?? 'on_the_day',
    );

Map<String, dynamic> _$CountdownToJson(_Countdown instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ownerId': instance.ownerId,
      'name': instance.name,
      'targetDate': instance.targetDate.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'icon': instance.icon,
      'color': instance.color,
      'type': _$CountdownTypeEnumMap[instance.type]!,
      'timerMode': _$TimerModeEnumMap[instance.timerMode]!,
      'repeatRule': instance.repeatRule,
      'reminders': instance.reminders,
      'constantReminder': instance.constantReminder,
      'showAge': instance.showAge,
      'showInSmartList': instance.showInSmartList,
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
