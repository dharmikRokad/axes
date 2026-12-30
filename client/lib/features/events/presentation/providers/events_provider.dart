import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';
import 'package:axes_client/features/events/domain/usecases/event_usecases.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';
import 'package:axes_client/injection_container.dart';

part 'events_provider.g.dart';

@Riverpod(keepAlive: true)
GetEventsUseCase getEventsUseCase(Ref ref) => sl<GetEventsUseCase>();

@Riverpod(keepAlive: true)
CreateEventUseCase createEventUseCase(Ref ref) => sl<CreateEventUseCase>();

@Riverpod(keepAlive: true)
UpdateEventUseCase updateEventUseCase(Ref ref) => sl<UpdateEventUseCase>();

@Riverpod(keepAlive: true)
DeleteEventUseCase deleteEventUseCase(Ref ref) => sl<DeleteEventUseCase>();

@Riverpod(keepAlive: true)
PostponeEventsUseCase postponeEventsUseCase(Ref ref) =>
    sl<PostponeEventsUseCase>();

/// Loads events and tasks belonging to a specific [listId].
@riverpod
class ListEventsNotifier extends _$ListEventsNotifier {
  @override
  Future<List<EventEntity>> build(String listId) async {
    final userId = ref.watch(authProvider.select((s) => s.value?.id));
    if (userId == null) return const [];

    final result = await ref.read(getEventsUseCaseProvider)(
      GetEventsParams(listIds: [listId]),
    );
    return result.fold((failure) => throw failure, (items) => items);
  }

  Future<Failure?> refresh() async {
    final result = await ref.read(getEventsUseCaseProvider)(
      GetEventsParams(listIds: [listId]),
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
}

/// Centralized Event & Task mutation controller that keeps Today, Calendar,
/// and Lists synchronized.
@Riverpod(keepAlive: true)
class EventActionsNotifier extends _$EventActionsNotifier {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<Either<Failure, EventEntity>> createEvent(
    CreateEventParams params,
  ) async {
    state = const AsyncLoading();
    final result = await ref.read(createEventUseCaseProvider)(params);
    if (!ref.mounted) return result;

    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (created) {
        state = const AsyncData(null);
        _invalidateDependents(created.listId);
      },
    );
    return result;
  }

  Future<Either<Failure, EventEntity>> updateEvent(
    UpdateEventParams params, {
    String? previousListId,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(updateEventUseCaseProvider)(params);
    if (!ref.mounted) return result;

    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (updated) {
        state = const AsyncData(null);
        _invalidateDependents(updated.listId);
        if (previousListId != null && previousListId != updated.listId) {
          ref.invalidate(listEventsProvider(previousListId));
        }
      },
    );
    return result;
  }

  Future<Failure?> toggleComplete(EventEntity event) async {
    final result = await ref.read(updateEventUseCaseProvider)(
      UpdateEventParams(
        id: event.id,
        isCompleted: !event.isCompleted,
      ),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (updated) {
        _invalidateDependents(updated.listId);
        return null;
      },
    );
  }

  Future<Failure?> deleteEvent(EventEntity event) async {
    final result = await ref.read(deleteEventUseCaseProvider)(event.id);
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (_) {
        _invalidateDependents(event.listId);
        return null;
      },
    );
  }

  Future<Failure?> postponeEvents({
    required DateTime targetDate,
    List<String>? eventIds,
    DateTime? overdueBefore,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(postponeEventsUseCaseProvider)(
      PostponeEventsParams(
        targetDate: targetDate,
        eventIds: eventIds,
        overdueBefore: overdueBefore,
      ),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return failure;
      },
      (_) {
        state = const AsyncData(null);
        _invalidateDependents(null);
        return null;
      },
    );
  }

  void _invalidateDependents(String? listId) {
    ref.invalidate(todaySummaryProvider);
    ref.invalidate(calendarFeedProvider);
    ref.invalidate(listsProvider);
    if (listId != null && listId.isNotEmpty) {
      ref.invalidate(listEventsProvider(listId));
    }
    if (ref.read(localNotificationServiceProvider).isMobileSupported) {
      ref.read(notificationSyncTriggerProvider.notifier).bump();
    }
  }
}
