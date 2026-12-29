import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/today/data/datasources/today_remote_datasource.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';
import 'package:axes_client/features/today/domain/repositories/today_repository.dart';

class TodayRepositoryImpl implements TodayRepository {
  TodayRepositoryImpl(this._remote);

  final TodayRemoteDataSource _remote;

  @override
  Future<Either<Failure, TodaySummaryEntity>> getTodaySummary(
    GetTodayParams params,
  ) =>
      guardRepo(() async => (await _remote.getTodaySummary(params)).toEntity());
}
