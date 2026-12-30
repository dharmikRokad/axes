import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/domain/usecases/auth_usecases.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:axes_client/features/calendar/domain/usecases/get_calendar_feed_usecase.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/usecases/countdown_usecases.dart';
import 'package:axes_client/features/countdowns/presentation/providers/countdowns_provider.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/usecases/event_usecases.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/domain/usecases/list_usecases.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'package:axes_client/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:axes_client/features/settings/domain/usecases/settings_usecases.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';
import 'package:axes_client/features/today/domain/repositories/today_repository.dart';
import 'package:axes_client/features/today/domain/usecases/get_today_summary_usecase.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';

class _MockGetCurrentUserUseCase extends Mock
    implements GetCurrentUserUseCase {}

class _MockLoginUseCase extends Mock implements LoginUseCase {}

class _MockLogoutUseCase extends Mock implements LogoutUseCase {}

class _MockGetListsUseCase extends Mock implements GetListsUseCase {}

class _MockGetHabitsUseCase extends Mock implements GetHabitsUseCase {}

class _MockLogHabitUseCase extends Mock implements LogHabitUseCase {}

class _MockGetCountdownsUseCase extends Mock implements GetCountdownsUseCase {}

class _MockGetTodaySummaryUseCase extends Mock
    implements GetTodaySummaryUseCase {}

class _MockGetCalendarFeedUseCase extends Mock
    implements GetCalendarFeedUseCase {}

class _MockPostponeEventsUseCase extends Mock implements PostponeEventsUseCase {}

class _MockUpdatePreferencesUseCase extends Mock
    implements UpdatePreferencesUseCase {}

class _MockGetCachedPreferencesUseCase extends Mock
    implements GetCachedPreferencesUseCase {}

class _MockGetOnboardingSeenUseCase extends Mock
    implements GetOnboardingSeenUseCase {}

class _MockCompleteOnboardingUseCase extends Mock
    implements CompleteOnboardingUseCase {}

void main() {
  const testUser = UserEntity(
    id: 'user-1',
    email: 'dharmik@example.com',
    name: 'Dharmik',
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(const LoginParams(email: 'a@b.com', password: 'pw'));
    registerFallbackValue(const GetHabitsParams());
    registerFallbackValue(
      const LogHabitParams(habitId: 'h1', dateKey: '2026-12-29'),
    );
    registerFallbackValue(const GetCountdownsParams());
    registerFallbackValue(const GetTodayParams());
    registerFallbackValue(
      GetCalendarFeedParams(
        from: DateTime(2026, 12, 1),
        to: DateTime(2026, 12, 31),
      ),
    );
    registerFallbackValue(PostponeEventsParams(targetDate: DateTime(2026)));
  });

  group('AuthNotifier', () {
    test('login updates state on success and logout clears session', () async {
      final getCurrent = _MockGetCurrentUserUseCase();
      final login = _MockLoginUseCase();
      final logout = _MockLogoutUseCase();

      when(() => getCurrent(any())).thenAnswer((_) async => right(null));
      when(() => login(any())).thenAnswer((_) async => right(testUser));
      when(() => logout(any())).thenAnswer((_) async => right(unit));

      final container = ProviderContainer.test(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          loginUseCaseProvider.overrideWithValue(login),
          logoutUseCaseProvider.overrideWithValue(logout),
        ],
      );

      expect(await container.read(authProvider.future), isNull);

      final failure = await container
          .read(authProvider.notifier)
          .login(email: 'dharmik@example.com', password: 'secret');
      expect(failure, isNull);
      expect(container.read(authProvider).value, testUser);

      await container.read(authProvider.notifier).logout();
      expect(container.read(authProvider).value, isNull);
    });
  });

  group('HabitsNotifier', () {
    test('logHabit updates matching habit streak and dateLog', () async {
      final getCurrent = _MockGetCurrentUserUseCase();
      final getHabits = _MockGetHabitsUseCase();
      final logHabit = _MockLogHabitUseCase();

      final initialHabit = HabitEntity(
        id: 'h1',
        ownerId: 'user-1',
        name: 'Drink Water',
        startDate: DateTime(2026, 12, 1),
        currentStreak: 3,
      );

      when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
      when(() => getHabits(any()))
          .thenAnswer((_) async => right([initialHabit]));
      when(() => logHabit(any())).thenAnswer(
        (invocation) async {
          final params = invocation.positionalArguments.first as LogHabitParams;
          return right(
            HabitLogResult(
              log: HabitLogEntity(
                id: 'log-1',
                habitId: params.habitId,
                ownerId: 'user-1',
                dateKey: params.dateKey,
                value: 1,
                completed: true,
              ),
              currentStreak: 4,
            ),
          );
        },
      );

      final container = ProviderContainer.test(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getHabitsUseCaseProvider.overrideWithValue(getHabits),
          logHabitUseCaseProvider.overrideWithValue(logHabit),
        ],
      );

      await container.read(authProvider.future);
      final habits = await container.read(habitsProvider.future);
      expect(habits.single.currentStreak, 3);

      final selectedKey =
          container.read(habitSelectedDateProvider).toIso8601String().substring(0, 10);
      await container.read(habitsProvider.notifier).logHabit(
            LogHabitParams(
              habitId: 'h1',
              dateKey: selectedKey,
              completed: true,
              value: 1,
            ),
          );

      final updated = container.read(habitsProvider).value!;
      expect(updated.single.currentStreak, 4);
      expect(updated.single.dateLog?.completed, isTrue);
    });
  });

  group('Countdowns & Calendar & Today', () {
    test('CountdownsNotifier filters by CountdownType', () async {
      final getCurrent = _MockGetCurrentUserUseCase();
      final getCountdowns = _MockGetCountdownsUseCase();

      when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
      when(() => getCountdowns(any())).thenAnswer((invocation) async {
        final params =
            invocation.positionalArguments.first as GetCountdownsParams;
        final item = CountdownEntity(
          id: 'c1',
          ownerId: 'user-1',
          name: 'Birthday',
          targetDate: DateTime(2005, 6, 15),
          type: params.type ?? CountdownType.birthday,
          daysDelta: 12,
          label: 'Days Left',
        );
        return right([item]);
      });

      final container = ProviderContainer.test(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCountdownsUseCaseProvider.overrideWithValue(getCountdowns),
        ],
      );

      await container.read(authProvider.future);
      container
          .read(countdownTypeFilterProvider.notifier)
          .setFilter(CountdownType.birthday);

      final items = await container.read(countdownsProvider.future);
      expect(items, hasLength(1));
      expect(items.single.type, CountdownType.birthday);
    });

    test('SettingsNotifier rolls back optimistic update on failure', () async {
      final getCurrent = _MockGetCurrentUserUseCase();
      final getCached = _MockGetCachedPreferencesUseCase();
      final updatePrefs = _MockUpdatePreferencesUseCase();

      when(() => getCurrent(any())).thenAnswer((_) async => right(null));
      when(() => getCached(any()))
          .thenAnswer((_) async => right(const UserPreferencesEntity()));
      when(() => updatePrefs(any()))
          .thenAnswer((_) async => left(const NetworkFailure('Offline')));

      final container = ProviderContainer.test(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          updatePreferencesUseCaseProvider.overrideWithValue(updatePrefs),
        ],
      );

      await container.read(settingsProvider.future);
      final failure = await container.read(settingsProvider.notifier).updatePreferencePatch(
        {'themeMode': 'dark'},
        (c) => c.copyWith(themeMode: 'dark'),
      );

      expect(failure, isA<NetworkFailure>());
      expect(container.read(settingsProvider).value?.themeMode, 'system');
    });

    test('TodaySummaryNotifier & CalendarFeedNotifier load cleanly', () async {
      final getCurrent = _MockGetCurrentUserUseCase();
      final getCached = _MockGetCachedPreferencesUseCase();
      final getLists = _MockGetListsUseCase();
      final getToday = _MockGetTodaySummaryUseCase();
      final getFeed = _MockGetCalendarFeedUseCase();
      final postpone = _MockPostponeEventsUseCase();

      when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
      when(() => getCached(any()))
          .thenAnswer((_) async => right(const UserPreferencesEntity()));
      when(() => getLists(any())).thenAnswer(
        (_) async => right([
          const CalendarListEntity(
            id: 'list-1',
            ownerId: 'user-1',
            name: 'Inbox',
            isInbox: true,
          ),
        ]),
      );
      when(() => getToday(any())).thenAnswer(
        (_) async => right(
          const TodaySummaryEntity(
            date: '2026-12-29',
            counts: TodayCountsEntity(events: 1, activeTotal: 1),
          ),
        ),
      );
      when(() => getFeed(any())).thenAnswer(
        (_) async => right(
          CalendarFeedEntity(
            from: DateTime(2026, 12, 1),
            to: DateTime(2026, 12, 31),
          ),
        ),
      );
      when(() => postpone(any())).thenAnswer(
        (_) async => right([
          const EventEntity(
            id: 'e1',
            ownerId: 'user-1',
            listId: 'list-1',
            title: 'Rescheduled',
          ),
        ]),
      );

      final container = ProviderContainer.test(
        overrides: [
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider.overrideWithValue(getCached),
          getListsUseCaseProvider.overrideWithValue(getLists),
          getTodaySummaryUseCaseProvider.overrideWithValue(getToday),
          getCalendarFeedUseCaseProvider.overrideWithValue(getFeed),
          postponeEventsUseCaseProvider.overrideWithValue(postpone),
        ],
      );

      await container.read(authProvider.future);
      final today = await container.read(todaySummaryProvider.future);
      expect(today.counts.activeTotal, 1);

      final feed = await container.read(calendarFeedProvider.future);
      expect(feed.events, isEmpty);

      final err = await container
          .read(eventActionsProvider.notifier)
          .postponeEvents(targetDate: DateTime(2026, 12, 30));
      expect(err, isNull);
    });
  });

  group('OnboardingNotifier', () {
    test('reads persisted flag and marks onboarding seen on complete', () async {
      final getSeen = _MockGetOnboardingSeenUseCase();
      final complete = _MockCompleteOnboardingUseCase();

      when(() => getSeen(any())).thenAnswer((_) async => right(false));
      when(() => complete(any())).thenAnswer((_) async => right(unit));

      final container = ProviderContainer.test(
        overrides: [
          getOnboardingSeenUseCaseProvider.overrideWithValue(getSeen),
          completeOnboardingUseCaseProvider.overrideWithValue(complete),
        ],
      );

      expect(await container.read(onboardingProvider.future), isFalse);

      await container.read(onboardingProvider.notifier).completeOnboarding();
      expect(container.read(onboardingProvider).value, isTrue);
      verify(() => complete(any())).called(1);
    });
  });
}
