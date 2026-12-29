import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/habits/data/datasources/habit_remote_datasource.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';

class HabitRepositoryImpl implements HabitRepository {
  HabitRepositoryImpl(this._remote);

  final HabitRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<HabitEntity>>> getHabits({
    DateTime? date,
    bool includeArchived = false,
  }) {
    return guardRepo(() async {
      final models = await _remote.getHabits(
        date: date,
        includeArchived: includeArchived,
      );
      return models.map((m) => m.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, HabitEntity>> getHabitDetail(String id) {
    return guardRepo(() async {
      final model = await _remote.getHabitDetail(id);
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, HabitEntity>> createHabit(CreateHabitParams params) {
    return guardRepo(() async {
      final model = await _remote.createHabit(params);
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, HabitEntity>> updateHabit(UpdateHabitParams params) {
    return guardRepo(() async {
      final model = await _remote.updateHabit(params);
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, Unit>> deleteHabit(String id) {
    return guardRepo(() async {
      await _remote.deleteHabit(id);
      return unit;
    });
  }

  @override
  Future<Either<Failure, HabitLogResult>> logHabit({
    required String habitId,
    required String dateKey,
    double? value,
    double? incrementBy,
    bool? completed,
    String? note,
  }) {
    return guardRepo(() async {
      final res = await _remote.logHabit(
        habitId: habitId,
        dateKey: dateKey,
        value: value,
        incrementBy: incrementBy,
        completed: completed,
        note: note,
      );
      return HabitLogResult(
        log: res.log.toEntity(),
        currentStreak: res.currentStreak,
      );
    });
  }
}
