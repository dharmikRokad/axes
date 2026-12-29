// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TodayCountsModel _$TodayCountsModelFromJson(Map<String, dynamic> json) =>
    _TodayCountsModel(
      overdue: (json['overdue'] as num?)?.toInt() ?? 0,
      events: (json['events'] as num?)?.toInt() ?? 0,
      tasks: (json['tasks'] as num?)?.toInt() ?? 0,
      habits: (json['habits'] as num?)?.toInt() ?? 0,
      countdowns: (json['countdowns'] as num?)?.toInt() ?? 0,
      completed: (json['completed'] as num?)?.toInt() ?? 0,
      activeTotal: (json['activeTotal'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TodayCountsModelToJson(_TodayCountsModel instance) =>
    <String, dynamic>{
      'overdue': instance.overdue,
      'events': instance.events,
      'tasks': instance.tasks,
      'habits': instance.habits,
      'countdowns': instance.countdowns,
      'completed': instance.completed,
      'activeTotal': instance.activeTotal,
    };

_TodaySummaryModel _$TodaySummaryModelFromJson(Map<String, dynamic> json) =>
    _TodaySummaryModel(
      date: json['date'] as String,
      overdue:
          (json['overdue'] as List<dynamic>?)
              ?.map((e) => EventModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      events:
          (json['events'] as List<dynamic>?)
              ?.map((e) => EventModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      tasks:
          (json['tasks'] as List<dynamic>?)
              ?.map((e) => EventModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      habits:
          (json['habits'] as List<dynamic>?)
              ?.map((e) => HabitModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      countdowns:
          (json['countdowns'] as List<dynamic>?)
              ?.map((e) => CountdownModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      completed:
          (json['completed'] as List<dynamic>?)
              ?.map((e) => EventModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      counts: json['counts'] == null
          ? const TodayCountsModel()
          : TodayCountsModel.fromJson(json['counts'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TodaySummaryModelToJson(_TodaySummaryModel instance) =>
    <String, dynamic>{
      'date': instance.date,
      'overdue': instance.overdue.map((e) => e.toJson()).toList(),
      'events': instance.events.map((e) => e.toJson()).toList(),
      'tasks': instance.tasks.map((e) => e.toJson()).toList(),
      'habits': instance.habits.map((e) => e.toJson()).toList(),
      'countdowns': instance.countdowns.map((e) => e.toJson()).toList(),
      'completed': instance.completed.map((e) => e.toJson()).toList(),
      'counts': instance.counts.toJson(),
    };
