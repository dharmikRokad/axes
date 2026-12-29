import 'package:dio/dio.dart';

import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/today/data/models/today_summary_model.dart';
import 'package:axes_client/features/today/domain/repositories/today_repository.dart';

abstract interface class TodayRemoteDataSource {
  Future<TodaySummaryModel> getTodaySummary(GetTodayParams params);
}

class TodayRemoteDataSourceImpl implements TodayRemoteDataSource {
  TodayRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<TodaySummaryModel> getTodaySummary(GetTodayParams params) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/today',
        queryParameters: {
          if (params.date != null) 'date': params.date!.dateKey,
          if (params.listIds != null && params.listIds!.isNotEmpty)
            'listIds': params.listIds!.join(','),
        },
      );
      return TodaySummaryModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
