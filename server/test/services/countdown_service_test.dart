import 'package:axes_server/models/countdown.dart';
import 'package:axes_server/services/countdown_service.dart';
import 'package:test/test.dart';

void main() {
  final service = CountdownService();
  final createdAt = DateTime.utc(2026, 12);

  group('CountdownService', () {
    test('calculates countdown days left and birthday age', () {
      final birthday = Countdown(
        id: 'cd_1',
        ownerId: 'user_1',
        name: "Dhairy's Birthday",
        targetDate: DateTime.utc(2005, 12, 21),
        type: CountdownType.birthday,
        repeatRule: 'YEARLY',
        showAge: true,
        createdAt: createdAt,
        updatedAt: createdAt,
      );

      final status = service.computeStatus(birthday, DateTime.utc(2026, 12, 25));
      expect(status['effectiveDateKey'], '2027-12-21');
      expect(status['daysDelta'], 361);
      expect(status['label'], 'Days Left');
      expect(status['ageYears'], 22);
    });

    test('calculates countUp days since', () {
      final anniversary = Countdown(
        id: 'cd_2',
        ownerId: 'user_1',
        name: 'Use Axes',
        targetDate: DateTime.utc(2026, 12, 16),
        timerMode: TimerMode.countUp,
        createdAt: createdAt,
        updatedAt: createdAt,
      );

      final status =
          service.computeStatus(anniversary, DateTime.utc(2026, 12, 25));
      expect(status['daysDelta'], 9);
      expect(status['label'], 'Days Since');
    });

    test('evaluates smart list visibility and calendar range expansion', () {
      final newYear = Countdown(
        id: 'cd_3',
        ownerId: 'user_1',
        name: "New Year's Day",
        targetDate: DateTime.utc(2026, 1, 1),
        type: CountdownType.holiday,
        repeatRule: 'YEARLY',
        showInSmartList: 'on_the_day',
        createdAt: createdAt,
        updatedAt: createdAt,
      );

      expect(
        service.isVisibleInSmartList(newYear, DateTime.utc(2026, 12, 25)),
        isFalse,
      );
      expect(
        service.isVisibleInSmartList(newYear, DateTime.utc(2027, 1, 1)),
        isTrue,
      );

      final occurrences = service.expandForCalendarRange(
        countdown: newYear,
        rangeStart: DateTime.utc(2026, 12, 25),
        rangeEnd: DateTime.utc(2027, 1, 5),
      );
      expect(occurrences.length, 1);
      expect(occurrences.first['dateKey'], '2027-01-01');
    });
  });
}
