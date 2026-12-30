import 'package:axes_server/data_sources/mongo_data_source.dart';
import 'package:axes_server/models/event.dart';
import 'package:axes_server/services/recurrence_service.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Persistence layer for unified Events and Tasks.
class EventRepository {
  /// Creates an [EventRepository].
  EventRepository({RecurrenceService? recurrenceService})
      : _recurrenceService = recurrenceService ?? RecurrenceService();

  DbCollection get _events => MongoDataSource.db.collection('events');
  final RecurrenceService _recurrenceService;

  /// Queries events/tasks owned by [ownerId] with filters and recurrence.
  Future<List<Event>> getEvents({
    required String ownerId,
    EventType? type,
    List<String>? listIds,
    DateTime? from,
    DateTime? to,
    bool? isCompleted,
    bool? overdueOnly,
    bool? unscheduledOnly,
    String? tag,
    EventPriority? priority,
    DateTime? overdueBefore,
    bool expandRecurrence = true,
  }) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return [];

    final selector = where.eq('ownerId', ownerOid).eq('deletedAt', null);

    if (type != null) {
      selector.eq('type', type.name);
    }
    if (isCompleted != null) {
      selector.eq('isCompleted', isCompleted);
    }
    if (priority != null) {
      selector.eq('priority', priority.name);
    }
    if (tag != null && tag.isNotEmpty) {
      selector.eq('tags', tag);
    }
    if (listIds != null && listIds.isNotEmpty) {
      final parsedIds =
          listIds.map(tryParseObjectId).whereType<ObjectId>().toList();
      if (parsedIds.isEmpty) return [];
      selector.oneFrom('listId', parsedIds);
    }
    if (unscheduledOnly ?? false) {
      selector.eq('startDateTime', null);
    }

    selector.sortBy('startDateTime');
    final docs = await _events.find(selector).toList();
    final allEvents = docs.map(_fromDoc).toList();

    var filtered = allEvents;

    if (overdueOnly ?? false) {
      final cutoff = (overdueBefore ?? _startOfTodayUtc()).toUtc();
      filtered = filtered.where((e) => isEventOverdue(e, cutoff)).toList();
    }

    if (from != null && to != null) {
      filtered = _filterAndExpandRange(
        filtered,
        from: from.toUtc(),
        to: to.toUtc(),
        expandRecurrence: expandRecurrence,
      );
    } else if (from != null || to != null) {
      final f = from?.toUtc();
      final t = to?.toUtc();
      filtered = filtered.where((e) {
        final s = e.startDateTime;
        if (s == null) return false;
        final end = e.endDateTime ?? s;
        if (f != null && end.isBefore(f)) return false;
        if (t != null && s.isAfter(t)) return false;
        return true;
      }).toList();
    }

    filtered.sort((a, b) {
      final aStart = a.startDateTime;
      final bStart = b.startDateTime;
      if (aStart == null && bStart == null) {
        return b.createdAt.compareTo(a.createdAt);
      }
      if (aStart == null) return 1;
      if (bStart == null) return -1;
      return aStart.compareTo(bStart);
    });

    return filtered;
  }

  /// Returns whether [event] is incomplete and due before [cutoffUtc].
  static bool isEventOverdue(Event event, DateTime cutoffUtc) {
    if (event.isCompleted || event.startDateTime == null) return false;
    final start = event.startDateTime!.toUtc();
    final effectiveEnd = (event.endDateTime ?? start).toUtc();
    return effectiveEnd.isBefore(cutoffUtc);
  }

  List<Event> _filterAndExpandRange(
    List<Event> events, {
    required DateTime from,
    required DateTime to,
    required bool expandRecurrence,
  }) {
    final exceptionsByBase = <String, List<DateTime>>{};
    for (final e in events) {
      if (e.isException &&
          e.baseEventId != null &&
          e.recurrenceExceptionDate != null) {
        exceptionsByBase
            .putIfAbsent(e.baseEventId!, () => [])
            .add(e.recurrenceExceptionDate!.toUtc());
      }
    }

    final result = <Event>[];
    for (final event in events) {
      final start = event.startDateTime?.toUtc();
      if (start == null) continue;

      final hasRecurrence =
          event.recurrenceRule != null && event.recurrenceRule!.isNotEmpty;

      if (hasRecurrence && expandRecurrence && !event.isException) {
        if (!start.isAfter(to)) {
          result.addAll(
            _recurrenceService.expandRecurringEvent(
              masterEvent: event,
              rangeStart: from,
              rangeEnd: to,
              exceptions: exceptionsByBase[event.id] ?? const [],
            ),
          );
        }
      } else {
        final end = (event.endDateTime ?? start).toUtc();
        if (!start.isAfter(to) && !end.isBefore(from)) {
          result.add(event);
        }
      }
    }
    return result;
  }

  /// Finds a single non-deleted event/task owned by [ownerId].
  Future<Event?> getEventById(String id, String ownerId) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return null;

    final data = await _events.findOne(
      where.id(oid).eq('ownerId', ownerOid).eq('deletedAt', null),
    );
    if (data == null) return null;
    return _fromDoc(data);
  }

  /// Inserts a new [Event] or task into MongoDB.
  Future<Event> createEvent(Event event) async {
    final id = ObjectId();
    final now = DateTime.now().toUtc();
    final ownerOid = ObjectId.parse(event.ownerId);
    final listOid = ObjectId.parse(event.listId);

    final created = event.copyWith(
      id: id.oid,
      createdAt: now,
      updatedAt: now,
      completedAt:
          event.isCompleted ? (event.completedAt ?? now) : event.completedAt,
    );

    final json = created.toJson();
    json['_id'] = id;
    json['ownerId'] = ownerOid;
    json['listId'] = listOid;
    json['createdAt'] = now;
    json['updatedAt'] = now;
    if (created.startDateTime != null) {
      json['startDateTime'] = created.startDateTime!.toUtc();
    }
    if (created.endDateTime != null) {
      json['endDateTime'] = created.endDateTime!.toUtc();
    }
    if (created.completedAt != null) {
      json['completedAt'] = created.completedAt!.toUtc();
    }
    if (created.recurrenceExceptionDate != null) {
      json['recurrenceExceptionDate'] =
          created.recurrenceExceptionDate!.toUtc();
    }

    await _events.insertOne(json);
    return created;
  }

  /// Updates an existing event/task owned by [ownerId].
  /// Also supports synthetic recurring occurrence IDs (`<baseId>_<isoDate>`)
  /// by creating or updating the matching exception document.
  Future<Event?> updateEvent(
    String id,
    String ownerId,
    Map<String, dynamic> updates,
  ) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return null;

    var resolvedId = id;
    var oid = tryParseObjectId(id);
    if (oid == null) {
      final sepIdx = id.indexOf('_');
      if (sepIdx <= 0) return null;
      final baseId = id.substring(0, sepIdx);
      final rawIso = id.substring(sepIdx + 1);
      final occDate = tryParseDateTime(rawIso)?.toUtc();
      if (tryParseObjectId(baseId) == null || occDate == null) return null;

      final master = await getEventById(baseId, ownerId);
      if (master == null) return null;

      final dayStart = DateTime.utc(occDate.year, occDate.month, occDate.day);
      final dayEnd = dayStart.add(const Duration(days: 1));
      final existingExceptionDoc = await _events.findOne(
        where
            .eq('ownerId', ownerOid)
            .eq('deletedAt', null)
            .eq('isException', true)
            .eq('baseEventId', baseId)
            .gte('recurrenceExceptionDate', dayStart)
            .lt('recurrenceExceptionDate', dayEnd),
      );
      if (existingExceptionDoc != null) {
        final existingEx = _fromDoc(existingExceptionDoc);
        resolvedId = existingEx.id;
        oid = tryParseObjectId(resolvedId);
      } else {
        final duration =
            master.startDateTime != null && master.endDateTime != null
                ? master.endDateTime!.difference(master.startDateTime!)
                : null;
        final materialized = await createEvent(
          master.copyWith(
            id: '',
            startDateTime: occDate,
            endDateTime: duration != null ? occDate.add(duration) : null,
            recurrenceRule: null,
            isException: true,
            baseEventId: master.id,
            recurrenceExceptionDate: occDate,
          ),
        );
        resolvedId = materialized.id;
        oid = tryParseObjectId(resolvedId);
      }
      if (oid == null) return null;
    }

    final existing = await getEventById(resolvedId, ownerId);
    if (existing == null) return null;

    final now = DateTime.now().toUtc();
    final modifier = modify.set('updatedAt', now);

    const directFields = [
      'type',
      'priority',
      'title',
      'description',
      'location',
      'hasTime',
      'allDay',
      'timezone',
      'tags',
      'subtasks',
      'attachments',
      'isNote',
      'baseEventId',
      'recurrenceRule',
      'isException',
      'reminders',
    ];

    for (final field in directFields) {
      if (updates.containsKey(field)) {
        modifier.set(field, updates[field]);
      }
    }

  if (updates.containsKey('listId') && updates['listId'] is String) {
      final listOid = tryParseObjectId(updates['listId'] as String);
      if (listOid == null) {
        throw const FormatException('Invalid listId');
      }
      modifier.set('listId', listOid);
    }

    const dateFields = [
      'startDateTime',
      'endDateTime',
      'recurrenceExceptionDate',
      'completedAt',
    ];
    for (final field in dateFields) {
      if (updates.containsKey(field)) {
        final raw = updates[field];
        modifier.set(field, raw == null ? null : tryParseDateTime(raw));
      }
    }

    if (updates.containsKey('isCompleted') && updates['isCompleted'] is bool) {
      final completed = updates['isCompleted'] as bool;
      modifier.set('isCompleted', completed);
      if (!updates.containsKey('completedAt')) {
        modifier.set('completedAt', completed ? now : null);
      }
    }

    await _events.updateOne(
      where.id(oid).eq('ownerId', ownerOid).eq('deletedAt', null),
      modifier,
    );
    return getEventById(resolvedId, ownerId);
  }

  /// Moves selected (or all overdue) events/tasks to [targetDate].
  Future<List<Event>> postponeEvents({
    required String ownerId,
    required DateTime targetDate,
    List<String>? eventIds,
    DateTime? overdueBefore,
  }) async {
    final targetEvents = (eventIds != null && eventIds.isNotEmpty)
        ? await _getEventsByIds(ownerId, eventIds)
        : await getEvents(
            ownerId: ownerId,
            overdueOnly: true,
            overdueBefore: overdueBefore,
            expandRecurrence: false,
          );

    final updated = <Event>[];
    final targetUtc = targetDate.toUtc();

    for (final event in targetEvents) {
      final currentStart = event.startDateTime?.toUtc();
      final newStart = currentStart != null && event.hasTime
          ? DateTime.utc(
              targetUtc.year,
              targetUtc.month,
              targetUtc.day,
              currentStart.hour,
              currentStart.minute,
              currentStart.second,
            )
          : DateTime.utc(targetUtc.year, targetUtc.month, targetUtc.day);

      DateTime? newEnd;
      if (event.endDateTime != null && currentStart != null) {
        final duration = event.endDateTime!.toUtc().difference(currentStart);
        newEnd = newStart.add(duration);
      }

      final res = await updateEvent(event.id, ownerId, {
        'startDateTime': newStart,
        if (newEnd != null) 'endDateTime': newEnd,
      });
      if (res != null) updated.add(res);
    }

    return updated;
  }

  Future<List<Event>> _getEventsByIds(
    String ownerId,
    List<String> ids,
  ) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return [];
    final oids = ids.map(tryParseObjectId).whereType<ObjectId>().toList();
    if (oids.isEmpty) return [];

    final docs = await _events
        .find(
          where
              .eq('ownerId', ownerOid)
              .eq('deletedAt', null)
              .oneFrom('_id', oids),
        )
        .toList();
    return docs.map(_fromDoc).toList();
  }

  /// Soft-deletes an event/task owned by [ownerId].
  Future<bool> deleteEvent(String id, String ownerId) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return false;

    final result = await _events.updateOne(
      where.id(oid).eq('ownerId', ownerOid).eq('deletedAt', null),
      modify.set('deletedAt', DateTime.now().toUtc()),
    );
    return result.nModified > 0;
  }

  DateTime _startOfTodayUtc() {
    final now = DateTime.now().toUtc();
    return DateTime.utc(now.year, now.month, now.day);
  }

  Event _fromDoc(Map<String, dynamic> doc) {
    final sanitized = sanitizeMongoDocument(
      doc,
      objectIdFields: const ['_id', 'ownerId', 'listId'],
      dateFields: const [
        'startDateTime',
        'endDateTime',
        'completedAt',
        'recurrenceExceptionDate',
        'createdAt',
        'updatedAt',
        'deletedAt',
      ],
    );
    // Support legacy docs that stored `calendarId` before the Lists refactor.
    if (!sanitized.containsKey('listId') && sanitized['calendarId'] != null) {
      final raw = sanitized['calendarId'];
      sanitized['listId'] = raw is ObjectId ? raw.oid : raw.toString();
    }
    return Event.fromJson(sanitized);
  }
}
