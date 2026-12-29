import 'dart:convert';
import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/calendar_list.dart';
import 'package:axes_server/models/countdown.dart';
import 'package:axes_server/models/event.dart';
import 'package:axes_server/models/habit.dart';
import 'package:axes_server/models/habit_log.dart';
import 'package:axes_server/models/user.dart';
import 'package:axes_server/repositories/countdown_repository.dart';
import 'package:axes_server/repositories/event_repository.dart';
import 'package:axes_server/repositories/habit_repository.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/repositories/user_repository.dart';
import 'package:axes_server/services/countdown_service.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:axes_server/services/password_service.dart';
import 'package:axes_server/services/token_service.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../routes/auth/login.dart' as login_route;
import '../../routes/auth/register.dart' as register_route;
import '../../routes/calendar/feed.dart' as calendar_feed_route;
import '../../routes/countdowns/index.dart' as countdowns_route;
import '../../routes/events/index.dart' as events_route;
import '../../routes/events/postpone.dart' as events_postpone_route;
import '../../routes/habits/[id]/logs.dart' as habit_logs_route;
import '../../routes/habits/index.dart' as habits_route;
import '../../routes/lists/index.dart' as lists_route;
import '../../routes/today/index.dart' as today_route;
import '../../routes/users/me/settings.dart' as settings_route;

class _MockRequestContext extends Mock implements RequestContext {}

class _MockUserRepository extends Mock implements UserRepository {}

class _MockListRepository extends Mock implements ListRepository {}

class _MockEventRepository extends Mock implements EventRepository {}

class _MockHabitRepository extends Mock implements HabitRepository {}

class _MockCountdownRepository extends Mock implements CountdownRepository {}

void main() {
  late _MockUserRepository userRepo;
  late _MockListRepository listRepo;
  late _MockEventRepository eventRepo;
  late _MockHabitRepository habitRepo;
  late _MockCountdownRepository countdownRepo;
  late PasswordService passwordService;
  late TokenService tokenService;
  late HabitService habitService;
  late CountdownService countdownService;

  final now = DateTime.utc(2026, 12, 25, 10);
  const authUser = AuthenticatedUser('user_1');

  setUpAll(() {
    registerFallbackValue(
      User(
        id: 'u',
        email: 'e@example.com',
        passwordHash: 'h',
        createdAt: now,
      ),
    );
    registerFallbackValue(
      Event(
        id: 'e',
        ownerId: 'u',
        listId: 'l',
        title: 't',
        createdAt: now,
        updatedAt: now,
      ),
    );
    registerFallbackValue(
      Habit(
        id: 'h',
        ownerId: 'u',
        name: 'n',
        startDate: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
    registerFallbackValue(
      Countdown(
        id: 'c',
        ownerId: 'u',
        name: 'n',
        targetDate: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
  });

  setUp(() {
    userRepo = _MockUserRepository();
    listRepo = _MockListRepository();
    eventRepo = _MockEventRepository();
    habitRepo = _MockHabitRepository();
    countdownRepo = _MockCountdownRepository();
    passwordService = PasswordService();
    tokenService = TokenService();
    habitService = HabitService();
    countdownService = CountdownService();
  });

  _MockRequestContext buildContext(Request request) {
    final context = _MockRequestContext();
    when(() => context.request).thenReturn(request);
    when(() => context.read<AuthenticatedUser>()).thenReturn(authUser);
    when(() => context.read<UserRepository>()).thenReturn(userRepo);
    when(() => context.read<ListRepository>()).thenReturn(listRepo);
    when(() => context.read<EventRepository>()).thenReturn(eventRepo);
    when(() => context.read<HabitRepository>()).thenReturn(habitRepo);
    when(() => context.read<CountdownRepository>()).thenReturn(countdownRepo);
    when(() => context.read<PasswordService>()).thenReturn(passwordService);
    when(() => context.read<TokenService>()).thenReturn(tokenService);
    when(() => context.read<HabitService>()).thenReturn(habitService);
    when(() => context.read<CountdownService>()).thenReturn(countdownService);
    return context;
  }

  group('Auth & Middleware', () {
    test('requireAuth rejects missing token and accepts valid access token', () async {
      final handler = requireAuth((ctx) => Response(body: ctx.read<AuthenticatedUser>().id));

      final unauthCtx = buildContext(Request.get(Uri.parse('http://localhost/today')));
      final unauthRes = await handler(unauthCtx);
      expect(unauthRes.statusCode, HttpStatus.unauthorized);

      final refreshToken = tokenService.generateRefreshToken('user_1');
      final refreshCtx = buildContext(
        Request.get(
          Uri.parse('http://localhost/today'),
          headers: {'Authorization': 'Bearer $refreshToken'},
        ),
      );
      final refreshRes = await handler(refreshCtx);
      expect(refreshRes.statusCode, HttpStatus.unauthorized);

      final accessToken = tokenService.generateAccessToken('user_1');
      final validCtx = _MockRequestContext();
      final childCtx = buildContext(
        Request.get(
          Uri.parse('http://localhost/today'),
          headers: {'Authorization': 'Bearer $accessToken'},
        ),
      );
      when(() => validCtx.request).thenReturn(childCtx.request);
      when(() => validCtx.read<TokenService>()).thenReturn(tokenService);
      when(() => validCtx.provide<AuthenticatedUser>(any())).thenReturn(childCtx);

      final validRes = await handler(validCtx);
      expect(validRes.statusCode, HttpStatus.ok);
      expect(await validRes.body(), 'user_1');
    });

    test('register omits passwordHash and provisions Inbox list', () async {
      final createdUser = User(
        id: 'user_1',
        email: 'test@example.com',
        passwordHash: 'hashed_secret',
        name: 'Test User',
        createdAt: now,
        updatedAt: now,
      );
      final inbox = CalendarList(
        id: 'list_inbox',
        ownerId: 'user_1',
        name: 'Inbox',
        isInbox: true,
        createdAt: now,
        updatedAt: now,
      );

      when(() => userRepo.findByEmail('test@example.com'))
          .thenAnswer((_) async => null);
      when(
        () => userRepo.createUser(
          email: 'test@example.com',
          passwordHash: any(named: 'passwordHash'),
          name: 'Test User',
          timezone: 'UTC',
        ),
      ).thenAnswer((_) async => createdUser);
      when(() => listRepo.ensureInboxList('user_1'))
          .thenAnswer((_) async => inbox);

      final ctx = buildContext(
        Request.post(
          Uri.parse('http://localhost/auth/register'),
          body: jsonEncode({
            'email': 'test@example.com',
            'password': 'password123',
            'name': 'Test User',
          }),
        ),
      );

      final res = await register_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.created);
      final payload = jsonDecode(await res.body()) as Map<String, dynamic>;
      final userMap = payload['user'] as Map<String, dynamic>;
      expect(userMap.containsKey('passwordHash'), isFalse);
      expect(payload['accessToken'], isNotEmpty);
      expect(payload['refreshToken'], isNotEmpty);
      verify(() => listRepo.ensureInboxList('user_1')).called(1);
    });

    test('login omits passwordHash', () async {
      final hash = passwordService.hashPassword('secret123');
      final user = User(
        id: 'user_1',
        email: 'test@example.com',
        passwordHash: hash,
        createdAt: now,
      );
      final inbox = CalendarList(
        id: 'list_inbox',
        ownerId: 'user_1',
        name: 'Inbox',
        isInbox: true,
        createdAt: now,
        updatedAt: now,
      );

      when(() => userRepo.findByEmail('test@example.com'))
          .thenAnswer((_) async => user);
      when(() => listRepo.ensureInboxList('user_1'))
          .thenAnswer((_) async => inbox);

      final ctx = buildContext(
        Request.post(
          Uri.parse('http://localhost/auth/login'),
          body: jsonEncode({
            'email': 'test@example.com',
            'password': 'secret123',
          }),
        ),
      );

      final res = await login_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.ok);
      final payload = jsonDecode(await res.body()) as Map<String, dynamic>;
      expect((payload['user'] as Map).containsKey('passwordHash'), isFalse);
    });
  });

  group('Settings & Lists', () {
    test('PATCH /users/me/settings updates preferences and timezone', () async {
      final updatedUser = User(
        id: 'user_1',
        email: 'test@example.com',
        passwordHash: 'hash',
        timezone: 'Asia/Kolkata',
        createdAt: now,
      );

      when(
        () => userRepo.updateUser(
          'user_1',
          timezone: 'Asia/Kolkata',
          preferencesPatch: {'colorSeries': 'teal', 'showWeekNumbers': true},
        ),
      ).thenAnswer((_) async => updatedUser);

      final ctx = buildContext(
        Request.patch(
          Uri.parse('http://localhost/users/me/settings'),
          body: jsonEncode({
            'timezone': 'Asia/Kolkata',
            'colorSeries': 'teal',
            'showWeekNumbers': true,
          }),
        ),
      );

      final res = await settings_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.ok);
      final body = jsonDecode(await res.body()) as Map<String, dynamic>;
      expect(body['timezone'], 'Asia/Kolkata');
    });

    test('GET /lists returns lists enriched with incompleteCount', () async {
      final inbox = CalendarList(
        id: 'list_1',
        ownerId: 'user_1',
        name: 'Inbox',
        isInbox: true,
        createdAt: now,
        updatedAt: now,
      );

      when(() => listRepo.ensureInboxList('user_1'))
          .thenAnswer((_) async => inbox);
      when(() => listRepo.getLists('user_1'))
          .thenAnswer((_) async => [inbox]);
      when(() => listRepo.getIncompleteItemCounts('user_1'))
          .thenAnswer((_) async => {'list_1': 4});

      final ctx = buildContext(
        Request.get(Uri.parse('http://localhost/lists')),
      );

      final res = await lists_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.ok);
      final body = jsonDecode(await res.body()) as List<dynamic>;
      expect((body.first as Map)['incompleteCount'], 4);
    });
  });

  group('Today & Calendar Feed', () {
    test('GET /today aggregates overdue, events, tasks, habits, countdowns, and completed', () async {
      final overdueTask = Event(
        id: 'e_over',
        ownerId: 'user_1',
        listId: 'list_1',
        title: 'Gym time',
        type: EventType.task,
        startDateTime: DateTime.utc(2026, 12, 16),
        createdAt: now,
        updatedAt: now,
      );
      final todayEvent = Event(
        id: 'e_today',
        ownerId: 'user_1',
        listId: 'list_1',
        title: 'Deep work',
        type: EventType.event,
        startDateTime: DateTime.utc(2026, 12, 25, 14),
        endDateTime: DateTime.utc(2026, 12, 25, 15),
        createdAt: now,
        updatedAt: now,
      );
      final doneTask = Event(
        id: 'e_done',
        ownerId: 'user_1',
        listId: 'list_1',
        title: 'Meet with leonardo',
        type: EventType.task,
        isCompleted: true,
        completedAt: DateTime.utc(2026, 12, 25, 9),
        startDateTime: DateTime.utc(2026, 12, 26),
        createdAt: now,
        updatedAt: now,
      );
      final habit = Habit(
        id: 'h_1',
        ownerId: 'user_1',
        name: 'Read',
        startDate: DateTime.utc(2026, 12, 20),
        reminders: const ['08:55'],
        createdAt: now,
        updatedAt: now,
      );
      final habitLog = HabitLog(
        id: 'hl_1',
        habitId: 'h_1',
        ownerId: 'user_1',
        dateKey: '2026-12-25',
        value: 1,
        completed: true,
        createdAt: now,
        updatedAt: now,
      );
      final countdown = Countdown(
        id: 'cd_1',
        ownerId: 'user_1',
        name: 'Christmas',
        targetDate: DateTime.utc(2026, 12, 25),
        showInSmartList: 'on_the_day',
        createdAt: now,
        updatedAt: now,
      );

      when(
        () => eventRepo.getEvents(
          ownerId: 'user_1',
          listIds: null,
          overdueOnly: true,
          overdueBefore: DateTime.utc(2026, 12, 25),
          expandRecurrence: false,
        ),
      ).thenAnswer((_) async => [overdueTask]);

      when(
        () => eventRepo.getEvents(
          ownerId: 'user_1',
          listIds: null,
          from: DateTime.utc(2026, 12, 25),
          to: DateTime.utc(2026, 12, 25, 23, 59, 59, 999),
        ),
      ).thenAnswer((_) async => [todayEvent]);

      when(
        () => eventRepo.getEvents(
          ownerId: 'user_1',
          listIds: null,
          isCompleted: true,
          expandRecurrence: false,
        ),
      ).thenAnswer((_) async => [doneTask]);

      when(() => habitRepo.getHabits('user_1'))
          .thenAnswer((_) async => [habit]);
      when(() => habitRepo.getLogsForOwner('user_1'))
          .thenAnswer((_) async => [habitLog]);
      when(() => countdownRepo.getCountdowns('user_1'))
          .thenAnswer((_) async => [countdown]);

      final ctx = buildContext(
        Request.get(Uri.parse('http://localhost/today?date=2026-12-25')),
      );

      final res = await today_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.ok);
      final body = jsonDecode(await res.body()) as Map<String, dynamic>;
      expect((body['overdue'] as List).length, 1);
      expect((body['events'] as List).length, 1);
      expect((body['habits'] as List).length, 1);
      expect((body['countdowns'] as List).length, 1);
      expect((body['completed'] as List).length, 1);
      expect((body['counts'] as Map)['activeTotal'], 3);
    });

    test('GET /calendar/feed combines events, habitOccurrences, and countdownOccurrences', () async {
      final list = CalendarList(
        id: 'list_1',
        ownerId: 'user_1',
        name: 'Work',
        createdAt: now,
        updatedAt: now,
      );
      final habit = Habit(
        id: 'h_1',
        ownerId: 'user_1',
        name: 'Read',
        startDate: DateTime.utc(2026, 12, 20),
        reminders: const ['08:55'],
        createdAt: now,
        updatedAt: now,
      );
      final countdown = Countdown(
        id: 'cd_1',
        ownerId: 'user_1',
        name: 'Birthday',
        targetDate: DateTime.utc(2026, 12, 25),
        createdAt: now,
        updatedAt: now,
      );

      when(() => listRepo.getLists('user_1')).thenAnswer((_) async => [list]);
      when(
        () => eventRepo.getEvents(
          ownerId: 'user_1',
          type: null,
          listIds: ['list_1'],
          from: DateTime.utc(2026, 12, 25),
          to: DateTime.utc(2026, 12, 25, 23, 59),
        ),
      ).thenAnswer((_) async => []);
      when(() => habitRepo.getHabits('user_1'))
          .thenAnswer((_) async => [habit]);
      when(
        () => habitRepo.getLogsForOwner(
          'user_1',
          fromKey: '2026-12-25',
          toKey: '2026-12-25',
        ),
      ).thenAnswer((_) async => []);
      when(() => countdownRepo.getCountdowns('user_1'))
          .thenAnswer((_) async => [countdown]);

      final ctx = buildContext(
        Request.get(
          Uri.parse(
            'http://localhost/calendar/feed?from=2026-12-25T00:00:00Z&to=2026-12-25T23:59:00Z',
          ),
        ),
      );

      final res = await calendar_feed_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.ok);
      final body = jsonDecode(await res.body()) as Map<String, dynamic>;
      expect((body['habitOccurrences'] as List).length, 1);
      expect((body['countdownOccurrences'] as List).length, 1);
    });
  });

  group('Events, Habits & Countdowns CRUD routes', () {
    test('POST /events defaults task to Inbox and persists priority/tags/reminders', () async {
      final inbox = CalendarList(
        id: 'list_inbox',
        ownerId: 'user_1',
        name: 'Inbox',
        isInbox: true,
        createdAt: now,
        updatedAt: now,
      );
      when(() => listRepo.ensureInboxList('user_1'))
          .thenAnswer((_) async => inbox);
      when(() => eventRepo.createEvent(any())).thenAnswer((invocation) async {
        final e = invocation.positionalArguments.first as Event;
        return e.copyWith(id: 'evt_new');
      });

      final ctx = buildContext(
        Request.post(
          Uri.parse('http://localhost/events'),
          body: jsonEncode({
            'title': 'Pick up package',
            'type': 'task',
            'priority': 'high',
            'tags': ['errand'],
            'reminders': [
              {'offsetMinutes': 0},
            ],
          }),
        ),
      );

      final res = await events_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.created);
      final body = jsonDecode(await res.body()) as Map<String, dynamic>;
      expect(body['listId'], 'list_inbox');
      expect(body['type'], 'task');
      expect(body['priority'], 'high');
      expect(body['tags'], ['errand']);
      expect((body['reminders'] as List).length, 1);
    });

    test('POST /events/postpone reschedules overdue items', () async {
      final postponed = Event(
        id: 'evt_1',
        ownerId: 'user_1',
        listId: 'list_1',
        title: 'Gym time',
        type: EventType.task,
        startDateTime: DateTime.utc(2026, 12, 26),
        createdAt: now,
        updatedAt: now,
      );
      when(
        () => eventRepo.postponeEvents(
          ownerId: 'user_1',
          targetDate: DateTime.utc(2026, 12, 26),
        ),
      ).thenAnswer((_) async => [postponed]);

      final ctx = buildContext(
        Request.post(
          Uri.parse('http://localhost/events/postpone'),
          body: jsonEncode({'targetDateKey': '2026-12-26'}),
        ),
      );

      final res = await events_postpone_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.ok);
      final body = jsonDecode(await res.body()) as Map<String, dynamic>;
      expect(body['updatedCount'], 1);
    });

    test('POST /habits and POST /habits/:id/logs create and log habit', () async {
      when(() => habitRepo.createHabit(any())).thenAnswer((invocation) async {
        final h = invocation.positionalArguments.first as Habit;
        return h.copyWith(id: 'hab_new');
      });

      final createCtx = buildContext(
        Request.post(
          Uri.parse('http://localhost/habits'),
          body: jsonEncode({
            'name': 'Drink Water',
            'section': 'Morning',
            'reminders': ['09:00', '12:00'],
            'goal': {'type': 'reachAmount', 'targetAmount': 3, 'unit': 'Cup'},
          }),
        ),
      );
      final createRes = await habits_route.onRequest(createCtx);
      expect(createRes.statusCode, HttpStatus.created);

      final habit = Habit(
        id: 'hab_new',
        ownerId: 'user_1',
        name: 'Drink Water',
        startDate: DateTime.utc(2026, 12, 20),
        goal: const HabitGoal(
          type: HabitGoalType.reachAmount,
          targetAmount: 3,
          unit: 'Cup',
        ),
        createdAt: now,
        updatedAt: now,
      );
      final log = HabitLog(
        id: 'log_1',
        habitId: 'hab_new',
        ownerId: 'user_1',
        dateKey: '2026-12-25',
        value: 3,
        completed: true,
        createdAt: now,
        updatedAt: now,
      );
      when(() => habitRepo.getHabitById('hab_new', 'user_1'))
          .thenAnswer((_) async => habit);
      when(
        () => habitRepo.upsertHabitLog(
          habit: habit,
          ownerId: 'user_1',
          dateKey: '2026-12-25',
          incrementBy: 3,
        ),
      ).thenAnswer((_) async => log);
      when(() => habitRepo.getLogsForHabit('hab_new', 'user_1'))
          .thenAnswer((_) async => [log]);

      final logCtx = buildContext(
        Request.post(
          Uri.parse('http://localhost/habits/hab_new/logs'),
          body: jsonEncode({'dateKey': '2026-12-25', 'incrementBy': 3}),
        ),
      );
      final logRes = await habit_logs_route.onRequest(logCtx, 'hab_new');
      expect(logRes.statusCode, HttpStatus.ok);
      final logBody = jsonDecode(await logRes.body()) as Map<String, dynamic>;
      expect(logBody['currentStreak'], 1);
    });

    test('POST /countdowns creates and enriches countdown', () async {
      when(() => countdownRepo.createCountdown(any())).thenAnswer(
        (invocation) async {
          final c = invocation.positionalArguments.first as Countdown;
          return c.copyWith(id: 'cd_new');
        },
      );

      final ctx = buildContext(
        Request.post(
          Uri.parse('http://localhost/countdowns'),
          body: jsonEncode({
            'name': 'Anniversary',
            'targetDate': '2027-01-01',
            'type': 'anniversary',
            'repeatRule': 'YEARLY',
            'showAge': true,
          }),
        ),
      );
      final res = await countdowns_route.onRequest(ctx);
      expect(res.statusCode, HttpStatus.created);
      final body = jsonDecode(await res.body()) as Map<String, dynamic>;
      expect(body['type'], 'anniversary');
      expect(body.containsKey('daysDelta'), isTrue);
    });
  });
}
