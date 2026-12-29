import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/repositories/countdown_repository.dart';

class GetCountdownsParams {
  const GetCountdownsParams({this.date, this.type});

  final DateTime? date;
  final CountdownType? type;
}

class GetCountdownsUseCase
    implements UseCase<List<CountdownEntity>, GetCountdownsParams> {
  GetCountdownsUseCase(this._repository);

  final CountdownRepository _repository;

  @override
  Future<Either<Failure, List<CountdownEntity>>> call(
    GetCountdownsParams params,
  ) =>
      _repository.getCountdowns(date: params.date, type: params.type);
}

class GetCountdownDetailUseCase implements UseCase<CountdownEntity, String> {
  GetCountdownDetailUseCase(this._repository);

  final CountdownRepository _repository;

  @override
  Future<Either<Failure, CountdownEntity>> call(String id) =>
      _repository.getCountdownDetail(id);
}

class CreateCountdownUseCase
    implements UseCase<CountdownEntity, CreateCountdownParams> {
  CreateCountdownUseCase(this._repository);

  final CountdownRepository _repository;

  @override
  Future<Either<Failure, CountdownEntity>> call(
    CreateCountdownParams params,
  ) =>
      _repository.createCountdown(params);
}

class UpdateCountdownUseCase
    implements UseCase<CountdownEntity, UpdateCountdownParams> {
  UpdateCountdownUseCase(this._repository);

  final CountdownRepository _repository;

  @override
  Future<Either<Failure, CountdownEntity>> call(
    UpdateCountdownParams params,
  ) =>
      _repository.updateCountdown(params);
}

class DeleteCountdownUseCase implements UseCase<void, String> {
  DeleteCountdownUseCase(this._repository);

  final CountdownRepository _repository;

  @override
  Future<Either<Failure, void>> call(String id) =>
      _repository.deleteCountdown(id);
}
