import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/exceptions.dart';
import 'package:axes_client/core/error/failures.dart';

/// Translates [DioException] responses into domain-agnostic [AppException]s.
AppException mapDioException(DioException error) {
  final statusCode = error.response?.statusCode;
  final data = error.response?.data;

  String? serverMessage;
  String? serverCode;
  if (data is Map) {
    final rawError = data['error'];
    if (rawError is String && rawError.isNotEmpty) {
      serverMessage = rawError;
    }
    final rawCode = data['code'];
    if (rawCode is String && rawCode.isNotEmpty) {
      serverCode = rawCode;
    }
  }

  if (statusCode == 401) {
    return UnauthorizedException(
      serverMessage ?? 'Session expired. Please sign in again.',
      serverCode,
    );
  }

  if (statusCode != null) {
    return ServerException(
      serverMessage ?? 'Request failed ($statusCode)',
      statusCode: statusCode,
      code: serverCode,
    );
  }

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return const NetworkException(
        'Cannot reach the server. Check your connection.',
      );
    case DioExceptionType.badCertificate:
    case DioExceptionType.cancel:
    case DioExceptionType.badResponse:
    case DioExceptionType.unknown:
      return NetworkException(error.message ?? 'Unexpected network error');
  }
}

/// Shared repository guard that converts [AppException] and unexpected errors
/// into typed [Failure] instances.
Future<Either<Failure, T>> guardRepo<T>(Future<T> Function() action) async {
  try {
    return right(await action());
  } on UnauthorizedException catch (e) {
    return left(AuthFailure(e.message, e.code));
  } on ServerException catch (e) {
    return left(ServerFailure(e.message, code: e.code));
  } on NetworkException catch (e) {
    return left(NetworkFailure(e.message));
  } on CacheException catch (e) {
    return left(CacheFailure(e.message));
  } on ValidationException catch (e) {
    return left(ValidationFailure(e.message));
  } on DioException catch (e) {
    final mapped = mapDioException(e);
    return switch (mapped) {
      UnauthorizedException() => left(AuthFailure(mapped.message, mapped.code)),
      ServerException() => left(
        ServerFailure(mapped.message, code: mapped.code),
      ),
      NetworkException() => left(NetworkFailure(mapped.message)),
      CacheException() => left(CacheFailure(mapped.message)),
      ValidationException() => left(ValidationFailure(mapped.message)),
    };
  } catch (e) {
    return left(ServerFailure(e.toString()));
  }
}
