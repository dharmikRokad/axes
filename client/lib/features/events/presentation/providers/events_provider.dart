import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/core/state/completion_guard_provider.dart';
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

  /// Returns `true` when [event] is an expanded non-exception occurrence of a
  /// recurring master series using the `<baseEventId>_<isoTimestamp>` ID shape.
  bool isSyntheticOccurrence(EventEntity event) {
    final baseId = event.baseEventId;
    return !event.isException &&
        baseId != null &&
        baseId.isNotEmpty &&
        event.id.startsWith('${baseId}_');
  }

  DateTime? _extractOccurrenceUtc(EventEntity event) {
    final baseId = event.baseEventId;
    if (baseId != null && event.id.startsWith('${baseId}_')) {
      final rawSuffix = event.id.substring(baseId.length + 1);
      final parsed = DateTime.tryParse(rawSuffix);
      if (parsed != null) return parsed.toUtc();
    }
    return event.startDateTime?.toUtc();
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

  CreateEventParams _buildOccurrenceExceptionParams(
    EventEntity current, {
    UpdateEventParams? patch,
    bool? isCompletedOverride,
  }) {
    return CreateEventParams(
      title: patch?.title ?? current.title,
      listId: patch?.listId ?? current.listId,
      type: patch?.type ?? current.type,
      priority: patch?.priority ?? current.priority,
      description: patch?.description ?? current.description,
      location: patch?.location ?? current.location,
      startDateTime: (patch?.clearStartDateTime ?? false)
          ? null
          : (patch?.startDateTime ?? current.startDateTime),
      endDateTime: (patch?.clearEndDateTime ?? false)
          ? null
          : (patch?.endDateTime ?? current.endDateTime),
      hasTime: patch?.hasTime ?? current.hasTime,
      allDay: patch?.allDay ?? current.allDay,
      timezone: current.timezone,
      isCompleted:
          isCompletedOverride ?? patch?.isCompleted ?? current.isCompleted,
      tags: patch?.tags ?? current.tags,
      subtasks: patch?.subtasks ?? current.subtasks,
      attachments: patch?.attachments ?? current.attachments,
      isNote: patch?.isNote ?? current.isNote,
      baseEventId: current.baseEventId,
      isException: true,
      recurrenceExceptionDate: _extractOccurrenceUtc(current),
      reminders: patch?.reminders ?? current.reminders,
    );
  }

  Future<Either<Failure, EventEntity>?> updateEventOrOccurrence(
    EventEntity current,
    UpdateEventParams params, {
    String? previousListId,
  }) async {
    final guard = ref.read(completionGuardProvider.notifier);
    final lockKey =
        params.isCompleted != null ? CompletionKeys.event(current) : null;
    if (lockKey != null && !guard.tryAcquire(lockKey)) return null;

    var succeeded = false;
    try {
      if (!isSyntheticOccurrence(current)) {
        final res = await updateEvent(params, previousListId: previousListId);
        succeeded = res.isRight();
        return res;
      }

      state = const AsyncLoading();
      final result = await ref.read(createEventUseCaseProvider)(
        _buildOccurrenceExceptionParams(current, patch: params),
      );
      if (!ref.mounted) return result;

      result.fold(
        (failure) => state = AsyncError(failure, StackTrace.current),
        (created) {
          succeeded = true;
          state = const AsyncData(null);
          ref
              .read(calendarOptimisticPatchesProvider.notifier)
              .beginEventPatch(current.id, created);
          _invalidateDependents(created.listId);
          if (previousListId != null && previousListId != created.listId) {
            ref.invalidate(listEventsProvider(previousListId));
          }
        },
      );
      return result;
    } finally {
      if (lockKey != null) {
        guard.release(lockKey, recordCooldown: succeeded);
      }
    }
  }

  Future<Failure?> toggleComplete(EventEntity event) async {
    final key = CompletionKeys.event(event);
    final guard = ref.read(completionGuardProvider.notifier);
    if (!guard.tryAcquire(key)) return null;

    var succeeded = false;
    try {
      final nextCompleted = !event.isCompleted;
      final result = await (isSyntheticOccurrence(event)
          ? ref.read(createEventUseCaseProvider)(
              _buildOccurrenceExceptionParams(
                event,
                isCompletedOverride: nextCompleted,
              ),
            )
          : ref.read(updateEventUseCaseProvider)(
              UpdateEventParams(
                id: event.id,
                isCompleted: nextCompleted,
              ),
            ));
      if (!ref.mounted) return null;

      final failure = result.fold<Failure?>(
        (failure) => failure,
        (updated) {
          succeeded = true;
          ref
              .read(calendarOptimisticPatchesProvider.notifier)
              .beginEventPatch(event.id, updated);
          _invalidateDependents(updated.listId);
          return null;
        },
      );
      return failure;
    } finally {
      guard.release(key, recordCooldown: succeeded);
    }
  }

  Future<Failure?> deleteEvent(EventEntity event) async {
    final targetId =
        isSyntheticOccurrence(event) ? event.baseEventId! : event.id;
    final result = await ref.read(deleteEventUseCaseProvider)(targetId);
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
