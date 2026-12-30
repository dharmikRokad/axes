import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/core/state/completion_guard_provider.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';
import 'package:axes_client/injection_container.dart';

part 'habits_provider.g.dart';

@Riverpod(keepAlive: true)
GetHabitsUseCase getHabitsUseCase(Ref ref) => sl<GetHabitsUseCase>();

@Riverpod(keepAlive: true)
GetHabitDetailUseCase getHabitDetailUseCase(Ref ref) =>
    sl<GetHabitDetailUseCase>();

@Riverpod(keepAlive: true)
CreateHabitUseCase createHabitUseCase(Ref ref) => sl<CreateHabitUseCase>();

@Riverpod(keepAlive: true)
UpdateHabitUseCase updateHabitUseCase(Ref ref) => sl<UpdateHabitUseCase>();

@Riverpod(keepAlive: true)
DeleteHabitUseCase deleteHabitUseCase(Ref ref) => sl<DeleteHabitUseCase>();

@Riverpod(keepAlive: true)
LogHabitUseCase logHabitUseCase(Ref ref) => sl<LogHabitUseCase>();

/// Active date selected in the Habits 7-day header strip.
@Riverpod(keepAlive: true)
class HabitSelectedDate extends _$HabitSelectedDate {
  @override
  DateTime build() => DateTime.now().startOfDay;

  void selectDate(DateTime date) {
    final normalized = date.startOfDay;
    if (state != normalized) {
      state = normalized;
    }
  }

  void goToday() => selectDate(DateTime.now());
}

/// Whether archived habits are included on the Habits screen.
@Riverpod(keepAlive: true)
class HabitIncludeArchived extends _$HabitIncludeArchived {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

/// Manages habits list, streaks, and daily check-ins.
@Riverpod(keepAlive: true)
class HabitsNotifier extends _$HabitsNotifier {
  @override
  Future<List<HabitEntity>> build() async {
    final userId = ref.watch(authProvider.select((s) => s.value?.id));
    if (userId == null) return const [];

    final date = ref.watch(habitSelectedDateProvider);
    final includeArchived = ref.watch(habitIncludeArchivedProvider);

    final result = await ref.read(getHabitsUseCaseProvider)(
      GetHabitsParams(date: date, includeArchived: includeArchived),
    );
    return result.fold((failure) => throw failure, (habits) => habits);
  }

  Future<Failure?> refresh() async {
    final date = ref.read(habitSelectedDateProvider);
    final includeArchived = ref.read(habitIncludeArchivedProvider);
    final result = await ref.read(getHabitsUseCaseProvider)(
      GetHabitsParams(date: date, includeArchived: includeArchived),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) {
        if (!state.hasValue) {
          state = AsyncError(failure, StackTrace.current);
        }
        return failure;
      },
      (habits) {
        state = AsyncData(habits);
        return null;
      },
    );
  }

  Future<Either<Failure, HabitEntity>> createHabit(
    CreateHabitParams params,
  ) async {
    final result = await ref.read(createHabitUseCaseProvider)(params);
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

  Future<Either<Failure, HabitEntity>> updateHabit(
    UpdateHabitParams params,
  ) async {
    final result = await ref.read(updateHabitUseCaseProvider)(params);
    if (!ref.mounted) return result;

    result.fold(
      (_) {},
      (_) {
        ref.invalidateSelf();
        ref.invalidate(habitDetailProvider(params.id));
        ref.invalidate(todaySummaryProvider);
        ref.invalidate(calendarFeedProvider);
        _triggerMobileNotificationSync();
      },
    );
    return result;
  }

  Future<Failure?> deleteHabit(String id) async {
    final result = await ref.read(deleteHabitUseCaseProvider)(id);
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (_) {
        final current = state.value ?? const [];
        state = AsyncData(current.where((h) => h.id != id).toList());
        ref.invalidate(todaySummaryProvider);
        ref.invalidate(calendarFeedProvider);
        _triggerMobileNotificationSync();
        return null;
      },
    );
  }

  Future<Either<Failure, HabitLogResult>?> logHabit(
    LogHabitParams params,
  ) async {
    final key = CompletionKeys.habit(params.habitId, params.dateKey);
    final guard = ref.read(completionGuardProvider.notifier);
    if (!guard.tryAcquire(key)) return null;

    var succeeded = false;
    try {
      final result = await ref.read(logHabitUseCaseProvider)(params);
      if (!ref.mounted) return result;

      result.fold(
        (_) {},
        (logResult) {
          succeeded = true;
          final selectedKey = ref.read(habitSelectedDateProvider).dateKey;
          final current = state.value;
          if (current != null && params.dateKey == selectedKey) {
            state = AsyncData([
              for (final h in current)
                if (h.id == params.habitId)
                  h.copyWith(
                    currentStreak: logResult.currentStreak,
                    dateLog: logResult.log,
                  )
                else
                  h,
            ]);
          } else {
            ref.invalidateSelf();
          }
          ref.read(calendarOptimisticPatchesProvider.notifier).beginHabitPatch(
                habitId: params.habitId,
                dateKey: logResult.log.dateKey,
                completed: logResult.log.completed,
                value: logResult.log.value,
              );
          ref.invalidate(habitDetailProvider(params.habitId));
          ref.invalidate(todaySummaryProvider);
          ref.invalidate(calendarFeedProvider);
          _triggerMobileNotificationSync();
        },
      );
      return result;
    } finally {
      guard.release(key, recordCooldown: succeeded);
    }
  }

  void _triggerMobileNotificationSync() {
    if (ref.read(localNotificationServiceProvider).isMobileSupported) {
      ref.read(notificationSyncTriggerProvider.notifier).bump();
    }
  }
}

/// Fetches full detail and log history for a single habit.
@riverpod
Future<HabitEntity> habitDetail(Ref ref, String habitId) async {
  final result = await ref.read(getHabitDetailUseCaseProvider)(habitId);
  return result.fold((failure) => throw failure, (habit) => habit);
}
