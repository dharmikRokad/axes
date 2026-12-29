/// Domain-layer failure returned across repository and use-case boundaries.
sealed class Failure {
  const Failure(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => message;
}

/// Failure originating from a backend API error response.
final class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// Failure caused by network connectivity or timeouts.
final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network connection unavailable']);
}

/// Failure caused by invalid credentials or expired session.
final class AuthFailure extends Failure {
  const AuthFailure([
    super.message = 'Authentication required',
    String? code,
  ]) : super(code: code);
}

/// Failure caused by local cache/storage errors.
final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Local storage error']);
}

/// Failure caused by invalid client-side input.
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
