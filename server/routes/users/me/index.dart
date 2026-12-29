import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/user.dart';
import 'package:axes_server/repositories/user_repository.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /users/me` and `PATCH /users/me`.
Future<Response> onRequest(RequestContext context) async {
  final authUser = context.read<AuthenticatedUser>();
  final userRepo = context.read<UserRepository>();

  if (context.request.method == HttpMethod.get) {
    final user = await userRepo.findById(authUser.id);
    if (user == null) {
      return jsonError(HttpStatus.notFound, 'User not found');
    }
    return Response.json(body: user.toPublicJson());
  }

  if (context.request.method == HttpMethod.patch) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    final prefs = body['preferences'];
    if (prefs != null && prefs is! Map) {
      return jsonError(HttpStatus.badRequest, 'preferences must be an object');
    }

    final updated = await userRepo.updateUser(
      authUser.id,
      name: body['name'] as String?,
      avatarUrl: body['avatarUrl'] as String?,
      clearAvatar: body.containsKey('avatarUrl') && body['avatarUrl'] == null,
      timezone: body['timezone'] as String?,
      preferencesPatch:
          prefs is Map ? Map<String, dynamic>.from(prefs) : null,
    );
    if (updated == null) {
      return jsonError(HttpStatus.notFound, 'User not found');
    }
    return Response.json(body: updated.toPublicJson());
  }

  return methodNotAllowed();
}
