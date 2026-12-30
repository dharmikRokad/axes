// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_trigger_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Exposes the registered [LocalNotificationService], falling back cleanly to a
/// no-op instance in isolated unit/widget test containers.

@ProviderFor(localNotificationService)
final localNotificationServiceProvider = LocalNotificationServiceProvider._();

/// Exposes the registered [LocalNotificationService], falling back cleanly to a
/// no-op instance in isolated unit/widget test containers.

final class LocalNotificationServiceProvider
    extends
        $FunctionalProvider<
          LocalNotificationService,
          LocalNotificationService,
          LocalNotificationService
        >
    with $Provider<LocalNotificationService> {
  /// Exposes the registered [LocalNotificationService], falling back cleanly to a
  /// no-op instance in isolated unit/widget test containers.
  LocalNotificationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localNotificationServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localNotificationServiceHash();

  @$internal
  @override
  $ProviderElement<LocalNotificationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocalNotificationService create(Ref ref) {
    return localNotificationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalNotificationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalNotificationService>(value),
    );
  }
}

String _$localNotificationServiceHash() =>
    r'cc96c621348d1f2265c60972dd9fc799e1a0e836';

/// Monotonic trigger bumped whenever events, tasks, habits, or countdowns change.

@ProviderFor(NotificationSyncTrigger)
final notificationSyncTriggerProvider = NotificationSyncTriggerProvider._();

/// Monotonic trigger bumped whenever events, tasks, habits, or countdowns change.
final class NotificationSyncTriggerProvider
    extends $NotifierProvider<NotificationSyncTrigger, int> {
  /// Monotonic trigger bumped whenever events, tasks, habits, or countdowns change.
  NotificationSyncTriggerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationSyncTriggerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationSyncTriggerHash();

  @$internal
  @override
  NotificationSyncTrigger create() => NotificationSyncTrigger();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$notificationSyncTriggerHash() =>
    r'c3d32465401224087df642842a05b980834f12c0';

/// Monotonic trigger bumped whenever events, tasks, habits, or countdowns change.

abstract class _$NotificationSyncTrigger extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
