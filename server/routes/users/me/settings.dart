import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/repositories/user_repository.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /users/me/settings` and `PATCH /users/me/settings`.
Future<Response> onRequest(RequestContext context) async {
  final authUser = context.read<AuthenticatedUser>();
  final userRepo = context.read<UserRepository>();

  if (context.request.method == HttpMethod.get) {
    final user = await userRepo.findById(authUser.id);
    if (user == null) {
      return jsonError(HttpStatus.notFound, 'User not found');
    }
    return Response.json(
      body: {
        'timezone': user.timezone,
        'preferences': user.preferences.toJson(),
      },
    );
  }

  if (context.request.method == HttpMethod.patch) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    final isSingleMap = body.containsKey('preferences');
    final rawPrefs = body['preferences'];
    final prefsPatch = <String, dynamic>{};
    if (isSingleMap && rawPrefs is Map) {
      prefsPatch.addAll(Map<String, dynamic>.from(rawPrefs));
    } else {
      for (final entry in body.entries) {
        if (entry.key != 'timezone') {
          prefsPatch[entry.key] = entry.value;
        }
      }
    }

    final updated = await userRepo.updateUser(
      authUser.id,
      timezone: body['timezone'] as String?,
      preferencesPatch: prefsPatch.isEmpty ? null : prefsPatch,
    );
    if (updated == null) {
      return jsonError(HttpStatus.notFound, 'User not found');
    }

    return Response.json(
      body: {
        'timezone': updated.timezone,
        'preferences': updated.preferences.toJson(),
      },
    );
  }

  return methodNotAllowed();
}
