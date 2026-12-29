import 'dart:io';

import 'package:axes_server/models/user.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/repositories/user_repository.dart';
import 'package:axes_server/services/password_service.dart';
import 'package:axes_server/services/token_service.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `POST /auth/login`.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return methodNotAllowed();
  }

  final body = await readJsonMap(context);
  if (body == null) {
    return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
  }

  final email = (body['email'] as String?)?.trim();
  final password = body['password'] as String?;

  if (email == null || email.isEmpty || password == null || password.isEmpty) {
    return jsonError(HttpStatus.badRequest, 'Email and password required');
  }

  final userRepo = context.read<UserRepository>();
  final listRepo = context.read<ListRepository>();
  final passwordService = context.read<PasswordService>();
  final tokenService = context.read<TokenService>();

  final user = await userRepo.findByEmail(email);
  if (user == null ||
      !passwordService.checkPassword(password, user.passwordHash)) {
    return jsonError(
      HttpStatus.unauthorized,
      'Invalid credentials',
      code: 'INVALID_CREDENTIALS',
    );
  }

  await listRepo.ensureInboxList(user.id);

  final accessToken = tokenService.generateAccessToken(user.id);
  final refreshToken = tokenService.generateRefreshToken(user.id);

  return Response.json(
    body: {
      'user': user.toPublicJson(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    },
  );
}
