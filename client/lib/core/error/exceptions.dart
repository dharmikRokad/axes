/// Base exception thrown by data sources before repository translation.
sealed class AppException implements Exception {
  const AppException(this.message, {this.statusCode, this.code});

  final String message;
  final int? statusCode;
  final String? code;

  @override
  String toString() => message;
}

/// Remote API returned a non-2xx response.
final class ServerException extends AppException {
  const ServerException(super.message, {super.statusCode, super.code});
}

/// Device could not reach the server or timed out.
final class NetworkException extends AppException {
  const NetworkException([super.message = 'Unable to reach the server']);
}

/// Authentication failed or session expired.
final class UnauthorizedException extends AppException {
  const UnauthorizedException([
    super.message = 'Session expired. Please sign in again.',
    String? code,
  ]) : super(statusCode: 401, code: code);
}

/// Local secure storage or cache failure.
final class CacheException extends AppException {
  const CacheException([super.message = 'Failed to access local storage']);
}

final class ValidationException extends AppException {
  const ValidationException([super.message = 'Validation failed']);
}
