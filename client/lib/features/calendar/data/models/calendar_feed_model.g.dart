// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_feed_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitOccurrenceModel _$HabitOccurrenceModelFromJson(
  Map<String, dynamic> json,
) => _HabitOccurrenceModel(
  id: json['id'] as String,
  habitId: json['habitId'] as String,
  name: json['name'] as String,
  dateKey: json['dateKey'] as String,
  scheduledDateTime: DateTime.parse(json['scheduledDateTime'] as String),
  icon: json['icon'] as String? ?? 'check',
  color: json['color'] as String? ?? '#3B82F6',
  section: json['section'] as String? ?? 'Others',
  reminderTime: json['reminderTime'] as String?,
  allDay: json['allDay'] as bool? ?? true,
  completed: json['completed'] as bool? ?? false,
  value: (json['value'] as num?)?.toDouble() ?? 0,
  goal: json['goal'] == null
      ? const HabitGoalModel()
      : HabitGoalModel.fromJson(json['goal'] as Map<String, dynamic>),
);

Map<String, dynamic> _$HabitOccurrenceModelToJson(
  _HabitOccurrenceModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'habitId': instance.habitId,
  'name': instance.name,
  'dateKey': instance.dateKey,
  'scheduledDateTime': instance.scheduledDateTime.toIso8601String(),
  'icon': instance.icon,
  'color': instance.color,
  'section': instance.section,
  'reminderTime': instance.reminderTime,
  'allDay': instance.allDay,
  'completed': instance.completed,
  'value': instance.value,
  'goal': instance.goal.toJson(),
};

_CountdownOccurrenceModel _$CountdownOccurrenceModelFromJson(
  Map<String, dynamic> json,
) => _CountdownOccurrenceModel(
  id: json['id'] as String,
  countdownId: json['countdownId'] as String,
  name: json['name'] as String,
  dateKey: json['dateKey'] as String,
  scheduledDateTime: DateTime.parse(json['scheduledDateTime'] as String),
  icon: json['icon'] as String? ?? 'hourglass',
  color: json['color'] as String? ?? '#3B82F6',
  type:
      $enumDecodeNullable(_$CountdownTypeEnumMap, json['type']) ??
      CountdownType.countdown,
  timerMode:
      $enumDecodeNullable(_$TimerModeEnumMap, json['timerMode']) ??
      TimerMode.countdown,
  allDay: json['allDay'] as bool? ?? true,
  ageYears: (json['ageYears'] as num?)?.toInt(),
);

Map<String, dynamic> _$CountdownOccurrenceModelToJson(
  _CountdownOccurrenceModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'countdownId': instance.countdownId,
  'name': instance.name,
  'dateKey': instance.dateKey,
  'scheduledDateTime': instance.scheduledDateTime.toIso8601String(),
  'icon': instance.icon,
  'color': instance.color,
  'type': _$CountdownTypeEnumMap[instance.type]!,
  'timerMode': _$TimerModeEnumMap[instance.timerMode]!,
  'allDay': instance.allDay,
  'ageYears': instance.ageYears,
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

_CalendarFeedModel _$CalendarFeedModelFromJson(
  Map<String, dynamic> json,
) => _CalendarFeedModel(
  from: DateTime.parse(json['from'] as String),
  to: DateTime.parse(json['to'] as String),
  events:
      (json['events'] as List<dynamic>?)
          ?.map((e) => EventModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  habitOccurrences:
      (json['habitOccurrences'] as List<dynamic>?)
          ?.map((e) => HabitOccurrenceModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  countdownOccurrences:
      (json['countdownOccurrences'] as List<dynamic>?)
          ?.map(
            (e) => CountdownOccurrenceModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$CalendarFeedModelToJson(
  _CalendarFeedModel instance,
) => <String, dynamic>{
  'from': instance.from.toIso8601String(),
  'to': instance.to.toIso8601String(),
  'events': instance.events.map((e) => e.toJson()).toList(),
  'habitOccurrences': instance.habitOccurrences.map((e) => e.toJson()).toList(),
  'countdownOccurrences': instance.countdownOccurrences
      .map((e) => e.toJson())
      .toList(),
};
