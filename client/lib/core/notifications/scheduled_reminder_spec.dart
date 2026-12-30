/// Domain classification of the item behind a scheduled reminder.
enum ReminderEntityKind { event, task, habit, countdown }

/// Pure value object describing a single scheduled local notification.
class ScheduledReminderSpec {
  const ScheduledReminderSpec({
    required this.id,
    required this.kind,
    required this.entityId,
    required this.triggerAt,
    required this.title,
    required this.body,
    required this.payload,
    this.highUrgency = false,
  });

  final int id;
  final ReminderEntityKind kind;
  final String entityId;
  final DateTime triggerAt;
  final String title;
  final String body;
  final String payload;
  final bool highUrgency;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ScheduledReminderSpec &&
            other.id == id &&
            other.kind == kind &&
            other.entityId == entityId &&
            other.triggerAt == triggerAt &&
            other.title == title &&
            other.body == body &&
            other.payload == payload &&
            other.highUrgency == highUrgency;
  }

  @override
  int get hashCode => Object.hash(
        id,
        kind,
        entityId,
        triggerAt,
        title,
        body,
        payload,
        highUrgency,
      );

  @override
  String toString() =>
      'ScheduledReminderSpec(id: $id, kind: $kind, triggerAt: $triggerAt, title: $title)';
}
