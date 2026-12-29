import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/countdowns/data/datasources/countdown_remote_datasource.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/repositories/countdown_repository.dart';

class CountdownRepositoryImpl implements CountdownRepository {
  CountdownRepositoryImpl(this._remote);

  final CountdownRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<CountdownEntity>>> getCountdowns({
    DateTime? date,
    CountdownType? type,
  }) =>
      guardRepo(() async {
        final models = await _remote.getCountdowns(date: date, type: type);
        return models.map((m) => m.toEntity()).toList();
      });

  @override
  Future<Either<Failure, CountdownEntity>> getCountdownDetail(String id) =>
      guardRepo(() async => (await _remote.getCountdownDetail(id)).toEntity());

  @override
  Future<Either<Failure, CountdownEntity>> createCountdown(
    CreateCountdownParams params,
  ) =>
      guardRepo(() async => (await _remote.createCountdown(params)).toEntity());

  @override
  Future<Either<Failure, CountdownEntity>> updateCountdown(
    UpdateCountdownParams params,
  ) =>
      guardRepo(() async => (await _remote.updateCountdown(params)).toEntity());

  @override
  Future<Either<Failure, void>> deleteCountdown(String id) =>
      guardRepo(() => _remote.deleteCountdown(id));
}
