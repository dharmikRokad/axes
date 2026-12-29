import 'dart:convert';

import 'package:axes_client/core/network/api_config.dart';
import 'package:axes_client/core/storage/secure_storage_service.dart';
import 'package:axes_client/features/auth/data/models/user_model.dart';

/// Local secure storage contract for persisting auth tokens and user cache.
abstract interface class AuthLocalDataSource {
  Future<void> saveSession({
    required String accessToken,
    required String refreshToken,
    required UserModel user,
  });

  Future<UserModel?> getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._storage);

  final LocalStorageService _storage;

  @override
  Future<void> saveSession({
    required String accessToken,
    required String refreshToken,
    required UserModel user,
  }) async {
    await _storage.write(StorageKeys.accessToken, accessToken);
    await _storage.write(StorageKeys.refreshToken, refreshToken);
    await cacheUser(user);
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    await _storage.write(StorageKeys.cachedUser, jsonEncode(user.toJson()));
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final token = await _storage.read(StorageKeys.accessToken);
    final rawUser = await _storage.read(StorageKeys.cachedUser);
    if (token == null || token.isEmpty || rawUser == null || rawUser.isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(rawUser) as Map<String, dynamic>;
      return UserModel.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> clearSession() => _storage.clearSession();
}
