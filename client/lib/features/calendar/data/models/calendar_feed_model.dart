import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/events/data/models/event_model.dart';
import 'package:axes_client/features/habits/data/models/habit_model.dart';

part 'calendar_feed_model.freezed.dart';
part 'calendar_feed_model.g.dart';

DateTime _resolveWallClockDateTime(
  String dateKey,
  String? reminderTime,
  bool allDay,
  DateTime fallback,
) {
  final parts = dateKey.split('-');
  if (parts.length != 3) return fallback.toLocal();
  final y = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  final d = int.tryParse(parts[2]);
  if (y == null || m == null || d == null) return fallback.toLocal();

  if (!allDay && reminderTime != null) {
    final hm = reminderTime.split(':');
    if (hm.length == 2) {
      final hour = int.tryParse(hm[0]);
      final minute = int.tryParse(hm[1]);
      if (hour != null && minute != null) {
        return DateTime(y, m, d, hour, minute);
      }
    }
  }
  return DateTime(y, m, d);
}

@freezed
abstract class HabitOccurrenceModel with _$HabitOccurrenceModel {
  const HabitOccurrenceModel._();

  const factory HabitOccurrenceModel({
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
    @Default(HabitGoalModel()) HabitGoalModel goal,
  }) = _HabitOccurrenceModel;

  factory HabitOccurrenceModel.fromJson(Map<String, dynamic> json) =>
      _$HabitOccurrenceModelFromJson(json);

  HabitOccurrenceEntity toEntity() => HabitOccurrenceEntity(
        id: id,
        habitId: habitId,
        name: name,
        dateKey: dateKey,
        scheduledDateTime: _resolveWallClockDateTime(
          dateKey,
          reminderTime,
          allDay,
          scheduledDateTime,
        ),
        icon: icon,
        color: color,
        section: section,
        reminderTime: reminderTime,
        allDay: allDay,
        completed: completed,
        value: value,
        goal: goal.toEntity(),
      );
}

@freezed
abstract class CountdownOccurrenceModel with _$CountdownOccurrenceModel {
  const CountdownOccurrenceModel._();

  const factory CountdownOccurrenceModel({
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
  }) = _CountdownOccurrenceModel;

  factory CountdownOccurrenceModel.fromJson(Map<String, dynamic> json) =>
      _$CountdownOccurrenceModelFromJson(json);

  CountdownOccurrenceEntity toEntity() => CountdownOccurrenceEntity(
        id: id,
        countdownId: countdownId,
        name: name,
        dateKey: dateKey,
        scheduledDateTime: _resolveWallClockDateTime(
          dateKey,
          null,
          true,
          scheduledDateTime,
        ),
        icon: icon,
        color: color,
        type: type,
        timerMode: timerMode,
        allDay: allDay,
        ageYears: ageYears,
      );
}

@freezed
abstract class CalendarFeedModel with _$CalendarFeedModel {
  const CalendarFeedModel._();

  const factory CalendarFeedModel({
    required DateTime from,
    required DateTime to,
    @Default([]) List<EventModel> events,
    @Default([]) List<HabitOccurrenceModel> habitOccurrences,
    @Default([]) List<CountdownOccurrenceModel> countdownOccurrences,
  }) = _CalendarFeedModel;

  factory CalendarFeedModel.fromJson(Map<String, dynamic> json) =>
      _$CalendarFeedModelFromJson(json);

  CalendarFeedEntity toEntity() => CalendarFeedEntity(
        from: from.toLocal(),
        to: to.toLocal(),
        events: events.map((e) => e.toEntity()).toList(),
        habitOccurrences: habitOccurrences.map((e) => e.toEntity()).toList(),
        countdownOccurrences:
            countdownOccurrences.map((e) => e.toEntity()).toList(),
      );
}
