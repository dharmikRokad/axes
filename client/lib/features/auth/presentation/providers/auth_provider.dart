import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/domain/usecases/auth_usecases.dart';
import 'package:axes_client/injection_container.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
LoginUseCase loginUseCase(Ref ref) => sl<LoginUseCase>();

@Riverpod(keepAlive: true)
RegisterUseCase registerUseCase(Ref ref) => sl<RegisterUseCase>();

@Riverpod(keepAlive: true)
LogoutUseCase logoutUseCase(Ref ref) => sl<LogoutUseCase>();

@Riverpod(keepAlive: true)
GetCurrentUserUseCase getCurrentUserUseCase(Ref ref) =>
    sl<GetCurrentUserUseCase>();

/// Manages authenticated user session state across the app.
@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<UserEntity?> build() async {
    final result =
        await ref.read(getCurrentUserUseCaseProvider)(const NoParams());
    return result.fold((_) => null, (user) => user);
  }

  Future<Failure?> login({
    required String email,
    required String password,
  }) async {
    final result = await ref.read(loginUseCaseProvider)(
      LoginParams(email: email, password: password),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (user) {
        state = AsyncData(user);
        return null;
      },
    );
  }

  Future<Failure?> register({
    required String email,
    required String password,
    String name = '',
  }) async {
    final result = await ref.read(registerUseCaseProvider)(
      RegisterParams(email: email, password: password, name: name),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (user) {
        state = AsyncData(user);
        return null;
      },
    );
  }

  Future<void> logout() async {
    await ref.read(logoutUseCaseProvider)(const NoParams());
    await ref.read(localNotificationServiceProvider).cancelAll();
    if (!ref.mounted) return;
    state = const AsyncData(null);
  }

  void expireSession() {
    unawaited(ref.read(localNotificationServiceProvider).cancelAll());
    if (!ref.mounted) return;
    state = const AsyncData(null);
  }

  void updateCachedUser(UserEntity user) {
    if (!ref.mounted) return;
    state = AsyncData(user);
  }
}
