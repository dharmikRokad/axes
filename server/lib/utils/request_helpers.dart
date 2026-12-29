import 'dart:io';

import 'package:dart_frog/dart_frog.dart';

/// Reads and validates a JSON object request body, returning `null` if invalid.
Future<Map<String, dynamic>?> readJsonMap(RequestContext context) async {
  try {
    final decoded = await context.request.json();
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
    return null;
  } catch (_) {
    return null;
  }
}

/// Returns a uniform JSON error response.
Response jsonError(
  int statusCode,
  String message, {
  String? code,
}) {
  return Response.json(
    statusCode: statusCode,
    body: {
      'error': message,
      if (code != null) 'code': code,
    },
  );
}

/// Returns a `405 Method Not Allowed` response.
Response methodNotAllowed() =>
    Response(statusCode: HttpStatus.methodNotAllowed);
