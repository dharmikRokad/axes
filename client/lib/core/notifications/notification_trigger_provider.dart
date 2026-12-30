import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/notifications/local_notification_service.dart';
import 'package:axes_client/injection_container.dart';

part 'notification_trigger_provider.g.dart';

/// Exposes the registered [LocalNotificationService], falling back cleanly to a
/// no-op instance in isolated unit/widget test containers.
@Riverpod(keepAlive: true)
LocalNotificationService localNotificationService(Ref ref) {
  if (sl.isRegistered<LocalNotificationService>()) {
    return sl<LocalNotificationService>();
  }
  return NoopLocalNotificationService();
}

/// Monotonic trigger bumped whenever events, tasks, habits, or countdowns change.
@Riverpod(keepAlive: true)
class NotificationSyncTrigger extends _$NotificationSyncTrigger {
  @override
  int build() => 0;

  void bump() => state++;
}
