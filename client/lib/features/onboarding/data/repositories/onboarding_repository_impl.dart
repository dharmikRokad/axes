import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:axes_client/features/onboarding/domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._local);

  final OnboardingLocalDataSource _local;

  @override
  Future<Either<Failure, bool>> hasSeenOnboarding() {
    return guardRepo(() => _local.hasSeenOnboarding());
  }

  @override
  Future<Either<Failure, Unit>> markOnboardingSeen() {
    return guardRepo(() async {
      await _local.markOnboardingSeen();
      return unit;
    });
  }
}
