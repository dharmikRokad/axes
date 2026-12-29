import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';

part 'habit_model.freezed.dart';
part 'habit_model.g.dart';

@freezed
abstract class HabitGoalModel with _$HabitGoalModel {
  const HabitGoalModel._();

  const factory HabitGoalModel({
    @Default(HabitGoalType.achieveAll) HabitGoalType type,
    @Default(1) double targetAmount,
    @Default('Count') String unit,
    @Default(HabitCheckingMode.auto) HabitCheckingMode checkingMode,
    @Default(1) double recordStep,
  }) = _HabitGoalModel;

  factory HabitGoalModel.fromJson(Map<String, dynamic> json) =>
      _$HabitGoalModelFromJson(json);

  factory HabitGoalModel.fromEntity(HabitGoalEntity e) => HabitGoalModel(
        type: e.type,
        targetAmount: e.targetAmount,
        unit: e.unit,
        checkingMode: e.checkingMode,
        recordStep: e.recordStep,
      );

  HabitGoalEntity toEntity() => HabitGoalEntity(
        type: type,
        targetAmount: targetAmount,
        unit: unit,
        checkingMode: checkingMode,
        recordStep: recordStep,
      );
}

@freezed
abstract class HabitLogModel with _$HabitLogModel {
  const HabitLogModel._();

  const factory HabitLogModel({
    @JsonKey(name: '_id') required String id,
    required String habitId,
    required String ownerId,
    required String dateKey,
    @Default(0) double value,
    @Default(false) bool completed,
    @Default('') String note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HabitLogModel;

  factory HabitLogModel.fromJson(Map<String, dynamic> json) =>
      _$HabitLogModelFromJson(json);

  HabitLogEntity toEntity() => HabitLogEntity(
        id: id,
        habitId: habitId,
        ownerId: ownerId,
        dateKey: dateKey,
        value: value,
        completed: completed,
        note: note,
        createdAt: createdAt?.toLocal(),
        updatedAt: updatedAt?.toLocal(),
      );
}

@freezed
abstract class HabitModel with _$HabitModel {
  const HabitModel._();

  const factory HabitModel({
    @JsonKey(name: '_id') required String id,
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
    @Default(HabitGoalModel()) HabitGoalModel goal,
    @Default([]) List<String> reminders,
    @Default(false) bool constantReminder,
    @Default(false) bool autoPopupLog,
    @Default(true) bool showInCalendar,
    @Default(false) bool archived,
    @Default(0) int sortOrder,
    @Default(0) int currentStreak,
    @Default(true) bool isDueOnDate,
    HabitLogModel? dateLog,
    @Default([]) List<HabitLogModel> logs,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HabitModel;

  factory HabitModel.fromJson(Map<String, dynamic> json) =>
      _$HabitModelFromJson(json);

  HabitEntity toEntity() {
    return HabitEntity(
      id: id,
      ownerId: ownerId,
      name: name,
      startDate: startDate.toLocal(),
      description: description,
      icon: icon,
      color: color,
      section: section,
      frequencyType: frequencyType,
      weekDays: weekDays,
      intervalDays: intervalDays,
      weeklyTarget: weeklyTarget,
      goalDays: goalDays,
      goal: goal.toEntity(),
      reminders: reminders,
      constantReminder: constantReminder,
      autoPopupLog: autoPopupLog,
      showInCalendar: showInCalendar,
      archived: archived,
      sortOrder: sortOrder,
      currentStreak: currentStreak,
      isDueOnDate: isDueOnDate,
      dateLog: dateLog?.toEntity(),
      logs: logs.map((l) => l.toEntity()).toList(),
      createdAt: createdAt?.toLocal(),
      updatedAt: updatedAt?.toLocal(),
    );
  }
}
