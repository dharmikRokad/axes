import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';
import 'package:axes_client/features/today/domain/repositories/today_repository.dart';

class GetTodaySummaryUseCase
    implements UseCase<TodaySummaryEntity, GetTodayParams> {
  GetTodaySummaryUseCase(this._repository);

  final TodayRepository _repository;

  @override
  Future<Either<Failure, TodaySummaryEntity>> call(GetTodayParams params) =>
      _repository.getTodaySummary(params);
}
