import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'package:axes_client/injection_container.dart';

part 'onboarding_provider.g.dart';

@Riverpod(keepAlive: true)
GetOnboardingSeenUseCase getOnboardingSeenUseCase(Ref ref) =>
    sl<GetOnboardingSeenUseCase>();

@Riverpod(keepAlive: true)
CompleteOnboardingUseCase completeOnboardingUseCase(Ref ref) =>
    sl<CompleteOnboardingUseCase>();

/// Manages first-launch onboarding completion state.
@Riverpod(keepAlive: true)
class OnboardingNotifier extends _$OnboardingNotifier {
  @override
  Future<bool> build() async {
    final result = await ref.read(getOnboardingSeenUseCaseProvider)(
      const NoParams(),
    );
    return result.fold((_) => false, (seen) => seen);
  }

  /// Marks onboarding complete and updates state immediately so GoRouter
  /// transitions to `/login`.
  Future<void> completeOnboarding() async {
    final result = await ref.read(completeOnboardingUseCaseProvider)(
      const NoParams(),
    );
    if (!ref.mounted) return;
    result.fold(
      (_) => state = const AsyncData(true),
      (_) => state = const AsyncData(true),
    );
  }
}
