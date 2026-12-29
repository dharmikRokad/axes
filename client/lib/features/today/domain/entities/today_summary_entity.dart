import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';

part 'today_summary_entity.freezed.dart';

@freezed
abstract class TodayCountsEntity with _$TodayCountsEntity {
  const factory TodayCountsEntity({
    @Default(0) int overdue,
    @Default(0) int events,
    @Default(0) int tasks,
    @Default(0) int habits,
    @Default(0) int countdowns,
    @Default(0) int completed,
    @Default(0) int activeTotal,
  }) = _TodayCountsEntity;
}

/// Pure Dart aggregate of all actionable items for the selected day.
@freezed
abstract class TodaySummaryEntity with _$TodaySummaryEntity {
  const factory TodaySummaryEntity({
    required String date,
    @Default([]) List<EventEntity> overdue,
    @Default([]) List<EventEntity> events,
    @Default([]) List<EventEntity> tasks,
    @Default([]) List<HabitEntity> habits,
    @Default([]) List<CountdownEntity> countdowns,
    @Default([]) List<EventEntity> completed,
    @Default(TodayCountsEntity()) TodayCountsEntity counts,
  }) = _TodaySummaryEntity;
}
