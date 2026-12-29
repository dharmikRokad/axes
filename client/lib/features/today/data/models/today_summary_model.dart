import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/countdowns/data/models/countdown_model.dart';
import 'package:axes_client/features/events/data/models/event_model.dart';
import 'package:axes_client/features/habits/data/models/habit_model.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';

part 'today_summary_model.freezed.dart';
part 'today_summary_model.g.dart';

@freezed
abstract class TodayCountsModel with _$TodayCountsModel {
  const TodayCountsModel._();

  const factory TodayCountsModel({
    @Default(0) int overdue,
    @Default(0) int events,
    @Default(0) int tasks,
    @Default(0) int habits,
    @Default(0) int countdowns,
    @Default(0) int completed,
    @Default(0) int activeTotal,
  }) = _TodayCountsModel;

  factory TodayCountsModel.fromJson(Map<String, dynamic> json) =>
      _$TodayCountsModelFromJson(json);

  TodayCountsEntity toEntity() => TodayCountsEntity(
        overdue: overdue,
        events: events,
        tasks: tasks,
        habits: habits,
        countdowns: countdowns,
        completed: completed,
        activeTotal: activeTotal,
      );
}

@freezed
abstract class TodaySummaryModel with _$TodaySummaryModel {
  const TodaySummaryModel._();

  const factory TodaySummaryModel({
    required String date,
    @Default([]) List<EventModel> overdue,
    @Default([]) List<EventModel> events,
    @Default([]) List<EventModel> tasks,
    @Default([]) List<HabitModel> habits,
    @Default([]) List<CountdownModel> countdowns,
    @Default([]) List<EventModel> completed,
    @Default(TodayCountsModel()) TodayCountsModel counts,
  }) = _TodaySummaryModel;

  factory TodaySummaryModel.fromJson(Map<String, dynamic> json) =>
      _$TodaySummaryModelFromJson(json);

  TodaySummaryEntity toEntity() => TodaySummaryEntity(
        date: date,
        overdue: overdue.map((e) => e.toEntity()).toList(),
        events: events.map((e) => e.toEntity()).toList(),
        tasks: tasks.map((e) => e.toEntity()).toList(),
        habits: habits.map((e) => e.toEntity()).toList(),
        countdowns: countdowns.map((e) => e.toEntity()).toList(),
        completed: completed.map((e) => e.toEntity()).toList(),
        counts: counts.toEntity(),
      );
}
