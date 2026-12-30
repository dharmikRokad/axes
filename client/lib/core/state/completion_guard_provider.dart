import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';

part 'completion_guard_provider.g.dart';

/// Canonical target keys for tracking in-flight toggles and tap debouncing
/// across Event, Task, and Habit completion UIs.
abstract final class CompletionKeys {
  /// Stable key for both standalone events/tasks and expanded recurring slots.
  static String event(EventEntity event) {
    final baseId = event.baseEventId;
    if (baseId != null && baseId.isNotEmpty) {
      final stamp = event.startDateTime?.toUtc().millisecondsSinceEpoch ?? 0;
      return 'event:$baseId:$stamp';
    }
    return 'event:${event.id}';
  }

  static String habit(String habitId, String dateKey) =>
      'habit:$habitId:$dateKey';

  static String habitForDate(String habitId, DateTime date) =>
      habit(habitId, date.dateKey);
}

/// Immutable snapshot of currently in-flight toggles and recent completion
/// timestamps used for leading-edge debounce and cooldown gating.
@immutable
class CompletionGuardState {
  const CompletionGuardState({
    this.inFlightKeys = const {},
    this.lastCompletedAt = const {},
  });

  final Set<String> inFlightKeys;
  final Map<String, DateTime> lastCompletedAt;

  bool isBusy(String key) => inFlightKeys.contains(key);

  bool canTrigger(
    String key, {
    required DateTime now,
    Duration cooldown = AppDurations.tapDebounce,
  }) {
    if (inFlightKeys.contains(key)) return false;
    final last = lastCompletedAt[key];
    if (last != null && now.difference(last) < cooldown) {
      return false;
    }
    return true;
  }
}

/// Coordinates per-item in-flight locking and tap debouncing so repeated taps
/// cannot dispatch duplicate completion API calls.
@Riverpod(keepAlive: true)
class CompletionGuardNotifier extends _$CompletionGuardNotifier {
  @override
  CompletionGuardState build() => const CompletionGuardState();

  /// Attempts to acquire an exclusive lock for [key]. Returns `false` if [key]
  /// is currently saving or still within [cooldown] of its last completion.
  bool tryAcquire(
    String key, {
    Duration cooldown = AppDurations.tapDebounce,
    DateTime? now,
  }) {
    final current = now ?? DateTime.now();
    if (!state.canTrigger(key, now: current, cooldown: cooldown)) {
      return false;
    }
    state = CompletionGuardState(
      inFlightKeys: {...state.inFlightKeys, key},
      lastCompletedAt: state.lastCompletedAt,
    );
    return true;
  }

  /// Releases [key] after the API request completes, optionally recording a
  /// cooldown timestamp to prevent accidental follow-up double taps.
  void release(
    String key, {
    bool recordCooldown = true,
    DateTime? now,
  }) {
    if (!ref.mounted) return;
    final nextInFlight = Set<String>.from(state.inFlightKeys)..remove(key);
    final nextTimestamps = Map<String, DateTime>.from(state.lastCompletedAt);
    if (recordCooldown) {
      nextTimestamps[key] = now ?? DateTime.now();
    }
    state = CompletionGuardState(
      inFlightKeys: nextInFlight,
      lastCompletedAt: nextTimestamps,
    );
  }
}
