import 'package:axes_server/data_sources/mongo_data_source.dart';
import 'package:axes_server/models/countdown.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Persistence layer for user [Countdown] records.
class CountdownRepository {
  DbCollection get _countdowns => MongoDataSource.db.collection('countdowns');

  /// Returns all countdowns owned by [ownerId], sorted by targetDate.
  Future<List<Countdown>> getCountdowns(String ownerId) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return [];

    final docs = await _countdowns
        .find(where.eq('ownerId', ownerOid).sortBy('targetDate'))
        .toList();
    return docs.map(_fromDoc).toList();
  }

  /// Finds a single countdown by [id] owned by [ownerId].
  Future<Countdown?> getCountdownById(String id, String ownerId) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return null;

    final doc = await _countdowns.findOne(
      where.id(oid).eq('ownerId', ownerOid),
    );
    if (doc == null) return null;
    return _fromDoc(doc);
  }

  /// Creates and stores a new [Countdown].
  Future<Countdown> createCountdown(Countdown countdown) async {
    final id = ObjectId();
    final ownerOid = ObjectId.parse(countdown.ownerId);
    final now = DateTime.now().toUtc();

    final created = countdown.copyWith(
      id: id.oid,
      createdAt: now,
      updatedAt: now,
    );

    final json = created.toJson();
    json['_id'] = id;
    json['ownerId'] = ownerOid;
    json['targetDate'] = created.targetDate.toUtc();
    json['createdAt'] = now;
    json['updatedAt'] = now;

    await _countdowns.insertOne(json);
    return created;
  }

  /// Updates mutable attributes of a countdown owned by [ownerId].
  Future<Countdown?> updateCountdown(
    String id,
    String ownerId,
    Map<String, dynamic> updates,
  ) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return null;

    final existing = await getCountdownById(id, ownerId);
    if (existing == null) return null;

    final modifier = modify.set('updatedAt', DateTime.now().toUtc());

    const directFields = [
      'name',
      'icon',
      'color',
      'type',
      'timerMode',
      'repeatRule',
      'reminders',
      'constantReminder',
      'showAge',
      'showInSmartList',
    ];
    for (final field in directFields) {
      if (updates.containsKey(field)) {
        modifier.set(field, updates[field]);
      }
    }

    if (updates.containsKey('targetDate')) {
      final parsed = tryParseDateTime(updates['targetDate']) ??
          tryParseDateKey(updates['targetDate'] as String?);
      if (parsed == null) throw const FormatException('Invalid targetDate');
      modifier.set('targetDate', parsed);
    }

    await _countdowns.updateOne(
      where.id(oid).eq('ownerId', ownerOid),
      modifier,
    );
    return getCountdownById(id, ownerId);
  }

  /// Deletes a countdown owned by [ownerId].
  Future<bool> deleteCountdown(String id, String ownerId) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return false;

    final result = await _countdowns.deleteOne(
      where.id(oid).eq('ownerId', ownerOid),
    );
    return result.nRemoved > 0;
  }

  Countdown _fromDoc(Map<String, dynamic> doc) {
    final sanitized = sanitizeMongoDocument(
      doc,
      objectIdFields: const ['_id', 'ownerId'],
      dateFields: const ['targetDate', 'createdAt', 'updatedAt'],
    );
    return Countdown.fromJson(sanitized);
  }
}
