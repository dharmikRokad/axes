import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/core/widgets/cosmic_backdrop.dart';
import 'package:axes_client/features/auth/presentation/pages/login_page.dart';
import 'package:axes_client/features/auth/presentation/pages/register_page.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/calendar/presentation/pages/calendar_page.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/presentation/pages/countdown_editor_page.dart';
import 'package:axes_client/features/countdowns/presentation/pages/countdowns_page.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/presentation/pages/habit_detail_page.dart';
import 'package:axes_client/features/habits/presentation/pages/habit_editor_page.dart';
import 'package:axes_client/features/habits/presentation/pages/habits_page.dart';
import 'package:axes_client/features/lists/presentation/pages/list_detail_page.dart';
import 'package:axes_client/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:axes_client/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:axes_client/features/settings/presentation/pages/appearance_settings_page.dart';
import 'package:axes_client/features/settings/presentation/pages/date_time_settings_page.dart';
import 'package:axes_client/features/settings/presentation/pages/settings_page.dart';
import 'package:axes_client/features/shell/presentation/pages/app_shell_page.dart';
import 'package:axes_client/features/today/presentation/pages/today_page.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

/// Provides the single application [GoRouter] configured with auth guards.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final authRefresh = ValueNotifier<int>(0);
  ref.listen(authProvider.select((s) => s.value?.id), (_, _) {
    authRefresh.value++;
  });
  ref.listen(authProvider.select((s) => s.isLoading), (_, _) {
    authRefresh.value++;
  });
  ref.listen(onboardingProvider.select((s) => s.value), (_, _) {
    authRefresh.value++;
  });
  ref.listen(onboardingProvider.select((s) => s.isLoading), (_, _) {
    authRefresh.value++;
  });
  ref.onDispose(authRefresh.dispose);

  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/boot',
    refreshListenable: authRefresh,
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      final onboardingState = ref.read(onboardingProvider);
      final isBootLoading = (authState.isLoading && !authState.hasValue) ||
          (onboardingState.isLoading && !onboardingState.hasValue);
      final location = state.uri.path;

      if (isBootLoading) {
        return location == '/boot' ? null : '/boot';
      }

      final isAuthenticated = authState.value != null;
      final hasSeenOnboarding = onboardingState.value ?? false;
      final isAuthRoute = location == '/login' || location == '/register';

      if (!isAuthenticated) {
        if (!hasSeenOnboarding && location != '/onboarding') {
          return '/onboarding';
        }
        if (hasSeenOnboarding && !isAuthRoute && location != '/onboarding') {
          return '/login';
        }
        return null;
      }
      if (isAuthRoute ||
          location == '/onboarding' ||
          location == '/boot' ||
          location == '/') {
        return '/today';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/boot',
        builder: (_, _) => const _BootSplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, _) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (_, _) => const RegisterPage(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (_, _, child) => AppShellPage(child: child),
        routes: [
          GoRoute(
            path: '/today',
            builder: (_, _) => const TodayPage(),
          ),
          GoRoute(
            path: '/calendar',
            builder: (_, _) => const CalendarPage(),
          ),
          GoRoute(
            path: '/habits',
            builder: (_, _) => const HabitsPage(),
          ),
          GoRoute(
            path: '/countdowns',
            builder: (_, _) => const CountdownsPage(),
          ),
          GoRoute(
            path: '/lists/:id',
            builder: (_, state) =>
                ListDetailPage(listId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/settings',
            builder: (_, _) => const SettingsPage(),
          ),
        ],
      ),
      GoRoute(
        path: '/habits/new',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            HabitEditorPage(existing: state.extra as HabitEntity?),
      ),
      GoRoute(
        path: '/habits/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            HabitDetailPage(habitId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/countdowns/new',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) {
          final rawType = state.uri.queryParameters['type'];
          final initialType = CountdownType.values.firstWhere(
            (t) => t.name == rawType,
            orElse: () => CountdownType.countdown,
          );
          return CountdownEditorPage(initialType: initialType);
        },
      ),
      GoRoute(
        path: '/countdowns/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) => CountdownEditorPage(
          countdownId: state.pathParameters['id'],
          prefetched: state.extra as CountdownEntity?,
        ),
      ),
      GoRoute(
        path: '/settings/appearance',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const AppearanceSettingsPage(),
      ),
      GoRoute(
        path: '/settings/datetime',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const DateTimeSettingsPage(),
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
}

class _BootSplashPage extends StatelessWidget {
  const _BootSplashPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: CosmicBackdrop(
        ambient: true,
        child: AxesLoadingView(),
      ),
    );
  }
}
