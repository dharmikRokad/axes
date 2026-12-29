import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';

/// Contract for user profile, appearance, and date/time preferences.
abstract interface class SettingsRepository {
  Future<Either<Failure, UserPreferencesEntity>> getCachedPreferences();

  Future<Either<Failure, UserEntity>> syncProfile();

  Future<Either<Failure, UserEntity>> updateProfile({
    String? name,
    String? timezone,
  });

  Future<Either<Failure, UserPreferencesEntity>> updatePreferences(
    Map<String, dynamic> patch,
  );
}
