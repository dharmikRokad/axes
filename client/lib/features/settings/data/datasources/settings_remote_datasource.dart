import 'package:dio/dio.dart';

import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/auth/data/models/user_model.dart';

abstract interface class SettingsRemoteDataSource {
  Future<UserModel> fetchMe();
  Future<UserModel> updateMe({String? name, String? timezone});
  Future<UserPreferencesModel> updatePreferences(Map<String, dynamic> patch);
}

class SettingsRemoteDataSourceImpl implements SettingsRemoteDataSource {
  SettingsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<UserModel> fetchMe() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/users/me');
      return UserModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<UserModel> updateMe({String? name, String? timezone}) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/users/me',
        data: {
          'name': ?name,
          'timezone': ?timezone,
        },
      );
      return UserModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<UserPreferencesModel> updatePreferences(
    Map<String, dynamic> patch,
  ) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/users/me/settings',
        data: {'preferences': patch},
      );
      final rawPrefs =
          Map<String, dynamic>.from(response.data!['preferences'] as Map);
      return UserPreferencesModel.fromJson(rawPrefs);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
