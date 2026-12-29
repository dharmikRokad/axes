import 'dart:io';

import 'package:axes_server/repositories/user_repository.dart';
import 'package:axes_server/services/token_service.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `POST /auth/refresh`.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return methodNotAllowed();
  }

  final body = await readJsonMap(context);
  if (body == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
  }

  final refreshToken = body['refreshToken'] as String?;
  if (refreshToken == null || refreshToken.isEmpty) {
    return jsonError(HttpStatus.badRequest, 'Refresh token required');
  }

  final tokenService = context.read<TokenService>();
  final verified = tokenService.verify(refreshToken);

  final payload = verified?.payload;
  if (payload is! Map<String, dynamic> || payload['type'] != 'refresh') {
    return jsonError(
      HttpStatus.unauthorized,
      'Invalid refresh token',
      code: 'TOKEN_INVALID',
    );
  }

  final userId = payload['uid'];
  if (userId is! String || userId.isEmpty) {
    return jsonError(
      HttpStatus.unauthorized,
      'Invalid refresh token',
      code: 'TOKEN_INVALID',
    );
  }

  final userRepo = context.read<UserRepository>();
  final user = await userRepo.findById(userId);
  if (user == null) {
    return jsonError(
      HttpStatus.unauthorized,
      'User account not found',
      code: 'UNAUTHORIZED',
    );
  }

  final newAccessToken = tokenService.generateAccessToken(userId);
  final newRefreshToken = tokenService.generateRefreshToken(userId);

  return Response.json(
    body: {
      'accessToken': newAccessToken,
      'refreshToken': newRefreshToken,
    },
  );
}
