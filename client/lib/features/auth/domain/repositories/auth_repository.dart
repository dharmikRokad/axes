import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';

/// Contract for authentication and local session management.
abstract interface class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
    String name = '',
    String timezone = 'UTC',
  });

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, UserEntity?>> getCurrentUser();

  Future<Either<Failure, UserEntity>> refreshProfile();
}
