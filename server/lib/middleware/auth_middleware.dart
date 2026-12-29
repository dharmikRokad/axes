import 'dart:io';

import 'package:axes_server/services/token_service.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Authenticated user identity injected into protected route contexts.
class AuthenticatedUser {
  /// Creates an [AuthenticatedUser] with [id].
  const AuthenticatedUser(this.id);

  /// MongoDB ObjectId hex string of the authenticated user.
  final String id;
}

/// Middleware requiring a valid Bearer access JWT and [AuthenticatedUser].
Handler requireAuth(Handler handler) {
  return (context) async {
    final authHeader = context.request.headers['authorization'] ??
        context.request.headers['Authorization'];
    if (authHeader == null || !authHeader.startsWith('Bearer ')) {
      return jsonError(
        HttpStatus.unauthorized,
        'Missing or invalid authorization header',
        code: 'UNAUTHORIZED',
      );
    }

    final token = authHeader.substring(7).trim();
    if (token.isEmpty) {
      return jsonError(
        HttpStatus.unauthorized,
        'Missing access token',
        code: 'UNAUTHORIZED',
      );
    }

    final tokenService = context.read<TokenService>();
    final verified = tokenService.verify(token);
    if (verified == null) {
      return jsonError(
        HttpStatus.unauthorized,
        'Invalid or expired access token',
        code: 'TOKEN_INVALID',
      );
    }

    final payload = verified.payload;
    if (payload is! Map<String, dynamic>) {
      return jsonError(
        HttpStatus.unauthorized,
        'Invalid token payload',
        code: 'TOKEN_INVALID',
      );
    }

    final tokenType = payload['type'];
    if (tokenType == 'refresh') {
      return jsonError(
        HttpStatus.unauthorized,
        'Refresh token cannot be used for API access',
        code: 'INVALID_TOKEN_TYPE',
      );
    }

    final userId = payload['uid'];
    if (userId is! String || userId.isEmpty) {
      return jsonError(
        HttpStatus.unauthorized,
        'Token missing subject identifier',
        code: 'TOKEN_INVALID',
      );
    }

    return handler(
      context.provide<AuthenticatedUser>(() => AuthenticatedUser(userId)),
    );
  };
}
