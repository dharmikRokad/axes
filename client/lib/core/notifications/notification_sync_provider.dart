import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/notifications/local_notification_service.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/core/notifications/reminder_schedule_calculator.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/usecases/countdown_usecases.dart';
import 'package:axes_client/features/countdowns/presentation/providers/countdowns_provider.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/usecases/event_usecases.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

part 'notification_sync_provider.g.dart';

/// Coordinates mobile-only local notification scheduling whenever the
/// authenticated session, preferences, or scheduled entities change.
@Riverpod(keepAlive: true)
class NotificationSyncNotifier extends _$NotificationSyncNotifier {
  static const _calculator = ReminderScheduleCalculator();

  @override
  Future<NotificationPermissionStatus> build() async {
    final service = ref.read(localNotificationServiceProvider);
    if (!service.isMobileSupported) {
      return const NotificationPermissionStatus(
        supported: false,
        notificationsGranted: false,
        exactAlarmsGranted: false,
      );
    }

    ref.listen(notificationSyncTriggerProvider, (_, _) {
      unawaited(syncFromServer());
    });

    final userId = ref.watch(authProvider.select((s) => s.value?.id));
    final timeFormat = ref.watch(
      settingsProvider.select((s) => s.value?.timeFormat ?? 'system'),
    );

    if (userId == null) {
      await service.cancelAll();
      return service.getPermissionStatus();
    }

    await service.ensureRequestedOnce();
    if (!ref.mounted) {
      return service.getPermissionStatus();
    }

    await _syncFromBackend(timeFormat: timeFormat);
    return service.getPermissionStatus();
  }

  /// Refetches active upcoming items and replaces mobile local notifications.
  Future<void> syncFromServer() async {
    final service = ref.read(localNotificationServiceProvider);
    if (!service.isMobileSupported) return;

    final userId = ref.read(authProvider).value?.id;
    if (userId == null) {
      await service.cancelAll();
      if (!ref.mounted) return;
      state = AsyncData(await service.getPermissionStatus());
      return;
    }

    final timeFormat = ref.read(settingsProvider).value?.timeFormat ?? 'system';
    await _syncFromBackend(timeFormat: timeFormat);
    if (!ref.mounted) return;
    state = AsyncData(await service.getPermissionStatus());
  }

  /// Requests notification / exact alarm permissions and reschedules reminders.
  Future<NotificationPermissionStatus> requestPermissionsAndSync({
    bool requestExactAlarms = true,
  }) async {
    final service = ref.read(localNotificationServiceProvider);
    if (!service.isMobileSupported) {
      return const NotificationPermissionStatus(
        supported: false,
        notificationsGranted: false,
        exactAlarmsGranted: false,
      );
    }

    await service.requestPermissions(requestExactAlarms: requestExactAlarms);
    if (!ref.mounted) return service.getPermissionStatus();

    if (ref.read(authProvider).value?.id != null) {
      final timeFormat =
          ref.read(settingsProvider).value?.timeFormat ?? 'system';
      await _syncFromBackend(timeFormat: timeFormat);
    }

    final status = await service.getPermissionStatus();
    if (ref.mounted) {
      state = AsyncData(status);
    }
    return status;
  }

  /// Opens OS notification settings for the app.
  Future<void> openSystemSettings() async {
    final service = ref.read(localNotificationServiceProvider);
    if (!service.isMobileSupported) return;
    await service.openSystemNotificationSettings();
  }

  /// Sends an immediate test notification on mobile.
  Future<void> sendTestNotification() async {
    final service = ref.read(localNotificationServiceProvider);
    if (!service.isMobileSupported) return;
    await service.showTestNotification();
    if (ref.mounted) {
      state = AsyncData(await service.getPermissionStatus());
    }
  }

  Future<void> _syncFromBackend({required String timeFormat}) async {
    final service = ref.read(localNotificationServiceProvider);
    final cycle = service.beginSyncCycle();
    final now = DateTime.now();

    final eventsFuture = ref.read(getEventsUseCaseProvider)(
      GetEventsParams(
        from: now.startOfDay,
        to: now.startOfDay.add(const Duration(days: 30)).endOfDay,
        completed: false,
      ),
    );
    final habitsFuture = ref.read(getHabitsUseCaseProvider)(
      GetHabitsParams(
        date: now.startOfDay,
        includeArchived: false,
      ),
    );
    final countdownsFuture =
        ref.read(getCountdownsUseCaseProvider)(const GetCountdownsParams());

    final eventsRes = await eventsFuture;
    final habitsRes = await habitsFuture;
    final countdownsRes = await countdownsFuture;

    if (!ref.mounted || !service.isLatestSyncCycle(cycle)) return;

    var hasFailure = false;
    final events = eventsRes.fold(
      (_) {
        hasFailure = true;
        return const <EventEntity>[];
      },
      (items) => items,
    );

    final habits = habitsRes.fold(
      (_) {
        hasFailure = true;
        return const <HabitEntity>[];
      },
      (items) => items,
    );

    final countdowns = countdownsRes.fold(
      (_) {
        hasFailure = true;
        return const <CountdownEntity>[];
      },
      (items) => items,
    );

    // Keep existing scheduled local notifications intact on transient errors.
    if (hasFailure) return;

    final system24h =
        WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat;
    final use24h = switch (timeFormat) {
      '24h' => true,
      '12h' => false,
      _ => system24h,
    };

    final schedule = _calculator.buildSchedule(
      now: DateTime.now(),
      events: events,
      habits: habits,
      countdowns: countdowns,
      use24HourTime: use24h,
    );

    await service.syncSchedule(schedule);
  }
}
