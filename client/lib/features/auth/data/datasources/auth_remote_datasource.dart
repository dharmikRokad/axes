import 'package:dio/dio.dart';

import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/auth/data/models/user_model.dart';

/// Auth API response carrying user model and JWT pair.
class AuthSessionDto {
  const AuthSessionDto({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  final UserModel user;
  final String accessToken;
  final String refreshToken;
}

/// Remote API contract for authentication.
abstract interface class AuthRemoteDataSource {
  Future<AuthSessionDto> login({
    required String email,
    required String password,
  });

  Future<AuthSessionDto> register({
    required String email,
    required String password,
    required String name,
    required String timezone,
  });

  Future<UserModel> fetchProfile();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<AuthSessionDto> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return _parseSession(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<AuthSessionDto> register({
    required String email,
    required String password,
    required String name,
    required String timezone,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/register',
        data: {
          'email': email,
          'password': password,
          if (name.isNotEmpty) 'name': name,
          'timezone': timezone,
        },
      );
      return _parseSession(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<UserModel> fetchProfile() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/users/me');
      return UserModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  AuthSessionDto _parseSession(Map<String, dynamic> data) {
    final userMap = Map<String, dynamic>.from(data['user'] as Map);
    return AuthSessionDto(
      user: UserModel.fromJson(userMap),
      accessToken: data['accessToken'] as String,
      refreshToken: data['refreshToken'] as String,
    );
  }
}
