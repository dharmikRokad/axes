// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitLog _$HabitLogFromJson(Map<String, dynamic> json) => _HabitLog(
      id: json['_id'] as String,
      habitId: json['habitId'] as String,
      ownerId: json['ownerId'] as String,
      dateKey: json['dateKey'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      value: (json['value'] as num?)?.toDouble() ?? 0,
      completed: json['completed'] as bool? ?? false,
      note: json['note'] as String? ?? '',
    );

Map<String, dynamic> _$HabitLogToJson(_HabitLog instance) => <String, dynamic>{
      '_id': instance.id,
      'habitId': instance.habitId,
      'ownerId': instance.ownerId,
      'dateKey': instance.dateKey,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'value': instance.value,
      'completed': instance.completed,
      'note': instance.note,
    };
