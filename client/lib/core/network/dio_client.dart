import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'package:axes_client/core/network/api_config.dart';
import 'package:axes_client/core/storage/secure_storage_service.dart';

/// Builds the configured [Dio] instance with Bearer auth and 401 refresh lock.
class DioClient {
  DioClient({
    required LocalStorageService storage,
    VoidCallback? onSessionExpired,
  })  : _storage = storage,
        _onSessionExpired = onSessionExpired {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _refreshDio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onError: _onError,
      ),
    );

    if (kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
        ),
      );
    }
  }

  final LocalStorageService _storage;
  VoidCallback? _onSessionExpired;
  late final Dio _dio;
  late final Dio _refreshDio;
  Completer<String?>? _refreshCompleter;

  Dio get dio => _dio;

  /// Updates the callback invoked when refresh-token renewal fails.
  set onSessionExpired(VoidCallback? callback) {
    _onSessionExpired = callback;
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!options.path.startsWith('/auth/')) {
      final token = await _storage.read(StorageKeys.accessToken);
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  Future<void> _onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final options = err.requestOptions;
    final alreadyRetried = options.extra['_retried'] == true;

    if (statusCode != 401 ||
        alreadyRetried ||
        options.path.startsWith('/auth/')) {
      handler.next(err);
      return;
    }

    final newToken = await _refreshAccessToken();
    if (newToken == null) {
      await _storage.clearSession();
      _onSessionExpired?.call();
      handler.next(err);
      return;
    }

    options.extra['_retried'] = true;
    options.headers['Authorization'] = 'Bearer $newToken';

    try {
      final retryResponse = await _dio.fetch<dynamic>(options);
      handler.resolve(retryResponse);
    } on DioException catch (retryErr) {
      handler.next(retryErr);
    }
  }

  Future<String?> _refreshAccessToken() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    final completer = Completer<String?>();
    _refreshCompleter = completer;

    try {
      final refreshToken = await _storage.read(StorageKeys.refreshToken);
      if (refreshToken == null || refreshToken.isEmpty) {
        completer.complete(null);
        return null;
      }

      final response = await _refreshDio.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
      );

      final data = response.data;
      final newAccess = data?['accessToken'] as String?;
      final newRefresh = data?['refreshToken'] as String?;

      if (newAccess == null || newAccess.isEmpty) {
        completer.complete(null);
        return null;
      }

      await _storage.write(StorageKeys.accessToken, newAccess);
      if (newRefresh != null && newRefresh.isNotEmpty) {
        await _storage.write(StorageKeys.refreshToken, newRefresh);
      }

      completer.complete(newAccess);
      return newAccess;
    } catch (_) {
      completer.complete(null);
      return null;
    } finally {
      _refreshCompleter = null;
    }
  }
}
