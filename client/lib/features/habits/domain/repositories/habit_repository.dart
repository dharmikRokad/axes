import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';

class CreateHabitParams {
  const CreateHabitParams({
    required this.name,
    required this.startDate,
    this.description = '',
    this.icon = 'check',
    this.color = '#3B82F6',
    this.section = 'Others',
    this.frequencyType = HabitFrequencyType.daily,
    this.weekDays = const [1, 2, 3, 4, 5, 6, 7],
    this.intervalDays = 1,
    this.weeklyTarget = 1,
    this.goalDays,
    this.goal = const HabitGoalEntity(),
    this.reminders = const [],
    this.constantReminder = false,
    this.autoPopupLog = false,
    this.showInCalendar = true,
  });

  final String name;
  final DateTime startDate;
  final String description;
  final String icon;
  final String color;
  final String section;
  final HabitFrequencyType frequencyType;
  final List<int> weekDays;
  final int intervalDays;
  final int weeklyTarget;
  final int? goalDays;
  final HabitGoalEntity goal;
  final List<String> reminders;
  final bool constantReminder;
  final bool autoPopupLog;
  final bool showInCalendar;
}

class UpdateHabitParams {
  const UpdateHabitParams({
    required this.id,
    this.name,
    this.description,
    this.icon,
    this.color,
    this.section,
    this.frequencyType,
    this.weekDays,
    this.intervalDays,
    this.weeklyTarget,
    this.goalDays,
    this.clearGoalDays = false,
    this.startDate,
    this.goal,
    this.reminders,
    this.constantReminder,
    this.autoPopupLog,
    this.showInCalendar,
    this.archived,
  });

  final String id;
  final String? name;
  final String? description;
  final String? icon;
  final String? color;
  final String? section;
  final HabitFrequencyType? frequencyType;
  final List<int>? weekDays;
  final int? intervalDays;
  final int? weeklyTarget;
  final int? goalDays;
  final bool clearGoalDays;
  final DateTime? startDate;
  final HabitGoalEntity? goal;
  final List<String>? reminders;
  final bool? constantReminder;
  final bool? autoPopupLog;
  final bool? showInCalendar;
  final bool? archived;
}

class HabitLogResult {
  const HabitLogResult({required this.log, required this.currentStreak});

  final HabitLogEntity log;
  final int currentStreak;
}

abstract interface class HabitRepository {
  Future<Either<Failure, List<HabitEntity>>> getHabits({
    DateTime? date,
    bool includeArchived = false,
  });

  Future<Either<Failure, HabitEntity>> getHabitDetail(String id);

  Future<Either<Failure, HabitEntity>> createHabit(CreateHabitParams params);

  Future<Either<Failure, HabitEntity>> updateHabit(UpdateHabitParams params);

  Future<Either<Failure, Unit>> deleteHabit(String id);

  Future<Either<Failure, HabitLogResult>> logHabit({
    required String habitId,
    required String dateKey,
    double? value,
    double? incrementBy,
    bool? completed,
    String? note,
  });
}
