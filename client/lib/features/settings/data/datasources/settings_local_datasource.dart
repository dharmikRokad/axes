import 'dart:convert';

import 'package:axes_client/core/network/api_config.dart';
import 'package:axes_client/core/storage/secure_storage_service.dart';
import 'package:axes_client/features/auth/data/models/user_model.dart';

abstract interface class SettingsLocalDataSource {
  Future<UserPreferencesModel> getCachedPreferences();
  Future<void> cachePreferences(UserPreferencesModel preferences);
  Future<void> cacheUser(UserModel user);
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  SettingsLocalDataSourceImpl(this._storage);

  final LocalStorageService _storage;

  @override
  Future<UserPreferencesModel> getCachedPreferences() async {
    final raw = await _storage.read(StorageKeys.cachedSettings);
    if (raw == null || raw.isEmpty) {
      return const UserPreferencesModel();
    }
    try {
      return UserPreferencesModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return const UserPreferencesModel();
    }
  }

  @override
  Future<void> cachePreferences(UserPreferencesModel preferences) async {
    await _storage.write(
      StorageKeys.cachedSettings,
      jsonEncode(preferences.toJson()),
    );
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    await _storage.write(StorageKeys.cachedUser, jsonEncode(user.toJson()));
    await cachePreferences(user.preferences);
  }
}
