import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/repositories/countdown_repository.dart';
import 'package:axes_client/features/countdowns/domain/usecases/countdown_usecases.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';
import 'package:axes_client/injection_container.dart';

part 'countdowns_provider.g.dart';

@Riverpod(keepAlive: true)
GetCountdownsUseCase getCountdownsUseCase(Ref ref) => sl<GetCountdownsUseCase>();

@Riverpod(keepAlive: true)
GetCountdownDetailUseCase getCountdownDetailUseCase(Ref ref) =>
    sl<GetCountdownDetailUseCase>();

@Riverpod(keepAlive: true)
CreateCountdownUseCase createCountdownUseCase(Ref ref) =>
    sl<CreateCountdownUseCase>();

@Riverpod(keepAlive: true)
UpdateCountdownUseCase updateCountdownUseCase(Ref ref) =>
    sl<UpdateCountdownUseCase>();

@Riverpod(keepAlive: true)
DeleteCountdownUseCase deleteCountdownUseCase(Ref ref) =>
    sl<DeleteCountdownUseCase>();

/// Category filter for the Countdowns list (null = all types).
@Riverpod(keepAlive: true)
class CountdownTypeFilter extends _$CountdownTypeFilter {
  @override
  CountdownType? build() => null;

  void setFilter(CountdownType? type) => state = type;
}

/// Manages countdowns, birthdays, anniversaries, and holidays.
@Riverpod(keepAlive: true)
class CountdownsNotifier extends _$CountdownsNotifier {
  @override
  Future<List<CountdownEntity>> build() async {
    final userId = ref.watch(authProvider.select((s) => s.value?.id));
    if (userId == null) return const [];

    final type = ref.watch(countdownTypeFilterProvider);
    final result = await ref.read(getCountdownsUseCaseProvider)(
      GetCountdownsParams(type: type),
    );
    return result.fold((failure) => throw failure, (items) => items);
  }

  Future<Failure?> refresh() async {
    final type = ref.read(countdownTypeFilterProvider);
    final result = await ref.read(getCountdownsUseCaseProvider)(
      GetCountdownsParams(type: type),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) {
        if (!state.hasValue) {
          state = AsyncError(failure, StackTrace.current);
        }
        return failure;
      },
      (items) {
        state = AsyncData(items);
        return null;
      },
    );
  }

  Future<Either<Failure, CountdownEntity>> createCountdown(
    CreateCountdownParams params,
  ) async {
    final result = await ref.read(createCountdownUseCaseProvider)(params);
    if (!ref.mounted) return result;

    result.fold(
      (_) {},
      (_) {
        ref.invalidateSelf();
        ref.invalidate(todaySummaryProvider);
        ref.invalidate(calendarFeedProvider);
        _triggerMobileNotificationSync();
      },
    );
    return result;
  }

  Future<Either<Failure, CountdownEntity>> updateCountdown(
    UpdateCountdownParams params,
  ) async {
    final result = await ref.read(updateCountdownUseCaseProvider)(params);
    if (!ref.mounted) return result;

    result.fold(
      (_) {},
      (_) {
        ref.invalidateSelf();
        ref.invalidate(countdownDetailProvider(params.id));
        ref.invalidate(todaySummaryProvider);
        ref.invalidate(calendarFeedProvider);
        _triggerMobileNotificationSync();
      },
    );
    return result;
  }

  Future<Failure?> deleteCountdown(String id) async {
    final result = await ref.read(deleteCountdownUseCaseProvider)(id);
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (_) {
        final current = state.value ?? const [];
        state = AsyncData(current.where((c) => c.id != id).toList());
        ref.invalidate(todaySummaryProvider);
        ref.invalidate(calendarFeedProvider);
        _triggerMobileNotificationSync();
        return null;
      },
    );
  }

  void _triggerMobileNotificationSync() {
    if (ref.read(localNotificationServiceProvider).isMobileSupported) {
      ref.read(notificationSyncTriggerProvider.notifier).bump();
    }
  }
}

/// Fetches a single countdown with computed status for editing/detail view.
@riverpod
Future<CountdownEntity> countdownDetail(Ref ref, String id) async {
  final result = await ref.read(getCountdownDetailUseCaseProvider)(id);
  return result.fold((failure) => throw failure, (item) => item);
}
