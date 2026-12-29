import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';

class GetHabitsParams {
  const GetHabitsParams({this.date, this.includeArchived = false});

  final DateTime? date;
  final bool includeArchived;
}

class GetHabitsUseCase implements UseCase<List<HabitEntity>, GetHabitsParams> {
  GetHabitsUseCase(this._repository);

  final HabitRepository _repository;

  @override
  Future<Either<Failure, List<HabitEntity>>> call(GetHabitsParams params) {
    return _repository.getHabits(
      date: params.date,
      includeArchived: params.includeArchived,
    );
  }
}

class GetHabitDetailUseCase implements UseCase<HabitEntity, String> {
  GetHabitDetailUseCase(this._repository);

  final HabitRepository _repository;

  @override
  Future<Either<Failure, HabitEntity>> call(String id) {
    return _repository.getHabitDetail(id);
  }
}

class CreateHabitUseCase implements UseCase<HabitEntity, CreateHabitParams> {
  CreateHabitUseCase(this._repository);

  final HabitRepository _repository;

  @override
  Future<Either<Failure, HabitEntity>> call(CreateHabitParams params) {
    if (params.name.trim().isEmpty) {
      return Future.value(
        left(const ValidationFailure('Habit name is required')),
      );
    }
    return _repository.createHabit(params);
  }
}

class UpdateHabitUseCase implements UseCase<HabitEntity, UpdateHabitParams> {
  UpdateHabitUseCase(this._repository);

  final HabitRepository _repository;

  @override
  Future<Either<Failure, HabitEntity>> call(UpdateHabitParams params) {
    return _repository.updateHabit(params);
  }
}

class DeleteHabitUseCase implements UseCase<Unit, String> {
  DeleteHabitUseCase(this._repository);

  final HabitRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String id) => _repository.deleteHabit(id);
}

class LogHabitParams {
  const LogHabitParams({
    required this.habitId,
    required this.dateKey,
    this.value,
    this.incrementBy,
    this.completed,
    this.note,
  });

  final String habitId;
  final String dateKey;
  final double? value;
  final double? incrementBy;
  final bool? completed;
  final String? note;
}

class LogHabitUseCase implements UseCase<HabitLogResult, LogHabitParams> {
  LogHabitUseCase(this._repository);

  final HabitRepository _repository;

  @override
  Future<Either<Failure, HabitLogResult>> call(LogHabitParams params) {
    return _repository.logHabit(
      habitId: params.habitId,
      dateKey: params.dateKey,
      value: params.value,
      incrementBy: params.incrementBy,
      completed: params.completed,
      note: params.note,
    );
  }
}
