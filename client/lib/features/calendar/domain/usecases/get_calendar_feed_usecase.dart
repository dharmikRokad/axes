import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/domain/repositories/calendar_repository.dart';

class GetCalendarFeedUseCase
    implements UseCase<CalendarFeedEntity, GetCalendarFeedParams> {
  GetCalendarFeedUseCase(this._repository);

  final CalendarRepository _repository;

  @override
  Future<Either<Failure, CalendarFeedEntity>> call(
    GetCalendarFeedParams params,
  ) =>
      _repository.getCalendarFeed(params);
}
