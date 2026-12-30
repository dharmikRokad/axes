import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';

/// Contract for persisting and querying whether the user has completed onboarding.
abstract interface class OnboardingRepository {
  Future<Either<Failure, bool>> hasSeenOnboarding();
  Future<Either<Failure, Unit>> markOnboardingSeen();
}
