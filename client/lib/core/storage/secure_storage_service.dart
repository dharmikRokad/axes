import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:axes_client/core/error/exceptions.dart';
import 'package:axes_client/core/network/api_config.dart';

/// Abstraction over secure key-value persistence.
abstract interface class LocalStorageService {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<void> clearSession();
}

/// [FlutterSecureStorage]-backed implementation of [LocalStorageService].
class SecureStorageService implements LocalStorageService {
  SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (_) {
      throw const CacheException();
    }
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (_) {
      throw const CacheException();
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (_) {
      throw const CacheException();
    }
  }

  @override
  Future<void> clearSession() async {
    try {
      await _storage.delete(key: StorageKeys.accessToken);
      await _storage.delete(key: StorageKeys.refreshToken);
      await _storage.delete(key: StorageKeys.cachedUser);
    } catch (_) {
      throw const CacheException();
    }
  }
}
