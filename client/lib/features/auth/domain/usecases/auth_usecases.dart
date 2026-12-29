import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/domain/repositories/auth_repository.dart';

class LoginParams {
  const LoginParams({required this.email, required this.password});

  final String email;
  final String password;
}

class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  LoginUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, UserEntity>> call(LoginParams params) {
    if (params.email.trim().isEmpty || params.password.isEmpty) {
      return Future.value(
        left(const ValidationFailure('Email and password are required')),
      );
    }
    return _repository.login(
      email: params.email.trim(),
      password: params.password,
    );
  }
}

class RegisterParams {
  const RegisterParams({
    required this.email,
    required this.password,
    this.name = '',
    this.timezone = 'UTC',
  });

  final String email;
  final String password;
  final String name;
  final String timezone;
}

class RegisterUseCase implements UseCase<UserEntity, RegisterParams> {
  RegisterUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, UserEntity>> call(RegisterParams params) {
    if (params.email.trim().isEmpty || params.password.length < 6) {
      return Future.value(
        left(
          const ValidationFailure(
            'Provide a valid email and a password of at least 6 characters',
          ),
        ),
      );
    }
    return _repository.register(
      email: params.email.trim(),
      password: params.password,
      name: params.name.trim(),
      timezone: params.timezone,
    );
  }
}

class LogoutUseCase implements UseCase<Unit, NoParams> {
  LogoutUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) => _repository.logout();
}

class GetCurrentUserUseCase implements UseCase<UserEntity?, NoParams> {
  GetCurrentUserUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, UserEntity?>> call(NoParams params) {
    return _repository.getCurrentUser();
  }
}
