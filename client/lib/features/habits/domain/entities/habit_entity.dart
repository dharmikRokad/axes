import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_entity.freezed.dart';

enum HabitFrequencyType { daily, weekly, interval }

enum HabitGoalType { achieveAll, reachAmount }

enum HabitCheckingMode { auto, manual, complete }

@freezed
abstract class HabitGoalEntity with _$HabitGoalEntity {
  const factory HabitGoalEntity({
    @Default(HabitGoalType.achieveAll) HabitGoalType type,
    @Default(1) double targetAmount,
    @Default('Count') String unit,
    @Default(HabitCheckingMode.auto) HabitCheckingMode checkingMode,
    @Default(1) double recordStep,
  }) = _HabitGoalEntity;
}

@freezed
abstract class HabitLogEntity with _$HabitLogEntity {
  const factory HabitLogEntity({
    required String id,
    required String habitId,
    required String ownerId,
    required String dateKey,
    @Default(0) double value,
    @Default(false) bool completed,
    @Default('') String note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HabitLogEntity;
}

/// Pure Dart habit entity including server-enriched streak and date check-in status.
@freezed
abstract class HabitEntity with _$HabitEntity {
  const factory HabitEntity({
    required String id,
    required String ownerId,
    required String name,
    required DateTime startDate,
    @Default('') String description,
    @Default('check') String icon,
    @Default('#3B82F6') String color,
    @Default('Others') String section,
    @Default(HabitFrequencyType.daily) HabitFrequencyType frequencyType,
    @Default([1, 2, 3, 4, 5, 6, 7]) List<int> weekDays,
    @Default(1) int intervalDays,
    @Default(1) int weeklyTarget,
    int? goalDays,
    @Default(HabitGoalEntity()) HabitGoalEntity goal,
    @Default([]) List<String> reminders,
    @Default(false) bool constantReminder,
    @Default(false) bool autoPopupLog,
    @Default(true) bool showInCalendar,
    @Default(false) bool archived,
    @Default(0) int sortOrder,
    @Default(0) int currentStreak,
    @Default(true) bool isDueOnDate,
    HabitLogEntity? dateLog,
    @Default([]) List<HabitLogEntity> logs,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HabitEntity;
}
