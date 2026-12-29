import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';

class GetTodayParams {
  const GetTodayParams({this.date, this.listIds});

  final DateTime? date;
  final List<String>? listIds;
}

abstract interface class TodayRepository {
  Future<Either<Failure, TodaySummaryEntity>> getTodaySummary(
    GetTodayParams params,
  );
}
