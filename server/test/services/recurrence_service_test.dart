import 'package:axes_server/models/event.dart';
import 'package:axes_server/models/recurrence_rule.dart';
import 'package:axes_server/services/recurrence_service.dart';
import 'package:test/test.dart';

void main() {
  final service = RecurrenceService();
  final createdAt = DateTime.utc(2026, 12);

  Event buildEvent({
    required DateTime? start,
    DateTime? end,
    String? rrule,
    EventType type = EventType.event,
  }) {
    return Event(
      id: 'evt_1',
      ownerId: 'user_1',
      listId: 'list_1',
      title: 'Standup',
      type: type,
      startDateTime: start,
      endDateTime: end,
      recurrenceRule: rrule,
      createdAt: createdAt,
      updatedAt: createdAt,
    );
  }

  group('RecurrenceRule', () {
    test('parses and formats RRULE round-trip', () {
      final rule = RecurrenceRule.fromRRULE(
        'FREQ=WEEKLY;INTERVAL=2;COUNT=5;BYDAY=MO,WE,FR',
      );
      expect(rule.frequency, Frequency.weekly);
      expect(rule.interval, 2);
      expect(rule.count, 5);
      expect(rule.byWeekDay, [1, 3, 5]);
      expect(
        rule.toRRULE(),
        'FREQ=WEEKLY;INTERVAL=2;COUNT=5;BYDAY=MO,WE,FR',
      );
    });
  });

  group('RecurrenceService', () {
    test('returns unscheduled task as-is', () {
      final task = buildEvent(
        start: null,
        rrule: 'FREQ=DAILY',
        type: EventType.task,
      );
      final expanded = service.expandRecurringEvent(
        masterEvent: task,
        rangeStart: DateTime.utc(2026, 12),
        rangeEnd: DateTime.utc(2026, 12, 31),
      );
      expect(expanded, [task]);
    });

    test('expands recurring event started before rangeStart and skips exceptions', () {
      final master = buildEvent(
        start: DateTime.utc(2026, 11, 28, 9),
        end: DateTime.utc(2026, 11, 28, 9, 30),
        rrule: 'FREQ=DAILY;INTERVAL=1',
      );
      final expanded = service.expandRecurringEvent(
        masterEvent: master,
        rangeStart: DateTime.utc(2026, 12),
        rangeEnd: DateTime.utc(2026, 12, 4),
        exceptions: [DateTime.utc(2026, 12, 2)],
      );

      expect(
        expanded.map((e) => e.startDateTime).toList(),
        [
          DateTime.utc(2026, 12, 1, 9),
          DateTime.utc(2026, 12, 3, 9),
        ],
      );
      expect(expanded.first.baseEventId, 'evt_1');
      expect(expanded.first.endDateTime, DateTime.utc(2026, 12, 1, 9, 30));
    });

    test('clamps monthly recurrence on day 31 across shorter months', () {
      final master = buildEvent(
        start: DateTime.utc(2026, 1, 31, 10),
        end: DateTime.utc(2026, 1, 31, 11),
        rrule: 'FREQ=MONTHLY;COUNT=3',
      );
      final expanded = service.expandRecurringEvent(
        masterEvent: master,
        rangeStart: DateTime.utc(2026),
        rangeEnd: DateTime.utc(2026, 4),
      );

      expect(
        expanded.map((e) => e.startDateTime).toList(),
        [
          DateTime.utc(2026, 1, 31, 10),
          DateTime.utc(2026, 2, 28, 10),
          DateTime.utc(2026, 3, 31, 10),
        ],
      );
    });
  });
}
