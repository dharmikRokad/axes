import 'package:dio/dio.dart';

import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/lists/data/models/calendar_list_model.dart';

abstract interface class ListRemoteDataSource {
  Future<List<CalendarListModel>> getLists();

  Future<CalendarListModel> createList({
    required String name,
    required String color,
    required String icon,
    required String viewType,
    required bool showInCalendar,
  });

  Future<CalendarListModel> updateList({
    required String id,
    String? name,
    String? color,
    String? icon,
    String? viewType,
    bool? showInCalendar,
  });

  Future<void> deleteList(String id);
}

class ListRemoteDataSourceImpl implements ListRemoteDataSource {
  ListRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<CalendarListModel>> getLists() async {
    try {
      final response = await _dio.get<List<dynamic>>('/lists');
      return (response.data ?? const [])
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .map(CalendarListModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<CalendarListModel> createList({
    required String name,
    required String color,
    required String icon,
    required String viewType,
    required bool showInCalendar,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/lists',
        data: {
          'name': name,
          'color': color,
          'icon': icon,
          'viewType': viewType,
          'showInCalendar': showInCalendar,
        },
      );
      return CalendarListModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<CalendarListModel> updateList({
    required String id,
    String? name,
    String? color,
    String? icon,
    String? viewType,
    bool? showInCalendar,
  }) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/lists/$id',
        data: {
          'name': ?name,
          'color': ?color,
          'icon': ?icon,
          'viewType': ?viewType,
          'showInCalendar': ?showInCalendar,
        },
      );
      return CalendarListModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> deleteList(String id) async {
    try {
      await _dio.delete<void>('/lists/$id');
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
