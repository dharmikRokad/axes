import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:axes_client/core/network/dio_client.dart';
import 'package:axes_client/core/router/app_router.dart';
import 'package:axes_client/core/theme/app_theme.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:axes_client/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();

  runApp(const ProviderScope(child: AxesApp()));
}

/// Root widget driving Material 3 themes, text scaling, session expiry hooks,
/// and declarative GoRouter navigation.
class AxesApp extends ConsumerStatefulWidget {
  const AxesApp({super.key});

  @override
  ConsumerState<AxesApp> createState() => _AxesAppState();
}

class _AxesAppState extends ConsumerState<AxesApp> {
  @override
  void initState() {
    super.initState();
    sl<DioClient>().onSessionExpired = () {
      if (mounted) {
        ref.read(authProvider.notifier).expireSession();
      }
    };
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
