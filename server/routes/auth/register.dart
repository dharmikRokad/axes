import 'dart:io';

import 'package:axes_server/models/user.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/repositories/user_repository.dart';
import 'package:axes_server/services/password_service.dart';
import 'package:axes_server/services/token_service.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `POST /auth/register`.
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
  final name = (body['name'] as String?)?.trim() ?? '';
  final timezone = (body['timezone'] as String?)?.trim();

  if (email == null || email.isEmpty || password == null || password.isEmpty) {
    return jsonError(HttpStatus.badRequest, 'Email and password are required');
  }

  if (password.length < 6) {
    return jsonError(
      HttpStatus.badRequest,
      'Password must be at least 6 characters',
    );
  }

  final userRepo = context.read<UserRepository>();
  final listRepo = context.read<ListRepository>();
  final passwordService = context.read<PasswordService>();
  final tokenService = context.read<TokenService>();

  final existingUser = await userRepo.findByEmail(email);
  if (existingUser != null) {
    return jsonError(
      HttpStatus.conflict,
      'User already exists',
      code: 'USER_EXISTS',
    );
  }

  final hashedPassword = passwordService.hashPassword(password);
  final user = await userRepo.createUser(
    email: email,
    passwordHash: hashedPassword,
    name: name,
    timezone: (timezone != null && timezone.isNotEmpty) ? timezone : 'UTC',
  );

  await listRepo.ensureInboxList(user.id);

  final accessToken = tokenService.generateAccessToken(user.id);
  final refreshToken = tokenService.generateRefreshToken(user.id);

  return Response.json(
    statusCode: HttpStatus.created,
    body: {
      'user': user.toPublicJson(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    },
  );
}
