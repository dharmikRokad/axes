import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mocktail/mocktail.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/router/app_router.dart';
import 'package:axes_client/core/theme/app_theme.dart';
import 'package:axes_client/core/widgets/axes_completion_spinner.dart';
import 'package:axes_client/core/widgets/axes_snackbar.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/main.dart' as app_main;
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/domain/usecases/auth_usecases.dart';
import 'package:axes_client/features/auth/presentation/pages/login_page.dart';
import 'package:axes_client/features/auth/presentation/pages/register_page.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:axes_client/features/calendar/domain/usecases/get_calendar_feed_usecase.dart';
import 'package:axes_client/features/calendar/presentation/pages/calendar_page.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/usecases/countdown_usecases.dart';
import 'package:axes_client/features/countdowns/presentation/pages/countdown_editor_page.dart';
import 'package:axes_client/features/countdowns/presentation/pages/countdowns_page.dart';
import 'package:axes_client/features/countdowns/presentation/providers/countdowns_provider.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';
import 'package:axes_client/features/events/domain/usecases/event_usecases.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/events/presentation/widgets/quick_create_event_sheet.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/pages/habit_detail_page.dart';
import 'package:axes_client/features/habits/presentation/pages/habits_page.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/domain/usecases/list_usecases.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'package:axes_client/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:axes_client/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:axes_client/features/settings/domain/usecases/settings_usecases.dart';
import 'package:axes_client/features/settings/presentation/pages/appearance_settings_page.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:axes_client/features/shell/presentation/pages/app_shell_page.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';
import 'package:axes_client/features/today/domain/repositories/today_repository.dart';
import 'package:axes_client/features/today/domain/usecases/get_today_summary_usecase.dart';
import 'package:axes_client/features/today/presentation/pages/today_page.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';

class _MockGetCurrentUserUseCase extends Mock
    implements GetCurrentUserUseCase {}

class _MockGetCachedPreferencesUseCase extends Mock
    implements GetCachedPreferencesUseCase {}

class _MockGetListsUseCase extends Mock implements GetListsUseCase {}

class _MockGetTodaySummaryUseCase extends Mock
    implements GetTodaySummaryUseCase {}

class _MockGetHabitsUseCase extends Mock implements GetHabitsUseCase {}

class _MockGetCountdownsUseCase extends Mock implements GetCountdownsUseCase {}

class _MockGetCalendarFeedUseCase extends Mock
    implements GetCalendarFeedUseCase {}

class _MockGetOnboardingSeenUseCase extends Mock
    implements GetOnboardingSeenUseCase {}

class _MockCompleteOnboardingUseCase extends Mock
    implements CompleteOnboardingUseCase {}

class _MockUpdateEventUseCase extends Mock implements UpdateEventUseCase {}

class _MockLogHabitUseCase extends Mock implements LogHabitUseCase {}

class _MockGetHabitDetailUseCase extends Mock implements GetHabitDetailUseCase {}

void main() {
  const testUser = UserEntity(
    id: 'u1',
    email: 'test@example.com',
    name: 'Test User',
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(const GetTodayParams());
    registerFallbackValue(const GetHabitsParams());
    registerFallbackValue(const GetCountdownsParams());
    registerFallbackValue(
      GetCalendarFeedParams(
        from: DateTime(2026, 12, 1),
        to: DateTime(2026, 12, 31),
      ),
    );
    registerFallbackValue(const UpdateEventParams(id: 'e1'));
    registerFallbackValue(
      const LogHabitParams(habitId: 'h1', dateKey: '2026-12-30'),
    );
  });

  Widget wrap(Widget child, List<dynamic> overrides) {
    return ProviderScope(
      overrides: overrides.cast(),
      child: MaterialApp(
        theme: AppTheme.buildTheme(
          brightness: Brightness.light,
          colorSeriesKey: 'default',
        ),
        home: child,
      ),
    );
  }

  testWidgets('LoginPage validates empty fields and shows Sign In button', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    when(() => getCurrent(any())).thenAnswer((_) async => right(null));

    await tester.pumpWidget(
      wrap(
        const LoginPage(),
        [getCurrentUserUseCaseProvider.overrideWithValue(getCurrent)],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Axes'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);

    await tester.tap(find.text('Sign In'));
    await tester.pump();
    expect(find.text('Email required'), findsOneWidget);
    expect(find.text('Password required'), findsOneWidget);
  });

  testWidgets('TodayPage renders Overdue with Postpone, Events, Tasks & Habit', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getToday = _MockGetTodaySummaryUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer(
      (_) async => right([
        const CalendarListEntity(
          id: 'l1',
          ownerId: 'u1',
          name: 'Inbox',
          isInbox: true,
        ),
      ]),
    );
    when(() => getToday(any())).thenAnswer(
      (_) async => right(
        TodaySummaryEntity(
          date: '2026-12-29',
          overdue: const [
            EventEntity(
              id: 'o1',
              ownerId: 'u1',
              listId: 'l1',
              title: 'Pay electricity bill',
              type: EventType.task,
            ),
          ],
          events: const [
            EventEntity(
              id: 'e1',
              ownerId: 'u1',
              listId: 'l1',
              title: 'Architecture Review',
              type: EventType.event,
            ),
          ],
          tasks: const [
            EventEntity(
              id: 't1',
              ownerId: 'u1',
              listId: 'l1',
              title: 'Pick up parcel',
              type: EventType.task,
            ),
          ],
          habits: [
            HabitEntity(
              id: 'h1',
              ownerId: 'u1',
              name: 'Morning Run',
              startDate: DateTime(2026, 12, 1),
              currentStreak: 7,
            ),
          ],
          counts: const TodayCountsEntity(
            overdue: 1,
            events: 1,
            tasks: 1,
            habits: 1,
            activeTotal: 4,
          ),
        ),
      ),
    );

    await tester.pumpWidget(
      wrap(
        const TodayPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getTodaySummaryUseCaseProvider.overrideWithValue(getToday),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Postpone'), findsOneWidget);
    expect(find.text('Pay electricity bill'), findsOneWidget);
    expect(find.text('Architecture Review'), findsOneWidget);
    expect(find.text('Pick up parcel'), findsOneWidget);
    expect(find.text('Morning Run'), findsOneWidget);
  });

  testWidgets('HabitsPage displays grouped habits with streak', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getHabits = _MockGetHabitsUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getHabits(any())).thenAnswer(
      (_) async => right([
        HabitEntity(
          id: 'h1',
          ownerId: 'u1',
          name: 'Hydrate',
          section: 'Morning',
          startDate: DateTime(2026, 12, 1),
          currentStreak: 5,
        ),
      ]),
    );

    await tester.pumpWidget(
      wrap(
        const HabitsPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getHabitsUseCaseProvider.overrideWithValue(getHabits),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Morning'), findsOneWidget);
    expect(find.text('Hydrate'), findsOneWidget);
  });

  testWidgets('CountdownsPage displays countdown items and delta badges', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getCountdowns = _MockGetCountdownsUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCountdowns(any())).thenAnswer(
      (_) async => right([
        CountdownEntity(
          id: 'c1',
          ownerId: 'u1',
          name: 'Launch Day',
          targetDate: DateTime(2027, 1, 15),
          daysDelta: 17,
          label: 'Days Left',
        ),
      ]),
    );

    await tester.pumpWidget(
      wrap(
        const CountdownsPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCountdownsUseCaseProvider.overrideWithValue(getCountdowns),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Launch Day'), findsOneWidget);
    expect(find.text('17'), findsOneWidget);
    expect(find.text('Days Left'), findsOneWidget);
  });

  testWidgets('CalendarPage renders Month view with Event & Habit reminder', (
    tester,
  ) async {
    final now = DateTime.now();
    final todayKey =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getFeed = _MockGetCalendarFeedUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer(
      (_) async => right([
        const CalendarListEntity(
          id: 'l1',
          ownerId: 'u1',
          name: 'Work',
        ),
      ]),
    );
    when(() => getFeed(any())).thenAnswer(
      (_) async => right(
        CalendarFeedEntity(
          from: DateTime(now.year, now.month, 1),
          to: DateTime(now.year, now.month + 1, 0),
          events: [
            EventEntity(
              id: 'e1',
              ownerId: 'u1',
              listId: 'l1',
              title: 'Team Sync',
              type: EventType.event,
              startDateTime: DateTime(now.year, now.month, now.day, 10, 0),
              hasTime: true,
            ),
          ],
          habitOccurrences: [
            HabitOccurrenceEntity(
              id: 'ho1',
              habitId: 'h1',
              name: 'Read',
              dateKey: todayKey,
              reminderTime: '08:55',
              allDay: false,
              scheduledDateTime: DateTime(now.year, now.month, now.day, 8, 55),
            ),
          ],
        ),
      ),
    );

    await tester.pumpWidget(
      wrap(
        const CalendarPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Month'), findsOneWidget);
    expect(find.text('Team Sync'), findsOneWidget);
    expect(find.text('Read'), findsOneWidget);
    expect(find.text('Tap to go today'), findsNothing);
    expect(
      find.text('${DateFormat('MMM').format(DateTime(now.year, now.month, 1))} 1'),
      findsOneWidget,
    );
  });

  testWidgets(
      'CalendarPage removes Tap to go today bar and jumps to today on title tap',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final now = DateTime.now();
    final todayMonthTitle = DateFormat('MMM yyyy').format(now);
    final prevMonth = DateTime(now.year, now.month - 1, 1);
    final prevMonthTitle = DateFormat('MMM yyyy').format(prevMonth);

    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getFeed = _MockGetCalendarFeedUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer((_) async => right(const []));
    when(() => getFeed(any())).thenAnswer(
      (_) async => right(
        CalendarFeedEntity(
          from: DateTime(now.year, now.month - 2, 1),
          to: DateTime(now.year, now.month + 2, 0),
          events: [
            EventEntity(
              id: 'e-mobile-1',
              ownerId: 'u1',
              listId: 'l1',
              title: 'Mobile Sync',
              type: EventType.event,
              startDateTime: DateTime(now.year, now.month, now.day, 18, 45),
              hasTime: true,
            ),
            EventEntity(
              id: 'e-mobile-2',
              ownerId: 'u1',
              listId: 'l1',
              title: 'Evening Errand',
              type: EventType.task,
              startDateTime: DateTime(now.year, now.month, now.day, 19, 30),
              hasTime: true,
            ),
          ],
        ),
      ),
    );

    await tester.pumpWidget(
      wrap(
        const CalendarPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(todayMonthTitle), findsOneWidget);

    await tester.tap(find.byTooltip('Previous period'));
    await tester.pumpAndSettle();

    expect(find.text(prevMonthTitle), findsOneWidget);
    expect(find.text('Tap to go today'), findsNothing);

    await tester.tap(find.text(prevMonthTitle));
    await tester.pumpAndSettle();

    expect(find.text(todayMonthTitle), findsOneWidget);
  });

  testWidgets('CountdownEditorPage renders spaced Date row and dropdowns', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const CountdownEditorPage(initialType: CountdownType.birthday),
        const [],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Date'), findsOneWidget);
    expect(find.text('Type'), findsOneWidget);
    expect(find.text('Birthday'), findsOneWidget);
  });

  testWidgets('AppearanceSettingsPage shows only Theme and Display tabs', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    when(() => getCurrent(any())).thenAnswer((_) async => right(null));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));

    await tester.pumpWidget(
      wrap(
        const AppearanceSettingsPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Theme'), findsOneWidget);
    expect(find.text('Display'), findsOneWidget);
    expect(find.text('App Icons'), findsNothing);
  });

  testWidgets('QuickCreateEventSheet formats event times in 24-hour format', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getLists = _MockGetListsUseCase();
    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getLists(any())).thenAnswer(
      (_) async => right([
        const CalendarListEntity(
          id: 'l1',
          ownerId: 'u1',
          name: 'Inbox',
          isInbox: true,
        ),
      ]),
    );

    final editingEvent = EventEntity(
      id: 'ev1',
      ownerId: 'u1',
      listId: 'l1',
      title: 'Visit - Navakar',
      type: EventType.event,
      startDateTime: DateTime(2027, 1, 1, 20, 20),
      endDateTime: DateTime(2027, 1, 1, 22, 0),
      hasTime: true,
    );

    await tester.pumpWidget(
      wrap(
        Scaffold(
          body: QuickCreateEventSheet(editing: editingEvent),
        ),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getListsUseCaseProvider.overrideWithValue(getLists),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('20:20'), findsOneWidget);
    expect(find.text('22:00'), findsOneWidget);
    expect(find.text('8:20 PM'), findsNothing);

    await tester.tap(find.text('20:20'));
    await tester.pumpAndSettle();

    expect(find.text('AM'), findsNothing);
    expect(find.text('PM'), findsNothing);
  });

  testWidgets('AppShellPage renders floating bottom pill bar and quick-add CTA on mobile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getToday = _MockGetTodaySummaryUseCase();
    final getFeed = _MockGetCalendarFeedUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer((_) async => right(const []));
    when(() => getToday(any())).thenAnswer(
      (_) async => right(const TodaySummaryEntity(date: '2026-12-29')),
    );
    when(() => getFeed(any())).thenAnswer(
      (_) async => right(
        CalendarFeedEntity(
          from: DateTime(2026, 12, 1),
          to: DateTime(2026, 12, 31),
        ),
      ),
    );

    final router = GoRouter(
      initialLocation: '/today',
      routes: [
        ShellRoute(
          builder: (_, _, child) => AppShellPage(child: child),
          routes: [
            GoRoute(path: '/today', builder: (_, _) => const TodayPage()),
            GoRoute(path: '/calendar', builder: (_, _) => const CalendarPage()),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getTodaySummaryUseCaseProvider.overrideWithValue(getToday),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
        ],
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            brightness: Brightness.light,
            colorSeriesKey: 'default',
          ),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.byTooltip('Quick Add'), findsOneWidget);
    expect(find.byIcon(Icons.calendar_month_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.calendar_month_outlined));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Schedule Event'), findsOneWidget);
  });

  test('resolvePreferredOrientations restricts mobile handsets to portrait only', () {
    expect(
      app_main.resolvePreferredOrientations(
        isWeb: false,
        platform: TargetPlatform.android,
        shortestLogicalSide: 390,
      ),
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
    );
    expect(
      app_main.resolvePreferredOrientations(
        isWeb: false,
        platform: TargetPlatform.iOS,
        shortestLogicalSide: 414,
      ),
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
    );
    expect(
      app_main.resolvePreferredOrientations(
        isWeb: false,
        platform: TargetPlatform.android,
        shortestLogicalSide: 768,
      ),
      DeviceOrientation.values,
    );
    expect(
      app_main.resolvePreferredOrientations(
        isWeb: false,
        platform: TargetPlatform.windows,
        shortestLogicalSide: 390,
      ),
      isNull,
    );
  });

  testWidgets('AppShellPage renders floating pill rail and quick-add CTA on wide/web', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getToday = _MockGetTodaySummaryUseCase();
    final getFeed = _MockGetCalendarFeedUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer((_) async => right(const []));
    when(() => getToday(any())).thenAnswer(
      (_) async => right(const TodaySummaryEntity(date: '2026-12-29')),
    );
    when(() => getFeed(any())).thenAnswer(
      (_) async => right(
        CalendarFeedEntity(
          from: DateTime(2026, 12, 1),
          to: DateTime(2026, 12, 31),
        ),
      ),
    );

    final router = GoRouter(
      initialLocation: '/today',
      routes: [
        ShellRoute(
          builder: (_, _, child) => AppShellPage(child: child),
          routes: [
            GoRoute(path: '/today', builder: (_, _) => const TodayPage()),
            GoRoute(path: '/calendar', builder: (_, _) => const CalendarPage()),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getTodaySummaryUseCaseProvider.overrideWithValue(getToday),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
        ],
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            brightness: Brightness.light,
            colorSeriesKey: 'default',
          ),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip('Collapse Lists'), findsOneWidget);
    expect(find.byTooltip('Quick Add'), findsOneWidget);
    expect(find.byTooltip('Dark mode'), findsNothing);
    expect(find.byTooltip('Light mode'), findsNothing);
    expect(find.byType(FloatingActionButton), findsNothing);

    await tester.tap(find.byIcon(Icons.calendar_month_outlined));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Schedule Event'), findsOneWidget);
  });

  testWidgets('OnboardingPage advances across 3 slides and finishes to Login', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final getCurrent = _MockGetCurrentUserUseCase();
    final getSeen = _MockGetOnboardingSeenUseCase();
    final complete = _MockCompleteOnboardingUseCase();
    when(() => getCurrent(any())).thenAnswer((_) async => right(null));
    when(() => getSeen(any())).thenAnswer((_) async => right(false));
    when(() => complete(any())).thenAnswer((_) async => right(unit));

    final router = GoRouter(
      initialLocation: '/onboarding',
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (_, _) => const OnboardingPage(),
        ),
        GoRoute(
          path: '/login',
          builder: (_, _) => const LoginPage(),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getOnboardingSeenUseCaseProvider.overrideWithValue(getSeen),
          completeOnboardingUseCaseProvider.overrideWithValue(complete),
        ],
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            brightness: Brightness.light,
            colorSeriesKey: 'default',
          ),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PLAN EVERY DAY'), findsOneWidget);
    expect(find.text('GET STARTED'), findsOneWidget);

    await tester.tap(find.text('GET STARTED'));
    await tester.pumpAndSettle();
    expect(find.text('BUILD CONSISTENCY'), findsOneWidget);
    expect(find.text('NEXT'), findsOneWidget);

    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();
    expect(find.text('COUNT EVERY MILESTONE'), findsOneWidget);
    expect(find.text('CONTINUE'), findsOneWidget);

    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();

    verify(() => complete(any())).called(1);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('OnboardingPage skip button completes onboarding and navigates to Login', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getSeen = _MockGetOnboardingSeenUseCase();
    final complete = _MockCompleteOnboardingUseCase();
    when(() => getCurrent(any())).thenAnswer((_) async => right(null));
    when(() => getSeen(any())).thenAnswer((_) async => right(false));
    when(() => complete(any())).thenAnswer((_) async => right(unit));

    final router = GoRouter(
      initialLocation: '/onboarding',
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (_, _) => const OnboardingPage(),
        ),
        GoRoute(
          path: '/login',
          builder: (_, _) => const LoginPage(),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getOnboardingSeenUseCaseProvider.overrideWithValue(getSeen),
          completeOnboardingUseCaseProvider.overrideWithValue(complete),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Skip onboarding'));
    await tester.pumpAndSettle();

    verify(() => complete(any())).called(1);
    expect(find.text('Axes'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('appRouter routes fresh unauthenticated user to /onboarding and returning user to /login', (
    tester,
  ) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getSeen = _MockGetOnboardingSeenUseCase();
    when(() => getCurrent(any())).thenAnswer((_) async => right(null));
    when(() => getSeen(any())).thenAnswer((_) async => right(false));

    await tester.pumpWidget(
      ProviderScope(
        key: const ValueKey('fresh-user-scope'),
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getOnboardingSeenUseCaseProvider.overrideWithValue(getSeen),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            final router = ref.watch(appRouterProvider);
            return MaterialApp.router(routerConfig: router);
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('PLAN EVERY DAY'), findsOneWidget);

    when(() => getSeen(any())).thenAnswer((_) async => right(true));
    await tester.pumpWidget(
      ProviderScope(
        key: const ValueKey('returning-user-scope'),
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getOnboardingSeenUseCaseProvider.overrideWithValue(getSeen),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            final router = ref.watch(appRouterProvider);
            return MaterialApp.router(routerConfig: router);
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('RegisterPage renders glass auth UI and validates inputs', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final getCurrent = _MockGetCurrentUserUseCase();
    when(() => getCurrent(any())).thenAnswer((_) async => right(null));

    await tester.pumpWidget(
      wrap(
        const RegisterPage(),
        [getCurrentUserUseCaseProvider.overrideWithValue(getCurrent)],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);

    await tester.tap(find.text('Sign Up'));
    await tester.pump();
    expect(find.text('Email required'), findsOneWidget);
    expect(find.text('Minimum 6 characters required'), findsOneWidget);
  });

  testWidgets('AxesSnackBar renders floating glass toast with action and dismiss', (
    tester,
  ) async {
    var actionTapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(
          brightness: Brightness.dark,
          colorSeriesKey: 'default',
        ),
        home: Scaffold(
          body: Builder(
            builder: (ctx) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FilledButton(
                    onPressed: () => AxesSnackBar.show(
                      ctx,
                      title: 'Synced',
                      message: 'Overdue items moved to Today',
                      tone: AxesSnackBarTone.success,
                      actionLabel: 'Undo',
                      onAction: () => actionTapped = true,
                    ),
                    child: const Text('Show Toast'),
                  ),
                  FilledButton(
                    onPressed: () =>
                        AxesSnackBar.error(ctx, 'Connection timed out'),
                    child: const Text('Show Error'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Toast'));
    await tester.pumpAndSettle();

    expect(find.text('Synced'), findsOneWidget);
    expect(find.text('Overdue items moved to Today'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(actionTapped, isTrue);

    await tester.tap(find.text('Show Error'));
    await tester.pumpAndSettle();
    expect(find.text('Connection timed out'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);

    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pumpAndSettle();
    expect(find.text('Connection timed out'), findsNothing);
  });

  testWidgets(
      'Calendar day sheet reactively updates Task and Habit check state in place',
      (tester) async {
    final now = DateTime.now();
    final todayKey =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getFeed = _MockGetCalendarFeedUseCase();
    final getHabits = _MockGetHabitsUseCase();
    final updateEvent = _MockUpdateEventUseCase();
    final logHabit = _MockLogHabitUseCase();

    var taskCompleted = false;
    var habitCompleted = false;

    final taskItem = EventEntity(
      id: 't1',
      ownerId: 'u1',
      listId: 'l1',
      title: 'Pick up parcel',
      type: EventType.task,
      startDateTime: DateTime(now.year, now.month, now.day, 14, 0),
      hasTime: true,
    );
    final habitOcc = HabitOccurrenceEntity(
      id: 'ho1',
      habitId: 'h1',
      name: 'Stretch',
      dateKey: todayKey,
      reminderTime: '08:00',
      allDay: false,
      scheduledDateTime: DateTime(now.year, now.month, now.day, 8, 0),
    );

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer(
      (_) async => right([
        const CalendarListEntity(id: 'l1', ownerId: 'u1', name: 'Personal'),
      ]),
    );
    when(() => getHabits(any())).thenAnswer((_) async => right(const []));
    when(() => getFeed(any())).thenAnswer(
      (_) async => right(
        CalendarFeedEntity(
          from: DateTime(now.year, now.month, 1),
          to: DateTime(now.year, now.month + 1, 0),
          events: [taskItem.copyWith(isCompleted: taskCompleted)],
          habitOccurrences: [habitOcc.copyWith(completed: habitCompleted)],
        ),
      ),
    );
    when(() => updateEvent(any())).thenAnswer((_) async {
      taskCompleted = true;
      return right(taskItem.copyWith(isCompleted: true));
    });
    when(() => logHabit(any())).thenAnswer((inv) async {
      final params = inv.positionalArguments.first as LogHabitParams;
      habitCompleted = params.completed ?? true;
      return right(
        HabitLogResult(
          log: HabitLogEntity(
            id: 'log-1',
            habitId: params.habitId,
            ownerId: 'u1',
            dateKey: params.dateKey,
            value: params.value ?? 1,
            completed: habitCompleted,
          ),
          currentStreak: 1,
        ),
      );
    });

    await tester.pumpWidget(
      wrap(
        const CalendarPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
          getHabitsUseCaseProvider.overrideWithValue(getHabits),
          updateEventUseCaseProvider.overrideWithValue(updateEvent),
          logHabitUseCaseProvider.overrideWithValue(logHabit),
        ],
      ),
    );
    await tester.pumpAndSettle();

    // Open Month Day Sheet by tapping today's date cell (handle adjacent month wrap).
    final dayFinder = find.text('${now.day}');
    await tester.tap(now.day <= 14 ? dayFinder.first : dayFinder.last);
    await tester.pumpAndSettle();

    final sheetFinder = find.byType(BottomSheet);
    expect(sheetFinder, findsOneWidget);
    expect(
      find.descendant(of: sheetFinder, matching: find.text('Pick up parcel')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: sheetFinder, matching: find.text('Stretch')),
      findsOneWidget,
    );
    expect(find.byTooltip('Complete habit'), findsOneWidget);
    expect(find.bySemanticsLabel('Mark complete'), findsOneWidget);

    // Toggle Habit inside open Day Sheet.
    await tester.tap(find.byTooltip('Complete habit'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Uncheck habit'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

    // Toggle Task inside open Day Sheet.
    await tester.tap(find.bySemanticsLabel('Mark complete'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Mark incomplete'), findsOneWidget);
    expect(
      find.descendant(
        of: find.bySemanticsLabel('Mark incomplete'),
        matching: find.byIcon(Icons.check_rounded),
      ),
      findsOneWidget,
    );
  });

  testWidgets(
      'Shows inline loading spinner and debounces duplicate taps during slow toggle',
      (tester) async {
    final now = DateTime.now();
    final todayKey =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getFeed = _MockGetCalendarFeedUseCase();
    final getHabits = _MockGetHabitsUseCase();
    final updateEvent = _MockUpdateEventUseCase();
    final logHabit = _MockLogHabitUseCase();

    var taskCompleted = false;
    var habitCompleted = false;
    final taskCompleter = Completer<Either<Failure, EventEntity>>();
    final habitCompleter = Completer<Either<Failure, HabitLogResult>>();

    final taskItem = EventEntity(
      id: 't-spin',
      ownerId: 'u1',
      listId: 'l1',
      title: 'Slow Upload Task',
      type: EventType.task,
      startDateTime: DateTime(now.year, now.month, now.day, 15, 0),
      hasTime: true,
    );
    final habitOcc = HabitOccurrenceEntity(
      id: 'ho-spin',
      habitId: 'h-spin',
      name: 'Slow Stretch',
      dateKey: todayKey,
      reminderTime: '09:00',
      allDay: false,
      scheduledDateTime: DateTime(now.year, now.month, now.day, 9, 0),
    );

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer(
      (_) async => right([
        const CalendarListEntity(id: 'l1', ownerId: 'u1', name: 'Personal'),
      ]),
    );
    when(() => getHabits(any())).thenAnswer((_) async => right(const []));
    when(() => getFeed(any())).thenAnswer(
      (_) async => right(
        CalendarFeedEntity(
          from: DateTime(now.year, now.month, 1),
          to: DateTime(now.year, now.month + 1, 0),
          events: [taskItem.copyWith(isCompleted: taskCompleted)],
          habitOccurrences: [habitOcc.copyWith(completed: habitCompleted)],
        ),
      ),
    );
    when(() => updateEvent(any())).thenAnswer((_) => taskCompleter.future);
    when(() => logHabit(any())).thenAnswer((_) => habitCompleter.future);

    await tester.pumpWidget(
      wrap(
        const CalendarPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
          getHabitsUseCaseProvider.overrideWithValue(getHabits),
          updateEventUseCaseProvider.overrideWithValue(updateEvent),
          logHabitUseCaseProvider.overrideWithValue(logHabit),
        ],
      ),
    );
    await tester.pumpAndSettle();

    final dayFinder = find.text('${now.day}');
    await tester.tap(now.day <= 14 ? dayFinder.first : dayFinder.last);
    await tester.pumpAndSettle();

    // Verify AxesLoadingView never covers page during slow toggle OR background feed reload.
    expect(find.byType(AxesLoadingView), findsNothing);
    await tester.tap(find.byTooltip('Complete habit'));
    await tester.pump();
    expect(find.byType(AxesCompletionSpinner), findsOneWidget);
    expect(find.byType(AxesLoadingView), findsNothing);
    await tester.tap(find.byTooltip('Updating habit'));
    await tester.pump();
    verify(() => logHabit(any())).called(1);

    habitCompleted = true;
    habitCompleter.complete(
      right(
        HabitLogResult(
          log: HabitLogEntity(
            id: 'log-spin',
            habitId: 'h-spin',
            ownerId: 'u1',
            dateKey: todayKey,
            value: 1,
            completed: true,
          ),
          currentStreak: 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AxesCompletionSpinner), findsNothing);
    expect(find.byType(AxesLoadingView), findsNothing);
    expect(find.byTooltip('Uncheck habit'), findsOneWidget);

    // Tap Task once -> shows AxesCompletionSpinner; duplicate tap blocked.
    await tester.tap(find.bySemanticsLabel('Mark complete'));
    await tester.pump();
    expect(find.byType(AxesCompletionSpinner), findsOneWidget);
    expect(find.byType(AxesLoadingView), findsNothing);
    await tester.tap(find.bySemanticsLabel('Updating item'));
    await tester.pump();
    verify(() => updateEvent(any())).called(1);

    taskCompleted = true;
    taskCompleter.complete(right(taskItem.copyWith(isCompleted: true)));
    await tester.pumpAndSettle();
    expect(find.byType(AxesCompletionSpinner), findsNothing);
    expect(find.byType(AxesLoadingView), findsNothing);
    expect(find.bySemanticsLabel('Mark incomplete'), findsOneWidget);
  });

  testWidgets(
      'TodayPage keeps content visible (no full-page AxesLoadingView) during completion & reload',
      (tester) async {
    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getToday = _MockGetTodaySummaryUseCase();
    final updateEvent = _MockUpdateEventUseCase();

    final toggleCompleter = Completer<Either<Failure, EventEntity>>();
    final todayReloadCompleter =
        Completer<Either<Failure, TodaySummaryEntity>>();
    var todayCalls = 0;

    final task = EventEntity(
      id: 'today-t1',
      ownerId: 'u1',
      listId: 'l1',
      title: 'Send invoice',
      type: EventType.task,
      startDateTime: DateTime(2026, 12, 30, 11, 0),
      hasTime: true,
    );

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer(
      (_) async => right([
        const CalendarListEntity(id: 'l1', ownerId: 'u1', name: 'Work'),
      ]),
    );
    when(() => getToday(any())).thenAnswer((_) async {
      todayCalls++;
      if (todayCalls == 1) {
        return right(
          TodaySummaryEntity(
            date: '2026-12-30',
            tasks: [task],
            counts: const TodayCountsEntity(tasks: 1, activeTotal: 1),
          ),
        );
      }
      return todayReloadCompleter.future;
    });
    when(() => updateEvent(any())).thenAnswer((_) => toggleCompleter.future);

    await tester.pumpWidget(
      wrap(
        const TodayPage(),
        [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getTodaySummaryUseCaseProvider.overrideWithValue(getToday),
          updateEventUseCaseProvider.overrideWithValue(updateEvent),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Send invoice'), findsOneWidget);
    expect(find.byType(AxesLoadingView), findsNothing);

    await tester.tap(find.bySemanticsLabel('Mark complete'));
    await tester.pump();
    expect(find.byType(AxesCompletionSpinner), findsOneWidget);
    expect(find.byType(AxesLoadingView), findsNothing);

    toggleCompleter.complete(right(task.copyWith(isCompleted: true)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    // Even while GET /today is still reloading, TodayPage stays visible and
    // already shows the updated checked state without AxesLoadingView!
    expect(find.byType(AxesLoadingView), findsNothing);
    expect(find.bySemanticsLabel('Mark incomplete'), findsOneWidget);

    todayReloadCompleter.complete(
      right(
        TodaySummaryEntity(
          date: '2026-12-30',
          completed: [task.copyWith(isCompleted: true)],
          counts: const TodayCountsEntity(completed: 1),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AxesLoadingView), findsNothing);
  });

  testWidgets('HabitDetailPage renders pill Log Today FAB without circular clipping',
      (tester) async {
    final getHabitDetail = _MockGetHabitDetailUseCase();
    final habit = HabitEntity(
      id: 'h-fab',
      ownerId: 'u1',
      name: 'Morning Walk',
      startDate: DateTime(2026, 12, 1),
      currentStreak: 5,
    );
    when(() => getHabitDetail('h-fab')).thenAnswer((_) async => right(habit));

    await tester.pumpWidget(
      wrap(
        const HabitDetailPage(habitId: 'h-fab'),
        [getHabitDetailUseCaseProvider.overrideWithValue(getHabitDetail)],
      ),
    );
    await tester.pumpAndSettle();

    final fabFinder = find.byType(FloatingActionButton);
    expect(fabFinder, findsOneWidget);
    final fabWidget = tester.widget<FloatingActionButton>(fabFinder);
    expect(fabWidget.shape, isA<StadiumBorder>());
    final size = tester.getSize(fabFinder);
    expect(size.width, greaterThan(size.height));
    expect(find.text('Log Today'), findsOneWidget);
  });

  testWidgets(
      'Modal bottom sheets render above mobile floating bottom dock and respect bottom SafeArea',
      (tester) async {
    tester.view.physicalSize = const Size(390, 760);
    tester.view.devicePixelRatio = 1.0;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 34);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPadding);

    final now = DateTime.now();
    final targetDay = DateTime(now.year, now.month, 15);
    final getCurrent = _MockGetCurrentUserUseCase();
    final getCached = _MockGetCachedPreferencesUseCase();
    final getLists = _MockGetListsUseCase();
    final getFeed = _MockGetCalendarFeedUseCase();

    when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
    when(() => getCached(any()))
        .thenAnswer((_) async => right(const UserPreferencesEntity()));
    when(() => getLists(any())).thenAnswer(
      (_) async => right([
        const CalendarListEntity(
          id: 'l1',
          ownerId: 'u1',
          name: 'Inbox',
          isInbox: true,
        ),
      ]),
    );
    when(() => getFeed(any())).thenAnswer(
      (_) async => right(
        CalendarFeedEntity(
          from: DateTime(now.year, now.month - 1, 1),
          to: DateTime(now.year, now.month + 1, 28),
          events: [
            EventEntity(
              id: 'ev-sheet-1',
              ownerId: 'u1',
              listId: 'l1',
              title: 'Roadmap Review',
              type: EventType.event,
              startDateTime:
                  DateTime(targetDay.year, targetDay.month, targetDay.day, 9),
              hasTime: true,
            ),
          ],
        ),
      ),
    );

    final rootKey = GlobalKey<NavigatorState>();
    final shellKey = GlobalKey<NavigatorState>();
    final router = GoRouter(
      navigatorKey: rootKey,
      initialLocation: '/calendar',
      routes: [
        ShellRoute(
          navigatorKey: shellKey,
          builder: (_, _, child) => AppShellPage(child: child),
          routes: [
            GoRoute(path: '/calendar', builder: (_, _) => const CalendarPage()),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
        ],
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            brightness: Brightness.light,
            colorSeriesKey: 'default',
          ),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Open month day agenda sheet from inside ShellRoute.
    await tester.tap(find.text('15').first);
    await tester.pumpAndSettle();

    expect(find.text('Roadmap Review'), findsOneWidget);
    expect(find.text('Add').hitTestable(), findsOneWidget);
    expect(find.byTooltip('Schedule Event').hitTestable(), findsNothing);

    // Transition from the popped day sheet to QuickCreateEventSheet.
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    final saveFinder = find.text('Save');
    expect(saveFinder, findsOneWidget);
    expect(saveFinder.hitTestable(), findsOneWidget);
    expect(find.byTooltip('Schedule Event').hitTestable(), findsNothing);

    // Verify Save sits cleanly above the bottom system SafeArea inset (34px).
    final saveBottom = tester.getBottomRight(saveFinder).dy;
    expect(saveBottom, lessThanOrEqualTo(760 - 34));
  });
}
