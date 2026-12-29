import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';

part 'calendar_feed_entity.freezed.dart';

@freezed
abstract class HabitOccurrenceEntity with _$HabitOccurrenceEntity {
  const factory HabitOccurrenceEntity({
    required String id,
    required String habitId,
    required String name,
    required String dateKey,
    required DateTime scheduledDateTime,
    @Default('check') String icon,
    @Default('#3B82F6') String color,
    @Default('Others') String section,
    String? reminderTime,
    @Default(true) bool allDay,
    @Default(false) bool completed,
    @Default(0) double value,
    @Default(HabitGoalEntity()) HabitGoalEntity goal,
  }) = _HabitOccurrenceEntity;
}

@freezed
abstract class CountdownOccurrenceEntity with _$CountdownOccurrenceEntity {
  const factory CountdownOccurrenceEntity({
    required String id,
    required String countdownId,
    required String name,
    required String dateKey,
    required DateTime scheduledDateTime,
    @Default('hourglass') String icon,
    @Default('#3B82F6') String color,
    @Default(CountdownType.countdown) CountdownType type,
    @Default(TimerMode.countdown) TimerMode timerMode,
    @Default(true) bool allDay,
    int? ageYears,
  }) = _CountdownOccurrenceEntity;
}

/// Pure Dart aggregated calendar feed combining events, tasks, habits, and countdowns.
@freezed
abstract class CalendarFeedEntity with _$CalendarFeedEntity {
  const factory CalendarFeedEntity({
    required DateTime from,
    required DateTime to,
    @Default([]) List<EventEntity> events,
    @Default([]) List<HabitOccurrenceEntity> habitOccurrences,
    @Default([]) List<CountdownOccurrenceEntity> countdownOccurrences,
  }) = _CalendarFeedEntity;
}
