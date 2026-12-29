import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit.freezed.dart';
part 'habit.g.dart';

/// Cadence model for a habit.
enum HabitFrequencyType {
  /// Repeats on selected weekdays ([Habit.weekDays]).
  daily,

  /// Requires [Habit.weeklyTarget] completions per week.
  weekly,

  /// Repeats every [Habit.intervalDays] days starting from [Habit.startDate].
  interval,
}

/// Target evaluation mode for a habit.
enum HabitGoalType {
  /// Simple boolean check-off for the day.
  achieveAll,

  /// Numeric target per day (e.g., 3 Cups, 30 Minutes).
  reachAmount,
}

/// Check-in interaction mode when logging progress.
enum HabitCheckingMode {
  /// Automatically records [HabitGoal.recordStep] on check.
  auto,

  /// Prompts user to enter a custom value manually.
  manual,

  /// Marks the entire goal as complete in one tap.
  complete,
}

/// Goal configuration for a [Habit].
@freezed
abstract class HabitGoal with _$HabitGoal {
  /// Creates a [HabitGoal].
  const factory HabitGoal({
    @Default(HabitGoalType.achieveAll) HabitGoalType type,
    @Default(1) double targetAmount,
    @Default('Count') String unit,
    @Default(HabitCheckingMode.auto) HabitCheckingMode checkingMode,
    @Default(1) double recordStep,
  }) = _HabitGoal;

  /// Deserializes a [HabitGoal] from JSON.
  factory HabitGoal.fromJson(Map<String, dynamic> json) =>
      _$HabitGoalFromJson(json);
}

/// Habit definition created by a user.
@freezed
abstract class Habit with _$Habit {
  /// Creates a [Habit].
  const factory Habit({
    @JsonKey(name: '_id') required String id,
    required String ownerId,
    required String name,
    required DateTime startDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default('') String description,
    @Default('check') String icon,
    @Default('#3B82F6') String color,
    @Default('Others') String section,
    @Default(HabitFrequencyType.daily) HabitFrequencyType frequencyType,
    @Default([1, 2, 3, 4, 5, 6, 7]) List<int> weekDays,
    @Default(1) int intervalDays,
    @Default(1) int weeklyTarget,
    int? goalDays,
    @Default(HabitGoal()) HabitGoal goal,
    @Default([]) List<String> reminders,
    @Default(false) bool constantReminder,
    @Default(false) bool autoPopupLog,
    @Default(true) bool showInCalendar,
    @Default(false) bool archived,
    @Default(0) int sortOrder,
  }) = _Habit;

  /// Deserializes a [Habit] from JSON.
  factory Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);
}
