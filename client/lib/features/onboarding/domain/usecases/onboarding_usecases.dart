import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/onboarding/domain/repositories/onboarding_repository.dart';

/// Reads whether the initial onboarding flow has been completed.
class GetOnboardingSeenUseCase implements UseCase<bool, NoParams> {
  GetOnboardingSeenUseCase(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<Either<Failure, bool>> call(NoParams params) =>
      _repository.hasSeenOnboarding();
}

/// Marks the onboarding flow as completed in local storage.
class CompleteOnboardingUseCase implements UseCase<Unit, NoParams> {
  CompleteOnboardingUseCase(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) =>
      _repository.markOnboardingSeen();
}
