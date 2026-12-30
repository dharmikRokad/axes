import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:axes_client/core/network/dio_client.dart';
import 'package:axes_client/core/notifications/local_notification_service.dart';
import 'package:axes_client/core/notifications/notification_sync_provider.dart';
import 'package:axes_client/core/router/app_router.dart';
import 'package:axes_client/core/theme/app_theme.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:axes_client/injection_container.dart';

/// Determines preferred orientations for the current platform and viewport.
/// Returns portrait-only modes on mobile handsets (`shortestSide < 600` on
/// Android/iOS), all orientations on tablets, or `null` when desktop/web
/// orientation management should remain untouched.
List<DeviceOrientation>? resolvePreferredOrientations({
  required bool isWeb,
  required TargetPlatform platform,
  required double shortestLogicalSide,
}) {
  if (isWeb) return null;
  final isHandheldOs =
      platform == TargetPlatform.android || platform == TargetPlatform.iOS;
  if (!isHandheldOs || shortestLogicalSide <= 0) return null;
  if (shortestLogicalSide < 600) {
    return const [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ];
  }
  return DeviceOrientation.values;
}

({List<DeviceOrientation> orientations, bool isPortraitLocked})?
_resolveOrientationForPrimaryView() {
  if (kIsWeb) return null;
  final views = WidgetsBinding.instance.platformDispatcher.views;
  if (views.isEmpty) return null;
  final view = views.first;
  if (view.devicePixelRatio <= 0 || view.physicalSize.isEmpty) return null;

  final shortestLogicalSide =
      view.physicalSize.shortestSide / view.devicePixelRatio;
  final orientations = resolvePreferredOrientations(
    isWeb: kIsWeb,
    platform: defaultTargetPlatform,
    shortestLogicalSide: shortestLogicalSide,
  );
  if (orientations == null) return null;
  return (
    orientations: orientations,
    isPortraitLocked: shortestLogicalSide < 600,
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final resolved = _resolveOrientationForPrimaryView();
  if (resolved != null) {
    await SystemChrome.setPreferredOrientations(resolved.orientations);
  }
  await initDependencies();
  if (!sl.isRegistered<LocalNotificationService>()) {
    sl.registerLazySingleton<LocalNotificationService>(
      () => MobileLocalNotificationService(),
    );
  }
  await sl<LocalNotificationService>().initialize();

  runApp(const ProviderScope(child: AxesApp()));
}

/// Root widget driving Material 3 themes, responsive portrait locking on mobile,
/// text scaling, session expiry hooks, and declarative GoRouter navigation.
class AxesApp extends ConsumerStatefulWidget {
  const AxesApp({super.key});

  @override
  ConsumerState<AxesApp> createState() => _AxesAppState();
}

class _AxesAppState extends ConsumerState<AxesApp> with WidgetsBindingObserver {
  bool? _lastMobilePortraitLock;
  String? _pendingNotificationRoute;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    sl<DioClient>().onSessionExpired = () {
      if (mounted) {
        ref.read(authProvider.notifier).expireSession();
      }
    };
    if (sl.isRegistered<LocalNotificationService>()) {
      sl<LocalNotificationService>().setTapHandler(_handleNotificationTap);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _applyOrientationLockIfNeeded();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    _applyOrientationLockIfNeeded();
  }

  void _applyOrientationLockIfNeeded() {
    final resolved = _resolveOrientationForPrimaryView();
    if (resolved == null ||
        _lastMobilePortraitLock == resolved.isPortraitLocked) {
      return;
    }
    _lastMobilePortraitLock = resolved.isPortraitLocked;
    SystemChrome.setPreferredOrientations(resolved.orientations);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed && mounted) {
      unawaited(ref.read(notificationSyncProvider.notifier).syncFromServer());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _handleNotificationTap(String payload) {
    if (!mounted) return;
    _pendingNotificationRoute = _normalizeNotificationRoute(payload);
    _flushPendingNotificationRoute();
  }

  void _flushPendingNotificationRoute() {
    final route = _pendingNotificationRoute;
    if (!mounted || route == null) return;

    final authState = ref.read(authProvider);
    if (authState.isLoading || !authState.hasValue) return;

    _pendingNotificationRoute = null;
    if (authState.value != null) {
      ref.read(appRouterProvider).go(route);
    }
  }

  String _normalizeNotificationRoute(String raw) {
    final trimmed = raw.trim();
    if (trimmed == '/today' ||
        trimmed == '/calendar' ||
        trimmed == '/habits' ||
        trimmed == '/countdowns') {
      return trimmed;
    }
    final habitMatch = RegExp(r'^/habits/[A-Za-z0-9_-]+$');
    if (habitMatch.hasMatch(trimmed)) return trimmed;
    final countdownMatch = RegExp(r'^/countdowns/[A-Za-z0-9_-]+$');
    if (countdownMatch.hasMatch(trimmed)) return trimmed;
    return '/today';
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(notificationSyncProvider, (_, _) {});
    ref.listen(authProvider, (_, next) {
      if (!next.isLoading) {
        _flushPendingNotificationRoute();
      }
    });

    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );
    final router = ref.watch(appRouterProvider);
    final textScale = AppTheme.textScaleForKey(prefs.fontSize);

    return MaterialApp.router(
      title: 'Axes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(
        brightness: Brightness.light,
        colorSeriesKey: prefs.colorSeries,
      ),
      darkTheme: AppTheme.buildTheme(
        brightness: Brightness.dark,
        colorSeriesKey: prefs.colorSeries,
      ),
      themeMode: AppTheme.parseThemeMode(prefs.themeMode),
      routerConfig: router,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final effectiveScale =
            (mq.textScaler.scale(1.0) * textScale).clamp(0.8, 2.0);
        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.linear(effectiveScale)),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
