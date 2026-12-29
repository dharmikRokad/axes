import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:axes_client/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required AuthLocalDataSource local,
  })  : _remote = remote,
        _local = local;

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) {
    return guardRepo(() async {
      final session = await _remote.login(email: email, password: password);
      await _local.saveSession(
        accessToken: session.accessToken,
        refreshToken: session.refreshToken,
        user: session.user,
      );
      return session.user.toEntity();
    });
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
    String name = '',
    String timezone = 'UTC',
  }) {
    return guardRepo(() async {
      final session = await _remote.register(
        email: email,
        password: password,
        name: name,
        timezone: timezone,
      );
      await _local.saveSession(
        accessToken: session.accessToken,
        refreshToken: session.refreshToken,
        user: session.user,
      );
      return session.user.toEntity();
    });
  }

  @override
  Future<Either<Failure, Unit>> logout() {
    return guardRepo(() async {
      await _local.clearSession();
      return unit;
    });
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() {
    return guardRepo(() async {
      final cached = await _local.getCachedUser();
      return cached?.toEntity();
    });
  }

  @override
  Future<Either<Failure, UserEntity>> refreshProfile() {
    return guardRepo(() async {
      final user = await _remote.fetchProfile();
      await _local.cacheUser(user);
      return user.toEntity();
    });
  }
}
