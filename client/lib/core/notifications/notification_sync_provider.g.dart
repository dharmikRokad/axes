// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_sync_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Coordinates mobile-only local notification scheduling whenever the
/// authenticated session, preferences, or scheduled entities change.

@ProviderFor(NotificationSyncNotifier)
final notificationSyncProvider = NotificationSyncNotifierProvider._();

/// Coordinates mobile-only local notification scheduling whenever the
/// authenticated session, preferences, or scheduled entities change.
final class NotificationSyncNotifierProvider
    extends
        $AsyncNotifierProvider<
          NotificationSyncNotifier,
          NotificationPermissionStatus
        > {
  /// Coordinates mobile-only local notification scheduling whenever the
  /// authenticated session, preferences, or scheduled entities change.
  NotificationSyncNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationSyncNotifierHash();

  @$internal
  @override
  NotificationSyncNotifier create() => NotificationSyncNotifier();
}

String _$notificationSyncNotifierHash() =>
    r'14d15c2eb511fe81d788c41b5d25a5c976994975';

/// Coordinates mobile-only local notification scheduling whenever the
/// authenticated session, preferences, or scheduled entities change.

abstract class _$NotificationSyncNotifier
    extends $AsyncNotifier<NotificationPermissionStatus> {
  FutureOr<NotificationPermissionStatus> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<NotificationPermissionStatus>,
              NotificationPermissionStatus
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<NotificationPermissionStatus>,
                NotificationPermissionStatus
              >,
              AsyncValue<NotificationPermissionStatus>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
