import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/settings/domain/repositories/settings_repository.dart';

class GetCachedPreferencesUseCase
    implements UseCase<UserPreferencesEntity, NoParams> {
  GetCachedPreferencesUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<Either<Failure, UserPreferencesEntity>> call(NoParams params) {
    return _repository.getCachedPreferences();
  }
}

class SyncProfileUseCase implements UseCase<UserEntity, NoParams> {
  SyncProfileUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) {
    return _repository.syncProfile();
  }
}

class UpdateProfileParams {
  const UpdateProfileParams({this.name, this.timezone});

  final String? name;
  final String? timezone;
}

class UpdateProfileUseCase implements UseCase<UserEntity, UpdateProfileParams> {
  UpdateProfileUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<Either<Failure, UserEntity>> call(UpdateProfileParams params) {
    return _repository.updateProfile(
      name: params.name,
      timezone: params.timezone,
    );
  }
}

class UpdatePreferencesUseCase
    implements UseCase<UserPreferencesEntity, Map<String, dynamic>> {
  UpdatePreferencesUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<Either<Failure, UserPreferencesEntity>> call(
    Map<String, dynamic> params,
  ) {
    return _repository.updatePreferences(params);
  }
}
