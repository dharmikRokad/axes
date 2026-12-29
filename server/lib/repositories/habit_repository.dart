import 'package:axes_server/data_sources/mongo_data_source.dart';
import 'package:axes_server/models/habit.dart';
import 'package:axes_server/models/habit_log.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Persistence layer for user [Habit] definitions and daily [HabitLog] entries.
class HabitRepository {
  DbCollection get _habits => MongoDataSource.db.collection('habits');
  DbCollection get _logs => MongoDataSource.db.collection('habit_logs');

  /// Returns habits owned by [ownerId].
  Future<List<Habit>> getHabits(
    String ownerId, {
    bool includeArchived = false,
  }) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return [];

    final selector = where.eq('ownerId', ownerOid);
    if (!includeArchived) {
      selector.eq('archived', false);
    }
    selector.sortBy('sortOrder').sortBy('createdAt');

    final docs = await _habits.find(selector).toList();
    return docs.map(_habitFromDoc).toList();
  }

  /// Finds a single habit by [id] owned by [ownerId].
  Future<Habit?> getHabitById(String id, String ownerId) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return null;

    final doc = await _habits.findOne(where.id(oid).eq('ownerId', ownerOid));
    if (doc == null) return null;
    return _habitFromDoc(doc);
  }

  /// Creates and stores a new [Habit].
  Future<Habit> createHabit(Habit habit) async {
    final id = ObjectId();
    final ownerOid = ObjectId.parse(habit.ownerId);
    final now = DateTime.now().toUtc();

    final created = habit.copyWith(
      id: id.oid,
      createdAt: now,
      updatedAt: now,
    );

    final json = created.toJson();
    json['_id'] = id;
    json['ownerId'] = ownerOid;
    json['startDate'] = created.startDate.toUtc();
    json['createdAt'] = now;
    json['updatedAt'] = now;

    await _habits.insertOne(json);
    return created;
  }

  /// Updates mutable properties of a habit owned by [ownerId].
  Future<Habit?> updateHabit(
    String id,
    String ownerId,
    Map<String, dynamic> updates,
  ) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return null;

    final existing = await getHabitById(id, ownerId);
    if (existing == null) return null;

    final modifier = modify.set('updatedAt', DateTime.now().toUtc());

    const directFields = [
      'name',
      'description',
      'icon',
      'color',
      'section',
      'frequencyType',
      'weekDays',
      'intervalDays',
      'weeklyTarget',
      'goalDays',
      'reminders',
      'constantReminder',
      'autoPopupLog',
      'showInCalendar',
      'archived',
      'sortOrder',
    ];

    for (final field in directFields) {
      if (updates.containsKey(field)) {
        modifier.set(field, updates[field]);
      }
    }

    if (updates.containsKey('startDate')) {
      final parsed = tryParseDateTime(updates['startDate']);
      if (parsed == null) throw const FormatException('Invalid startDate');
      modifier.set('startDate', parsed);
    }

    if (updates.containsKey('goal') && updates['goal'] is Map) {
      final merged = {
        ...existing.goal.toJson(),
        ...Map<String, dynamic>.from(updates['goal'] as Map),
      };
      modifier.set('goal', HabitGoal.fromJson(merged).toJson());
    }

    await _habits.updateOne(where.id(oid).eq('ownerId', ownerOid), modifier);
    return getHabitById(id, ownerId);
  }

  /// Deletes a habit and all associated daily logs.
  Future<bool> deleteHabit(String id, String ownerId) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return false;

    final result = await _habits.deleteOne(
      where.id(oid).eq('ownerId', ownerOid),
    );
    if (result.nRemoved == 0) return false;

    await _logs.deleteMany(where.eq('habitId', oid).eq('ownerId', ownerOid));
    return true;
  }

  /// Returns logs for [habitId] optionally bounded by `[fromKey, toKey]`.
  Future<List<HabitLog>> getLogsForHabit(
    String habitId,
    String ownerId, {
    String? fromKey,
    String? toKey,
  }) async {
    final habitOid = tryParseObjectId(habitId);
    final ownerOid = tryParseObjectId(ownerId);
    if (habitOid == null || ownerOid == null) return [];

    final selector = where
        .eq('habitId', habitOid)
        .eq('ownerId', ownerOid)
        .sortBy('dateKey', descending: true);

    _applyDateKeyBounds(selector, fromKey: fromKey, toKey: toKey);

    final docs = await _logs.find(selector).toList();
    return docs.map(_logFromDoc).toList();
  }

  /// Returns logs for [ownerId] optionally bounded by `[fromKey, toKey]`.
  Future<List<HabitLog>> getLogsForOwner(
    String ownerId, {
    String? fromKey,
    String? toKey,
    List<String>? habitIds,
  }) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return [];

    final selector = where.eq('ownerId', ownerOid);
    if (habitIds != null && habitIds.isNotEmpty) {
      final oids =
          habitIds.map(tryParseObjectId).whereType<ObjectId>().toList();
      if (oids.isEmpty) return [];
      selector.oneFrom('habitId', oids);
    }

    _applyDateKeyBounds(selector, fromKey: fromKey, toKey: toKey);

    final docs = await _logs.find(selector).toList();
    return docs.map(_logFromDoc).toList();
  }

  void _applyDateKeyBounds(
    SelectorBuilder selector, {
    String? fromKey,
    String? toKey,
  }) {
    if (fromKey == null && toKey == null) return;
    final query = <String, dynamic>{};
    if (fromKey != null) query[r'$gte'] = fromKey;
    if (toKey != null) query[r'$lte'] = toKey;
    selector.and(where.raw({'dateKey': query}));
  }

  /// Creates or updates a daily check-in log for [habit] on [dateKey].
  Future<HabitLog> upsertHabitLog({
    required Habit habit,
    required String ownerId,
    required String dateKey,
    double? value,
    double? incrementBy,
    bool? completed,
    String? note,
  }) async {
    final habitOid = ObjectId.parse(habit.id);
    final ownerOid = ObjectId.parse(ownerId);
    final now = DateTime.now().toUtc();

    final existingDoc = await _logs.findOne(
      where
          .eq('habitId', habitOid)
          .eq('ownerId', ownerOid)
          .eq('dateKey', dateKey),
    );
    final existing = existingDoc != null ? _logFromDoc(existingDoc) : null;

    var nextValue = existing?.value ?? 0;
    if (value != null) {
      nextValue = value;
    } else if (incrementBy != null) {
      nextValue = nextValue + incrementBy;
    } else if (completed != null) {
      nextValue = completed ? habit.goal.targetAmount : 0;
    }
    if (nextValue < 0) nextValue = 0;

    final nextCompleted = completed ??
        (habit.goal.type == HabitGoalType.achieveAll
            ? nextValue >= 1
            : nextValue >= habit.goal.targetAmount);

    final nextNote = note ?? existing?.note ?? '';

    if (existing == null) {
      final id = ObjectId();
      final created = HabitLog(
        id: id.oid,
        habitId: habit.id,
        ownerId: ownerId,
        dateKey: dateKey,
        value: nextValue,
        completed: nextCompleted,
        note: nextNote,
        createdAt: now,
        updatedAt: now,
      );

      final json = created.toJson();
      json['_id'] = id;
      json['habitId'] = habitOid;
      json['ownerId'] = ownerOid;
      json['createdAt'] = now;
      json['updatedAt'] = now;

      await _logs.insertOne(json);
      return created;
    }

    await _logs.updateOne(
      where.id(ObjectId.parse(existing.id)),
      modify
          .set('value', nextValue)
          .set('completed', nextCompleted)
          .set('note', nextNote)
          .set('updatedAt', now),
    );

    return existing.copyWith(
      value: nextValue,
      completed: nextCompleted,
      note: nextNote,
      updatedAt: now,
    );
  }

  Habit _habitFromDoc(Map<String, dynamic> doc) {
    final sanitized = sanitizeMongoDocument(
      doc,
      objectIdFields: const ['_id', 'ownerId'],
      dateFields: const ['startDate', 'createdAt', 'updatedAt'],
    );
    return Habit.fromJson(sanitized);
  }

  HabitLog _logFromDoc(Map<String, dynamic> doc) {
    final sanitized = sanitizeMongoDocument(
      doc,
      objectIdFields: const ['_id', 'habitId', 'ownerId'],
    );
    return HabitLog.fromJson(sanitized);
  }
}
