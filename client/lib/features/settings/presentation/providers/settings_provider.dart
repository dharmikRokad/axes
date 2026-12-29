import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/settings/domain/usecases/settings_usecases.dart';
import 'package:axes_client/injection_container.dart';

part 'settings_provider.g.dart';

@Riverpod(keepAlive: true)
GetCachedPreferencesUseCase getCachedPreferencesUseCase(Ref ref) =>
    sl<GetCachedPreferencesUseCase>();

@Riverpod(keepAlive: true)
UpdatePreferencesUseCase updatePreferencesUseCase(Ref ref) =>
    sl<UpdatePreferencesUseCase>();

@Riverpod(keepAlive: true)
UpdateProfileUseCase updateProfileUseCase(Ref ref) =>
    sl<UpdateProfileUseCase>();

@Riverpod(keepAlive: true)
SyncProfileUseCase syncProfileUseCase(Ref ref) => sl<SyncProfileUseCase>();

/// Manages user appearance, display, and date/time preferences.
@Riverpod(keepAlive: true)
class SettingsNotifier extends _$SettingsNotifier {
  @override
  Future<UserPreferencesEntity> build() async {
    ref.listen(authProvider, (previous, next) {
      final user = next.value;
      if (user != null) {
        state = AsyncData(user.preferences);
      }
    });

    final authUser = ref.read(authProvider).value;
    if (authUser != null) {
      return authUser.preferences;
    }

    final cached = await ref
        .read(getCachedPreferencesUseCaseProvider)(const NoParams());
    return cached.fold(
      (_) => const UserPreferencesEntity(),
      (prefs) => prefs,
    );
  }

  Future<Failure?> updatePreferencePatch(
    Map<String, dynamic> patch,
    UserPreferencesEntity Function(UserPreferencesEntity current) optimistic,
  ) async {
    final current = state.value ?? const UserPreferencesEntity();
    final optimisticState = optimistic(current);
    state = AsyncData(optimisticState);

    final result =
        await ref.read(updatePreferencesUseCaseProvider)(patch);
    if (!ref.mounted) return null;

    return result.fold(
      (failure) {
        state = AsyncData(current);
        return failure;
      },
      (saved) {
        state = AsyncData(saved);
        final user = ref.read(authProvider).value;
        if (user != null) {
          ref
              .read(authProvider.notifier)
              .updateCachedUser(user.copyWith(preferences: saved));
        }
        return null;
      },
    );
  }

  Future<Failure?> updateProfile({String? name, String? timezone}) async {
    final result = await ref.read(updateProfileUseCaseProvider)(
      UpdateProfileParams(name: name, timezone: timezone),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (user) {
        ref.read(authProvider.notifier).updateCachedUser(user);
        state = AsyncData(user.preferences);
        return null;
      },
    );
  }
}
