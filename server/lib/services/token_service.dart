import 'dart:io';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dotenv/dotenv.dart';

/// Generates and verifies JWT access and refresh tokens.
class TokenService {
  /// Creates a [TokenService], optionally reading `JWT_SECRET` from [env].
  TokenService({DotEnv? env}) : _env = env;

  DotEnv? _env;

  /// Updates the [DotEnv] source after environment loading.
  void updateEnv(DotEnv env) {
    _env = env;
  }

  String get _secret =>
      _env?['JWT_SECRET'] ??
      Platform.environment['JWT_SECRET'] ??
      'axes_dev_secret_change_in_production';

  /// Signs a short-lived access token for [userId].
  String generateAccessToken(String userId) {
    final jwt = JWT({'uid': userId, 'type': 'access'});
    return jwt.sign(
      SecretKey(_secret),
      expiresIn: const Duration(minutes: 15),
    );
  }

  /// Signs a 7-day refresh token for [userId].
  String generateRefreshToken(String userId) {
    final jwt = JWT({'uid': userId, 'type': 'refresh'});
    return jwt.sign(
      SecretKey(_secret),
      expiresIn: const Duration(days: 7),
    );
  }

  /// Verifies [token] signature and expiration, returning `null` if invalid.
  JWT? verify(String token) {
    try {
      return JWT.verify(token, SecretKey(_secret));
    } catch (_) {
      return null;
    }
  }
}
