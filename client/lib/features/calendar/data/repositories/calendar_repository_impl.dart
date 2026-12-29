import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/calendar/data/datasources/calendar_remote_datasource.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/domain/repositories/calendar_repository.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  CalendarRepositoryImpl(this._remote);

  final CalendarRemoteDataSource _remote;

  @override
  Future<Either<Failure, CalendarFeedEntity>> getCalendarFeed(
    GetCalendarFeedParams params,
  ) =>
      guardRepo(() async => (await _remote.getCalendarFeed(params)).toEntity());
}
