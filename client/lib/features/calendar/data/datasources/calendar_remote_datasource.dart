import 'package:dio/dio.dart';

import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/calendar/data/models/calendar_feed_model.dart';
import 'package:axes_client/features/calendar/domain/repositories/calendar_repository.dart';

abstract interface class CalendarRemoteDataSource {
  Future<CalendarFeedModel> getCalendarFeed(GetCalendarFeedParams params);
}

class CalendarRemoteDataSourceImpl implements CalendarRemoteDataSource {
  CalendarRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<CalendarFeedModel> getCalendarFeed(
    GetCalendarFeedParams params,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/calendar/feed',
        queryParameters: {
          'from': params.from.toUtc().toIso8601String(),
          'to': params.to.toUtc().toIso8601String(),
          if (params.listIds != null && params.listIds!.isNotEmpty)
            'listIds': params.listIds!.join(','),
          'includeHabits': params.includeHabits.toString(),
          'includeCountdowns': params.includeCountdowns.toString(),
          if (params.type != null) 'type': params.type!.name,
        },
      );
      return CalendarFeedModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
