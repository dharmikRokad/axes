import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/notifications/local_notification_service.dart';
import 'package:axes_client/core/notifications/notification_sync_provider.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/core/notifications/reminder_schedule_calculator.dart';
import 'package:axes_client/core/notifications/scheduled_reminder_spec.dart';
import 'package:axes_client/core/theme/app_theme.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/domain/usecases/auth_usecases.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/usecases/countdown_usecases.dart';
import 'package:axes_client/features/countdowns/presentation/providers/countdowns_provider.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/usecases/event_usecases.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/settings/domain/usecases/settings_usecases.dart';
import 'package:axes_client/features/settings/presentation/pages/settings_page.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

class _MockLocalNotificationService extends Mock
    implements LocalNotificationService {}

class _MockGetCurrentUserUseCase extends Mock
    implements GetCurrentUserUseCase {}

class _MockLogoutUseCase extends Mock implements LogoutUseCase {}

class _MockGetCachedPreferencesUseCase extends Mock
    implements GetCachedPreferencesUseCase {}

class _MockGetEventsUseCase extends Mock implements GetEventsUseCase {}

class _MockGetHabitsUseCase extends Mock implements GetHabitsUseCase {}

class _MockGetCountdownsUseCase extends Mock implements GetCountdownsUseCase {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const testUser = UserEntity(
    id: 'user-1',
    email: 'dharmik@example.com',
    name: 'Dharmik',
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(const GetEventsParams());
    registerFallbackValue(const GetHabitsParams());
    registerFallbackValue(const GetCountdownsParams());
    registerFallbackValue(<ScheduledReminderSpec>[]);
  });

  group('ReminderScheduleCalculator', () {
    const calculator = ReminderScheduleCalculator();
    final now = DateTime(2026, 12, 30, 8, 0); // Wednesday

    test('stableNotificationId is deterministic positive 32-bit int', () {
      final a = ReminderScheduleCalculator.stableNotificationId('event:e1:15');
      final b = ReminderScheduleCalculator.stableNotificationId('event:e1:15');
      final c = ReminderScheduleCalculator.stableNotificationId('event:e1:30');

      expect(a, equals(b));
      expect(a, isNot(equals(c)));
      expect(a, inInclusiveRange(1, 0x7FFFFFFF));
      expect(c, inInclusiveRange(1, 0x7FFFFFFF));
    });

    test('schedules timed events, tasks, and skips completed/past items', () {
      final specs = calculator.buildSchedule(
        now: now,
        use24HourTime: true,
        events: [
          EventEntity(
            id: 'e1',
            ownerId: 'u1',
            listId: 'l1',
            title: 'Architecture Review',
            type: EventType.event,
            priority: EventPriority.high,
            location: 'Room 4B',
            startDateTime: DateTime(2026, 12, 30, 10, 0),
            hasTime: true,
            reminders: const [
              {'offsetMinutes': 15},
              {'offsetMinutes': 15}, // duplicate ignored
              {'offsetMinutes': 180}, // 07:00 already passed -> skipped
            ],
          ),
          EventEntity(
            id: 't1',
            ownerId: 'u1',
            listId: 'l1',
            title: 'Buy coffee beans',
            type: EventType.task,
            startDateTime: DateTime(2026, 12, 31),
            hasTime: false,
            allDay: true,
            reminders: const [
              {'offsetMinutes': 0}, // anchors at 09:00 on Dec 31
            ],
          ),
          EventEntity(
            id: 'e-done',
            ownerId: 'u1',
            listId: 'l1',
            title: 'Finished Task',
            isCompleted: true,
            startDateTime: DateTime(2026, 12, 30, 12, 0),
            hasTime: true,
            reminders: const [
              {'offsetMinutes': 5},
            ],
          ),
        ],
      );

      expect(specs.length, 2);

      final review = specs[0];
      expect(review.kind, ReminderEntityKind.event);
      expect(review.triggerAt, DateTime(2026, 12, 30, 9, 45));
      expect(review.payload, '/today');
      expect(review.highUrgency, isTrue);
      expect(review.body, contains('15 min'));
      expect(review.body, contains('10:00'));
      expect(review.body, contains('Room 4B'));

      final beans = specs[1];
      expect(beans.kind, ReminderEntityKind.task);
      expect(beans.triggerAt, DateTime(2026, 12, 31, 9, 0));
      expect(beans.payload, '/calendar');
      expect(beans.highUrgency, isFalse);
    });

    test('expands habit reminders by cadence and skips completed today', () {
      final specs = calculator.buildSchedule(
        now: now, // Wednesday Dec 30, 2026 08:00
        habitHorizonDays: 4, // Wed 30, Thu 31, Fri Jan 1, Sat Jan 2
        use24HourTime: true,
        habits: [
          HabitEntity(
            id: 'h-mw',
            ownerId: 'u1',
            name: 'Morning Run',
            section: 'Morning',
            startDate: DateTime(2026, 12, 1),
            frequencyType: HabitFrequencyType.daily,
            weekDays: const [DateTime.wednesday, DateTime.friday],
            reminders: const ['09:00'],
            constantReminder: true,
          ),
          HabitEntity(
            id: 'h-completed-today',
            ownerId: 'u1',
            name: 'Hydrate',
            startDate: DateTime(2026, 12, 1),
            frequencyType: HabitFrequencyType.daily,
            weekDays: const [DateTime.wednesday, DateTime.thursday],
            reminders: const ['10:00'],
            dateLog: const HabitLogEntity(
              id: 'log1',
              habitId: 'h-completed-today',
              ownerId: 'u1',
              dateKey: '2026-12-30',
              completed: true,
            ),
          ),
          HabitEntity(
            id: 'h-archived',
            ownerId: 'u1',
            name: 'Archived',
            archived: true,
            startDate: DateTime(2026, 12, 1),
            reminders: const ['11:00'],
          ),
        ],
      );

      // Expected:
      // - Morning Run today Wed 09:00 + 09:10 follow-up (d <= 1, constantReminder)
      // - Hydrate skipped today (completed), scheduled Thu 10:00
      // - Morning Run Fri 09:00 (no +10m follow-up since d == 2 > 1)
      expect(specs.length, 4);
      expect(specs[0].triggerAt, DateTime(2026, 12, 30, 9, 0));
      expect(specs[0].payload, '/habits/h-mw');
      expect(specs[0].highUrgency, isTrue);

      expect(specs[1].triggerAt, DateTime(2026, 12, 30, 9, 10));
      expect(specs[1].entityId, 'h-mw');

      expect(specs[2].triggerAt, DateTime(2026, 12, 31, 10, 0));
      expect(specs[2].entityId, 'h-completed-today');

      expect(specs[3].triggerAt, DateTime(2027, 1, 1, 9, 0));
      expect(specs[3].entityId, 'h-mw');
    });

    test('schedules countdown daysBefore reminders and caps total count', () {
      final specs = calculator.buildSchedule(
        now: now,
        maxCount: 3,
        countdowns: [
          CountdownEntity(
            id: 'c1',
            ownerId: 'u1',
            name: 'Mom Birthday',
            targetDate: DateTime(2000, 1, 2),
            effectiveDate: DateTime(2027, 1, 2),
            type: CountdownType.birthday,
            showAge: true,
            ageYears: 52,
            constantReminder: true,
            reminders: const [
              {'daysBefore': 3, 'time': '09:00'}, // Dec 30 09:00
              {'daysBefore': 0, 'time': '09:00'}, // Jan 2 09:00 + 09:15 follow-up
            ],
          ),
        ],
      );

      expect(specs.length, 3);
      expect(specs[0].triggerAt, DateTime(2026, 12, 30, 9, 0));
      expect(specs[0].body, contains('In 3 days'));
      expect(specs[0].body, contains('52 yrs'));
      expect(specs[0].payload, '/countdowns/c1');

      expect(specs[1].triggerAt, DateTime(2027, 1, 2, 9, 0));
      expect(specs[1].body, contains('today!'));

      expect(specs[2].triggerAt, DateTime(2027, 1, 2, 9, 15));
    });
  });

  group('NotificationSyncNotifier & AuthNotifier', () {
    test('no-ops cleanly on non-mobile platforms (Web/Desktop)', () async {
      final service = _MockLocalNotificationService();
      final getCurrent = _MockGetCurrentUserUseCase();
      final getCachedPrefs = _MockGetCachedPreferencesUseCase();
      final getEvents = _MockGetEventsUseCase();
      final getHabits = _MockGetHabitsUseCase();
      final getCountdowns = _MockGetCountdownsUseCase();

      when(() => service.isMobileSupported).thenReturn(false);
      when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
      when(() => getCachedPrefs(any()))
          .thenAnswer((_) async => right(const UserPreferencesEntity()));

      final container = ProviderContainer.test(
        overrides: [
          localNotificationServiceProvider.overrideWithValue(service),
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider
              .overrideWithValue(getCachedPrefs),
          getEventsUseCaseProvider.overrideWithValue(getEvents),
          getHabitsUseCaseProvider.overrideWithValue(getHabits),
          getCountdownsUseCaseProvider.overrideWithValue(getCountdowns),
        ],
      );

      await container.read(authProvider.future);
      final status = await container.read(notificationSyncProvider.future);

      expect(status.supported, isFalse);
      verifyNever(() => getEvents(any()));
      verifyNever(() => getHabits(any()));
      verifyNever(() => getCountdowns(any()));
      verifyNever(() => service.syncSchedule(any()));
    });

    test('syncs upcoming items on mobile and cancels on logout/expiry',
        () async {
      final service = _MockLocalNotificationService();
      final getCurrent = _MockGetCurrentUserUseCase();
      final logout = _MockLogoutUseCase();
      final getCachedPrefs = _MockGetCachedPreferencesUseCase();
      final getEvents = _MockGetEventsUseCase();
      final getHabits = _MockGetHabitsUseCase();
      final getCountdowns = _MockGetCountdownsUseCase();

      var cycle = 0;
      final upcoming = DateTime.now().add(const Duration(hours: 4));

      when(() => service.isMobileSupported).thenReturn(true);
      when(() => service.beginSyncCycle()).thenAnswer((_) => ++cycle);
      when(() => service.isLatestSyncCycle(any()))
          .thenAnswer((inv) => inv.positionalArguments.first == cycle);
      when(() => service.ensureRequestedOnce()).thenAnswer((_) async {});
      when(() => service.getPermissionStatus()).thenAnswer(
        (_) async => const NotificationPermissionStatus(
          supported: true,
          notificationsGranted: true,
          exactAlarmsGranted: true,
        ),
      );
      when(() => service.syncSchedule(any())).thenAnswer((_) async {});
      when(() => service.cancelAll()).thenAnswer((_) async {});

      when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
      when(() => logout(any())).thenAnswer((_) async => right(unit));
      when(() => getCachedPrefs(any()))
          .thenAnswer((_) async => right(const UserPreferencesEntity()));
      when(() => getEvents(any())).thenAnswer(
        (_) async => right([
          EventEntity(
            id: 'ev-1',
            ownerId: 'user-1',
            listId: 'l1',
            title: 'Doctor Visit',
            startDateTime: upcoming,
            hasTime: true,
            reminders: const [
              {'offsetMinutes': 15},
            ],
          ),
        ]),
      );
      when(() => getHabits(any())).thenAnswer((_) async => right(const []));
      when(() => getCountdowns(any()))
          .thenAnswer((_) async => right(const []));

      final container = ProviderContainer.test(
        overrides: [
          localNotificationServiceProvider.overrideWithValue(service),
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          logoutUseCaseProvider.overrideWithValue(logout),
          getCachedPreferencesUseCaseProvider
              .overrideWithValue(getCachedPrefs),
          getEventsUseCaseProvider.overrideWithValue(getEvents),
          getHabitsUseCaseProvider.overrideWithValue(getHabits),
          getCountdownsUseCaseProvider.overrideWithValue(getCountdowns),
        ],
      );

      await container.read(authProvider.future);
      final status = await container.read(notificationSyncProvider.future);

      expect(status.supported, isTrue);
      expect(status.notificationsGranted, isTrue);
      verify(() => service.ensureRequestedOnce()).called(1);
      final captured = verify(() => service.syncSchedule(captureAny())).captured;
      final scheduled = captured.single as List<ScheduledReminderSpec>;
      expect(scheduled.length, 1);
      expect(scheduled.single.title, 'Doctor Visit');

      await container.read(authProvider.notifier).logout();
      verify(() => service.cancelAll()).called(greaterThanOrEqualTo(1));
    });

    test('preserves scheduled notifications when backend fetch fails offline',
        () async {
      final service = _MockLocalNotificationService();
      final getCurrent = _MockGetCurrentUserUseCase();
      final getCachedPrefs = _MockGetCachedPreferencesUseCase();
      final getEvents = _MockGetEventsUseCase();
      final getHabits = _MockGetHabitsUseCase();
      final getCountdowns = _MockGetCountdownsUseCase();

      var cycle = 0;
      when(() => service.isMobileSupported).thenReturn(true);
      when(() => service.beginSyncCycle()).thenAnswer((_) => ++cycle);
      when(() => service.isLatestSyncCycle(any()))
          .thenAnswer((inv) => inv.positionalArguments.first == cycle);
      when(() => service.ensureRequestedOnce()).thenAnswer((_) async {});
      when(() => service.getPermissionStatus()).thenAnswer(
        (_) async => const NotificationPermissionStatus(
          supported: true,
          notificationsGranted: true,
          exactAlarmsGranted: false,
        ),
      );
      when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
      when(() => getCachedPrefs(any()))
          .thenAnswer((_) async => right(const UserPreferencesEntity()));
      when(() => getEvents(any()))
          .thenAnswer((_) async => left(const NetworkFailure()));
      when(() => getHabits(any())).thenAnswer((_) async => right(const []));
      when(() => getCountdowns(any()))
          .thenAnswer((_) async => right(const []));

      final container = ProviderContainer.test(
        overrides: [
          localNotificationServiceProvider.overrideWithValue(service),
          getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
          getCachedPreferencesUseCaseProvider
              .overrideWithValue(getCachedPrefs),
          getEventsUseCaseProvider.overrideWithValue(getEvents),
          getHabitsUseCaseProvider.overrideWithValue(getHabits),
          getCountdownsUseCaseProvider.overrideWithValue(getCountdowns),
        ],
      );

      await container.read(authProvider.future);
      await container.read(notificationSyncProvider.future);

      verifyNever(() => service.syncSchedule(any()));
    });
  });

  group('SettingsPage Mobile Reminders card', () {
    testWidgets('shows Mobile Reminders tile only on mobile', (tester) async {
      final service = _MockLocalNotificationService();
      final getCurrent = _MockGetCurrentUserUseCase();
      final getCachedPrefs = _MockGetCachedPreferencesUseCase();
      final getEvents = _MockGetEventsUseCase();
      final getHabits = _MockGetHabitsUseCase();
      final getCountdowns = _MockGetCountdownsUseCase();

      var cycle = 0;
      when(() => service.isMobileSupported).thenReturn(true);
      when(() => service.beginSyncCycle()).thenAnswer((_) => ++cycle);
      when(() => service.isLatestSyncCycle(any()))
          .thenAnswer((inv) => inv.positionalArguments.first == cycle);
      when(() => service.ensureRequestedOnce()).thenAnswer((_) async {});
      when(() => service.getPermissionStatus()).thenAnswer(
        (_) async => const NotificationPermissionStatus(
          supported: true,
          notificationsGranted: true,
          exactAlarmsGranted: true,
        ),
      );
      when(() => service.syncSchedule(any())).thenAnswer((_) async {});
      when(() => service.showTestNotification()).thenAnswer((_) async {});

      when(() => getCurrent(any())).thenAnswer((_) async => right(testUser));
      when(() => getCachedPrefs(any()))
          .thenAnswer((_) async => right(const UserPreferencesEntity()));
      when(() => getEvents(any())).thenAnswer((_) async => right(const []));
      when(() => getHabits(any())).thenAnswer((_) async => right(const []));
      when(() => getCountdowns(any()))
          .thenAnswer((_) async => right(const []));

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            localNotificationServiceProvider.overrideWithValue(service),
            getCurrentUserUseCaseProvider.overrideWithValue(getCurrent),
            getCachedPreferencesUseCaseProvider
                .overrideWithValue(getCachedPrefs),
            getEventsUseCaseProvider.overrideWithValue(getEvents),
            getHabitsUseCaseProvider.overrideWithValue(getHabits),
            getCountdownsUseCaseProvider.overrideWithValue(getCountdowns),
          ],
          child: MaterialApp(
            theme: AppTheme.buildTheme(
              brightness: Brightness.dark,
              colorSeriesKey: 'midnight',
            ),
            home: const SettingsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Mobile Reminders'), findsOneWidget);
      expect(find.text('Test'), findsOneWidget);

      await tester.tap(find.text('Test'));
      await tester.pumpAndSettle();
      verify(() => service.showTestNotification()).called(1);
    });
  });
}
