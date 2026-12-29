import 'package:axes_server/models/habit.dart';
import 'package:axes_server/models/habit_log.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:test/test.dart';

void main() {
  final service = HabitService();
  final createdAt = DateTime.utc(2026, 12);

  Habit buildHabit({
    HabitFrequencyType frequencyType = HabitFrequencyType.daily,
    List<int> weekDays = const [1, 2, 3, 4, 5, 6, 7],
    int intervalDays = 1,
    int weeklyTarget = 1,
    int? goalDays,
    List<String> reminders = const [],
    bool showInCalendar = true,
  }) {
    return Habit(
      id: 'hab_1',
      ownerId: 'user_1',
      name: 'Drink Water',
      startDate: DateTime.utc(2026, 12, 20),
      frequencyType: frequencyType,
      weekDays: weekDays,
      intervalDays: intervalDays,
      weeklyTarget: weeklyTarget,
      goalDays: goalDays,
      reminders: reminders,
      showInCalendar: showInCalendar,
      goal: const HabitGoal(
        type: HabitGoalType.reachAmount,
        targetAmount: 3,
        unit: 'Cup',
      ),
      createdAt: createdAt,
      updatedAt: createdAt,
    );
  }

  HabitLog buildLog(String dateKey, {bool completed = true, double value = 3}) {
    return HabitLog(
      id: 'log_$dateKey',
      habitId: 'hab_1',
      ownerId: 'user_1',
      dateKey: dateKey,
      value: value,
      completed: completed,
      createdAt: createdAt,
      updatedAt: createdAt,
    );
  }

  group('HabitService', () {
    test('respects weekday mask and goalDays cap', () {
      // 2026-12-20 is Sunday (weekday 7), 2026-12-21 is Monday (weekday 1)
      final habit = buildHabit(
        weekDays: const [1, 3, 5],
        goalDays: 5,
      );
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 19)), isFalse);
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 20)), isFalse);
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 21)), isTrue);
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 23)), isTrue);
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 25)), isFalse);
    });

    test('computes daily streak across non-due gaps and unfinished today', () {
      // Mon, Wed, Fri schedule starting Sun Dec 20
      final habit = buildHabit(weekDays: const [1, 3, 5]);
      final logs = [
        buildLog('2026-12-21'), // Mon
        buildLog('2026-12-23'), // Wed
      ];

      // Fri Dec 25 not checked yet -> keeps active streak of 2 from Mon & Wed
      expect(
        service.calculateCurrentStreak(habit, logs, DateTime.utc(2026, 12, 25)),
        2,
      );

      // Once Fri Dec 25 is completed -> streak becomes 3
      logs.add(buildLog('2026-12-25'));
      expect(
        service.calculateCurrentStreak(habit, logs, DateTime.utc(2026, 12, 25)),
        3,
      );
    });

    test('computes interval habit schedule and streak', () {
      final habit = buildHabit(
        frequencyType: HabitFrequencyType.interval,
        intervalDays: 2,
      );
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 20)), isTrue);
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 21)), isFalse);
      expect(service.isHabitDueOnDate(habit, DateTime.utc(2026, 12, 22)), isTrue);

      final logs = [
        buildLog('2026-12-20'),
        buildLog('2026-12-22'),
        buildLog('2026-12-24'),
      ];
      expect(
        service.calculateCurrentStreak(habit, logs, DateTime.utc(2026, 12, 24)),
        3,
      );
    });

    test('expands calendar occurrences at reminder times and all-day', () {
      final timedHabit = buildHabit(reminders: const ['08:55', '13:00']);
      final occurrences = service.expandHabitCalendarOccurrences(
        habit: timedHabit,
        rangeStart: DateTime.utc(2026, 12, 25),
        rangeEnd: DateTime.utc(2026, 12, 25, 23, 59),
        logsByDateKey: {'2026-12-25': buildLog('2026-12-25', completed: true)},
      );

      expect(occurrences.length, 2);
      expect(occurrences[0]['reminderTime'], '08:55');
      expect(occurrences[0]['allDay'], isFalse);
      expect(occurrences[0]['completed'], isTrue);
      expect(occurrences[1]['reminderTime'], '13:00');

      final allDayHabit = buildHabit(reminders: const []);
      final allDayOccurrences = service.expandHabitCalendarOccurrences(
        habit: allDayHabit,
        rangeStart: DateTime.utc(2026, 12, 25),
        rangeEnd: DateTime.utc(2026, 12, 25, 23, 59),
      );
      expect(allDayOccurrences.length, 1);
      expect(allDayOccurrences.first['allDay'], isTrue);
    });
  });
}
