import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import 'package:axes_client/core/notifications/scheduled_reminder_spec.dart';

/// Current notification authorization status on the active platform.
class NotificationPermissionStatus {
  const NotificationPermissionStatus({
    required this.supported,
    required this.notificationsGranted,
    required this.exactAlarmsGranted,
  });

  final bool supported;
  final bool notificationsGranted;
  final bool exactAlarmsGranted;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is NotificationPermissionStatus &&
            other.supported == supported &&
            other.notificationsGranted == notificationsGranted &&
            other.exactAlarmsGranted == exactAlarmsGranted;
  }

  @override
  int get hashCode =>
      Object.hash(supported, notificationsGranted, exactAlarmsGranted);
}

/// Platform-abstracted service managing local notification reminders.
/// Implementations must safely no-op on unsupported platforms (Web/Desktop).
abstract interface class LocalNotificationService {
  bool get isMobileSupported;

  Future<void> initialize({void Function(String payload)? onTap});

  void setTapHandler(void Function(String payload) onTap);

  Future<NotificationPermissionStatus> getPermissionStatus();

  Future<bool> requestPermissions({bool requestExactAlarms = true});

  Future<void> ensureRequestedOnce();

  Future<bool> openSystemNotificationSettings();

  Future<void> syncSchedule(List<ScheduledReminderSpec> specs);

  Future<void> cancelAll();

  Future<void> showTestNotification();

  int beginSyncCycle();

  bool isLatestSyncCycle(int cycle);
}

/// No-op implementation used on unsupported platforms or uninitialized test scopes.
class NoopLocalNotificationService implements LocalNotificationService {
  int _syncCycle = 0;

  @override
  bool get isMobileSupported => false;

  @override
  int beginSyncCycle() => ++_syncCycle;

  @override
  bool isLatestSyncCycle(int cycle) => cycle == _syncCycle;

  @override
  Future<void> cancelAll() async {}

  @override
  Future<void> ensureRequestedOnce() async {}

  @override
  Future<NotificationPermissionStatus> getPermissionStatus() async {
    return const NotificationPermissionStatus(
      supported: false,
      notificationsGranted: false,
      exactAlarmsGranted: false,
    );
  }

  @override
  Future<void> initialize({void Function(String payload)? onTap}) async {}

  @override
  Future<bool> openSystemNotificationSettings() async => false;

  @override
  Future<bool> requestPermissions({bool requestExactAlarms = true}) async =>
      false;

  @override
  void setTapHandler(void Function(String payload) onTap) {}

  @override
  Future<void> showTestNotification() async {}

  @override
  Future<void> syncSchedule(List<ScheduledReminderSpec> specs) async {}
}

/// Mobile-only (Android & iOS) implementation backed by
/// [FlutterLocalNotificationsPlugin]. No-ops safely on Web and Desktop.
class MobileLocalNotificationService implements LocalNotificationService {
  MobileLocalNotificationService({
    FlutterLocalNotificationsPlugin? plugin,
    FlutterSecureStorage? storage,
  })  : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
        _storage = storage ?? const FlutterSecureStorage();

  static const String _promptedStorageKey = 'axes.notifications.prompted_v1';
  static const String _standardChannelId = 'axes_reminders_standard';
  static const String _standardChannelName = 'Reminders';
  static const String _urgentChannelId = 'axes_reminders_urgent';
  static const String _urgentChannelName = 'Priority & Persistent Reminders';
  static const int _testNotificationId = 900001;

  final FlutterLocalNotificationsPlugin _plugin;
  final FlutterSecureStorage _storage;

  bool _initialized = false;
  bool _timezoneInitialized = false;
  bool _promptedInMemory = false;
  int _syncCycle = 0;
  String? _pendingLaunchPayload;
  void Function(String payload)? _onTap;
  Future<void> _serialQueue = Future<void>.value();

  @override
  bool get isMobileSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  int beginSyncCycle() => ++_syncCycle;

  @override
  bool isLatestSyncCycle(int cycle) => cycle == _syncCycle;

  @override
  void setTapHandler(void Function(String payload) onTap) {
    _onTap = onTap;
    final pending = _pendingLaunchPayload;
    if (pending != null && pending.isNotEmpty) {
      _pendingLaunchPayload = null;
      scheduleMicrotask(() => _onTap?.call(pending));
    }
  }

  @override
  Future<void> initialize({void Function(String payload)? onTap}) async {
    if (onTap != null) {
      _onTap = onTap;
    }
    if (!isMobileSupported) return;

    if (_initialized) {
      final pending = _pendingLaunchPayload;
      if (pending != null && pending.isNotEmpty && _onTap != null) {
        _pendingLaunchPayload = null;
        scheduleMicrotask(() => _onTap?.call(pending));
      }
      return;
    }

    await _ensureTimezonesInitialized();

    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestSoundPermission: false,
        requestBadgePermission: false,
        defaultPresentAlert: true,
        defaultPresentSound: true,
        defaultPresentBadge: true,
        defaultPresentBanner: true,
        defaultPresentList: true,
      ),
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload != null && payload.isNotEmpty) {
          _emitTap(payload);
        }
      },
    );

    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    final launchPayload = launchDetails?.notificationResponse?.payload;
    if ((launchDetails?.didNotificationLaunchApp ?? false) &&
        launchPayload != null &&
        launchPayload.isNotEmpty) {
      _emitTap(launchPayload);
    }

    _initialized = true;
  }

  @override
  Future<NotificationPermissionStatus> getPermissionStatus() async {
    if (!isMobileSupported) {
      return const NotificationPermissionStatus(
        supported: false,
        notificationsGranted: false,
        exactAlarmsGranted: false,
      );
    }

    await initialize();

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final enabled = await androidPlugin?.areNotificationsEnabled() ?? true;
      final exact =
          await androidPlugin?.canScheduleExactNotifications() ?? false;
      return NotificationPermissionStatus(
        supported: true,
        notificationsGranted: enabled,
        exactAlarmsGranted: exact,
      );
    }

    final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    final options = await iosPlugin?.checkPermissions();
    final enabled = options?.isEnabled ?? false;
    return NotificationPermissionStatus(
      supported: true,
      notificationsGranted: enabled,
      exactAlarmsGranted: enabled,
    );
  }

  @override
  Future<bool> requestPermissions({bool requestExactAlarms = true}) async {
    if (!isMobileSupported) return false;
    await initialize();

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final granted =
          await androidPlugin?.requestNotificationsPermission() ?? true;
      if (granted && requestExactAlarms) {
        final canExact =
            await androidPlugin?.canScheduleExactNotifications() ?? true;
        if (!canExact) {
          await androidPlugin?.requestExactAlarmsPermission();
        }
      }
      final status = await getPermissionStatus();
      return status.notificationsGranted;
    }

    final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    return await iosPlugin?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        ) ??
        false;
  }

  @override
  Future<void> ensureRequestedOnce() async {
    if (!isMobileSupported || _promptedInMemory) return;

    try {
      final alreadyPrompted = await _storage.read(key: _promptedStorageKey);
      if (alreadyPrompted == 'true') {
        _promptedInMemory = true;
        return;
      }
    } catch (_) {
      // Ignore secure-storage failures on constrained environments.
    }

    _promptedInMemory = true;
    try {
      await _storage.write(key: _promptedStorageKey, value: 'true');
    } catch (_) {}

    final status = await getPermissionStatus();
    if (!status.notificationsGranted) {
      await requestPermissions(requestExactAlarms: false);
    }
  }

  @override
  Future<bool> openSystemNotificationSettings() async {
    if (!isMobileSupported) return false;
    await initialize();

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      return await androidPlugin?.openAppNotificationSettings() ?? false;
    }

    final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    return await iosPlugin?.openAppNotificationSettings() ?? false;
  }

  @override
  Future<void> syncSchedule(List<ScheduledReminderSpec> specs) {
    return _runSerialized(() async {
      if (!isMobileSupported) return;
      await initialize();
      await _ensureTimezonesInitialized();

      final pending = await _plugin.pendingNotificationRequests();
      final now = DateTime.now();
      final futureSpecs = specs.where((s) => s.triggerAt.isAfter(now)).toList();
      final targetIds = {for (final s in futureSpecs) s.id};

      for (final existing in pending) {
        if (!targetIds.contains(existing.id)) {
          await _plugin.cancel(id: existing.id);
        }
      }

      var scheduleMode = AndroidScheduleMode.inexactAllowWhileIdle;
      if (defaultTargetPlatform == TargetPlatform.android) {
        final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        final canExact =
            await androidPlugin?.canScheduleExactNotifications() ?? false;
        if (canExact) {
          scheduleMode = AndroidScheduleMode.exactAllowWhileIdle;
        }
      }

      for (final spec in futureSpecs) {
        final tzTrigger = tz.TZDateTime.from(spec.triggerAt, tz.local);
        if (!tzTrigger.isAfter(tz.TZDateTime.now(tz.local))) continue;

        final details = _detailsForSpec(spec);
        try {
          await _plugin.zonedSchedule(
            id: spec.id,
            title: spec.title,
            body: spec.body,
            scheduledDate: tzTrigger,
            notificationDetails: details,
            androidScheduleMode: scheduleMode,
            payload: spec.payload,
          );
        } catch (_) {
          if (defaultTargetPlatform == TargetPlatform.android &&
              scheduleMode != AndroidScheduleMode.inexactAllowWhileIdle) {
            scheduleMode = AndroidScheduleMode.inexactAllowWhileIdle;
            await _plugin.zonedSchedule(
              id: spec.id,
              title: spec.title,
              body: spec.body,
              scheduledDate: tzTrigger,
              notificationDetails: details,
              androidScheduleMode: scheduleMode,
              payload: spec.payload,
            );
          }
        }
      }
    });
  }

  @override
  Future<void> cancelAll() {
    beginSyncCycle();
    return _runSerialized(() async {
      if (!isMobileSupported) return;
      await initialize();
      await _plugin.cancelAll();
    });
  }

  @override
  Future<void> showTestNotification() async {
    if (!isMobileSupported) return;
    await initialize();
    await requestPermissions(requestExactAlarms: false);

    const body = 'Mobile local reminders are configured and ready.';
    final details = _detailsForValues(
      kind: ReminderEntityKind.event,
      body: body,
      highUrgency: false,
    );
    await _plugin.show(
      id: _testNotificationId,
      title: 'Axes Reminders Active',
      body: body,
      notificationDetails: details,
      payload: '/today',
    );
  }

  Future<void> _ensureTimezonesInitialized() async {
    if (_timezoneInitialized) return;
    tz_data.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      // Keep default tz.local when platform timezone lookup is unavailable.
    }
    _timezoneInitialized = true;
  }

  void _emitTap(String payload) {
    final handler = _onTap;
    if (handler != null) {
      handler(payload);
    } else {
      _pendingLaunchPayload = payload;
    }
  }

  NotificationDetails _detailsForSpec(ScheduledReminderSpec spec) {
    return _detailsForValues(
      kind: spec.kind,
      body: spec.body,
      highUrgency: spec.highUrgency,
    );
  }

  NotificationDetails _detailsForValues({
    required ReminderEntityKind kind,
    required String body,
    required bool highUrgency,
  }) {
    final isUrgent = highUrgency;
    return NotificationDetails(
      android: AndroidNotificationDetails(
        isUrgent ? _urgentChannelId : _standardChannelId,
        isUrgent ? _urgentChannelName : _standardChannelName,
        channelDescription: isUrgent
            ? 'High-priority events and persistent habit or countdown reminders'
            : 'Scheduled reminders for events, tasks, habits, and countdowns',
        importance: isUrgent ? Importance.max : Importance.high,
        priority: isUrgent ? Priority.max : Priority.high,
        category: AndroidNotificationCategory.reminder,
        styleInformation: BigTextStyleInformation(body),
        subText: _kindLabel(kind),
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        presentBanner: true,
        presentList: true,
        threadIdentifier: kind.name,
        interruptionLevel: InterruptionLevel.active,
      ),
    );
  }

  String _kindLabel(ReminderEntityKind kind) {
    return switch (kind) {
      ReminderEntityKind.event => 'Event',
      ReminderEntityKind.task => 'Task',
      ReminderEntityKind.habit => 'Habit',
      ReminderEntityKind.countdown => 'Countdown',
    };
  }

  Future<void> _runSerialized(Future<void> Function() action) {
    final next = _serialQueue.then((_) => action());
    _serialQueue = next.catchError((Object _, StackTrace _) {});
    return next;
  }
}
