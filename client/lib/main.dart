import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:axes_client/core/network/dio_client.dart';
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    sl<DioClient>().onSessionExpired = () {
      if (mounted) {
        ref.read(authProvider.notifier).expireSession();
      }
    };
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
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
