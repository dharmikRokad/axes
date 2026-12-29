// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitGoal _$HabitGoalFromJson(Map<String, dynamic> json) => _HabitGoal(
      type: $enumDecodeNullable(_$HabitGoalTypeEnumMap, json['type']) ??
          HabitGoalType.achieveAll,
      targetAmount: (json['targetAmount'] as num?)?.toDouble() ?? 1,
      unit: json['unit'] as String? ?? 'Count',
      checkingMode: $enumDecodeNullable(
              _$HabitCheckingModeEnumMap, json['checkingMode']) ??
          HabitCheckingMode.auto,
      recordStep: (json['recordStep'] as num?)?.toDouble() ?? 1,
    );

Map<String, dynamic> _$HabitGoalToJson(_HabitGoal instance) =>
    <String, dynamic>{
      'type': _$HabitGoalTypeEnumMap[instance.type]!,
      'targetAmount': instance.targetAmount,
      'unit': instance.unit,
      'checkingMode': _$HabitCheckingModeEnumMap[instance.checkingMode]!,
      'recordStep': instance.recordStep,
    };

const _$HabitGoalTypeEnumMap = {
  HabitGoalType.achieveAll: 'achieveAll',
  HabitGoalType.reachAmount: 'reachAmount',
};

const _$HabitCheckingModeEnumMap = {
  HabitCheckingMode.auto: 'auto',
  HabitCheckingMode.manual: 'manual',
  HabitCheckingMode.complete: 'complete',
};

_Habit _$HabitFromJson(Map<String, dynamic> json) => _Habit(
      id: json['_id'] as String,
      ownerId: json['ownerId'] as String,
      name: json['name'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      description: json['description'] as String? ?? '',
      icon: json['icon'] as String? ?? 'check',
      color: json['color'] as String? ?? '#3B82F6',
      section: json['section'] as String? ?? 'Others',
      frequencyType: $enumDecodeNullable(
              _$HabitFrequencyTypeEnumMap, json['frequencyType']) ??
          HabitFrequencyType.daily,
      weekDays: (json['weekDays'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [1, 2, 3, 4, 5, 6, 7],
      intervalDays: (json['intervalDays'] as num?)?.toInt() ?? 1,
      weeklyTarget: (json['weeklyTarget'] as num?)?.toInt() ?? 1,
      goalDays: (json['goalDays'] as num?)?.toInt(),
      goal: json['goal'] == null
          ? const HabitGoal()
          : HabitGoal.fromJson(json['goal'] as Map<String, dynamic>),
      reminders: (json['reminders'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      constantReminder: json['constantReminder'] as bool? ?? false,
      autoPopupLog: json['autoPopupLog'] as bool? ?? false,
      showInCalendar: json['showInCalendar'] as bool? ?? true,
      archived: json['archived'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$HabitToJson(_Habit instance) => <String, dynamic>{
      '_id': instance.id,
      'ownerId': instance.ownerId,
      'name': instance.name,
      'startDate': instance.startDate.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'description': instance.description,
      'icon': instance.icon,
      'color': instance.color,
      'section': instance.section,
      'frequencyType': _$HabitFrequencyTypeEnumMap[instance.frequencyType]!,
      'weekDays': instance.weekDays,
      'intervalDays': instance.intervalDays,
      'weeklyTarget': instance.weeklyTarget,
      'goalDays': instance.goalDays,
      'goal': instance.goal.toJson(),
      'reminders': instance.reminders,
      'constantReminder': instance.constantReminder,
      'autoPopupLog': instance.autoPopupLog,
      'showInCalendar': instance.showInCalendar,
      'archived': instance.archived,
      'sortOrder': instance.sortOrder,
    };

const _$HabitFrequencyTypeEnumMap = {
  HabitFrequencyType.daily: 'daily',
  HabitFrequencyType.weekly: 'weekly',
  HabitFrequencyType.interval: 'interval',
};
