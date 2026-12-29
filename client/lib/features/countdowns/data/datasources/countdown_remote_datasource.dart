import 'package:dio/dio.dart';

import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/countdowns/data/models/countdown_model.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/repositories/countdown_repository.dart';

abstract interface class CountdownRemoteDataSource {
  Future<List<CountdownModel>> getCountdowns({
    DateTime? date,
    CountdownType? type,
  });

  Future<CountdownModel> getCountdownDetail(String id);
  Future<CountdownModel> createCountdown(CreateCountdownParams params);
  Future<CountdownModel> updateCountdown(UpdateCountdownParams params);
  Future<void> deleteCountdown(String id);
}

class CountdownRemoteDataSourceImpl implements CountdownRemoteDataSource {
  CountdownRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<CountdownModel>> getCountdowns({
    DateTime? date,
    CountdownType? type,
  }) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        '/countdowns',
        queryParameters: {
          if (date != null) 'date': date.dateKey,
          if (type != null) 'type': type.name,
        },
      );
      return (response.data ?? const [])
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .map(CountdownModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<CountdownModel> getCountdownDetail(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/countdowns/$id');
      return CountdownModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<CountdownModel> createCountdown(CreateCountdownParams params) async {
    final targetUtc = DateTime.utc(
      params.targetDate.year,
      params.targetDate.month,
      params.targetDate.day,
    );
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/countdowns',
        data: {
          'name': params.name.trim(),
          'targetDate': targetUtc.toIso8601String(),
          'icon': params.icon,
          'color': params.color,
          'type': params.type.name,
          'timerMode': params.timerMode.name,
          if (params.repeatRule != null && params.repeatRule!.isNotEmpty)
            'repeatRule': params.repeatRule,
          'reminders': params.reminders,
          'constantReminder': params.constantReminder,
          'showAge': params.showAge,
          'showInSmartList': serializeSmartListMode(params.showInSmartList),
        },
      );
      return CountdownModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<CountdownModel> updateCountdown(UpdateCountdownParams params) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/countdowns/${params.id}',
        data: {
          if (params.name != null) 'name': params.name!.trim(),
          if (params.targetDate != null)
            'targetDate': DateTime.utc(
              params.targetDate!.year,
              params.targetDate!.month,
              params.targetDate!.day,
            ).toIso8601String(),
          if (params.icon != null) 'icon': params.icon,
          if (params.color != null) 'color': params.color,
          if (params.type != null) 'type': params.type!.name,
          if (params.timerMode != null) 'timerMode': params.timerMode!.name,
          if (params.clearRepeatRule)
            'repeatRule': null
          else if (params.repeatRule != null)
            'repeatRule': params.repeatRule,
          if (params.reminders != null) 'reminders': params.reminders,
          if (params.constantReminder != null)
            'constantReminder': params.constantReminder,
          if (params.showAge != null) 'showAge': params.showAge,
          if (params.showInSmartList != null)
            'showInSmartList': serializeSmartListMode(params.showInSmartList!),
        },
      );
      return CountdownModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> deleteCountdown(String id) async {
    try {
      await _dio.delete<void>('/countdowns/$id');
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
