import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:axes_client/features/settings/data/datasources/settings_remote_datasource.dart';
import 'package:axes_client/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl({
    required SettingsRemoteDataSource remote,
    required SettingsLocalDataSource local,
  })  : _remote = remote,
        _local = local;

  final SettingsRemoteDataSource _remote;
  final SettingsLocalDataSource _local;

  @override
  Future<Either<Failure, UserPreferencesEntity>> getCachedPreferences() {
    return guardRepo(() async {
      final cached = await _local.getCachedPreferences();
      return cached.toEntity();
    });
  }

  @override
  Future<Either<Failure, UserEntity>> syncProfile() {
    return guardRepo(() async {
      final user = await _remote.fetchMe();
      await _local.cacheUser(user);
      return user.toEntity();
    });
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    String? name,
    String? timezone,
  }) {
    return guardRepo(() async {
      final updated = await _remote.updateMe(name: name, timezone: timezone);
      await _local.cacheUser(updated);
      return updated.toEntity();
    });
  }

  @override
  Future<Either<Failure, UserPreferencesEntity>> updatePreferences(
    Map<String, dynamic> patch,
  ) {
    return guardRepo(() async {
      final updated = await _remote.updatePreferences(patch);
      await _local.cachePreferences(updated);
      return updated.toEntity();
    });
  }
}
