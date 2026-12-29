import 'package:axes_server/data_sources/mongo_data_source.dart';
import 'package:axes_server/models/calendar_list.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Persistence layer for user Lists (calendars/categories).
class ListRepository {
  DbCollection get _lists => MongoDataSource.db.collection('lists');
  DbCollection get _events => MongoDataSource.db.collection('events');

  /// Ensures the user has a default Inbox list, creating one if absent.
  Future<CalendarList> ensureInboxList(String ownerId) async {
    final ownerOid = ObjectId.parse(ownerId);
    final existing = await _lists.findOne(
      where.eq('ownerId', ownerOid).eq('isInbox', true),
    );
    if (existing != null) {
      return _fromDoc(existing);
    }

    return createList(
      ownerId: ownerId,
      name: 'Inbox',
      icon: 'inbox',
      isInbox: true,
    );
  }

  /// Returns all lists owned by [ownerId], ordered with Inbox first.
  Future<List<CalendarList>> getLists(String ownerId) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return [];

    final docs = await _lists
        .find(
          where
              .eq('ownerId', ownerOid)
              .sortBy('isInbox', descending: true)
              .sortBy('sortOrder')
              .sortBy('createdAt'),
        )
        .toList();

    return docs.map(_fromDoc).toList();
  }

  /// Computes incomplete item counts (`listId -> count`) for [ownerId].
  Future<Map<String, int>> getIncompleteItemCounts(String ownerId) async {
    final ownerOid = tryParseObjectId(ownerId);
    if (ownerOid == null) return {};

    final docs = await _events
        .find(
          where
              .eq('ownerId', ownerOid)
              .eq('deletedAt', null)
              .eq('isCompleted', false)
              .fields(['listId']),
        )
        .toList();

    final counts = <String, int>{};
    for (final doc in docs) {
      final rawListId = doc['listId'];
      final listId =
          rawListId is ObjectId ? rawListId.oid : rawListId?.toString();
      if (listId != null && listId.isNotEmpty) {
        counts[listId] = (counts[listId] ?? 0) + 1;
      }
    }
    return counts;
  }

  /// Finds a single list by [id] owned by [ownerId].
  Future<CalendarList?> getListById(String id, String ownerId) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return null;

    final doc = await _lists.findOne(where.id(oid).eq('ownerId', ownerOid));
    if (doc == null) return null;
    return _fromDoc(doc);
  }

  /// Creates and stores a new [CalendarList].
  Future<CalendarList> createList({
    required String ownerId,
    required String name,
    String color = '#3B82F6',
    String icon = 'list',
    ListViewType viewType = ListViewType.list,
    bool isInbox = false,
    bool showInCalendar = true,
    int? sortOrder,
  }) async {
    final id = ObjectId();
    final ownerOid = ObjectId.parse(ownerId);
    final now = DateTime.now().toUtc();
    final resolvedOrder =
        sortOrder ?? (isInbox ? 0 : await _nextSortOrder(ownerOid));

    final list = CalendarList(
      id: id.oid,
      ownerId: ownerId,
      name: name.trim(),
      color: color,
      icon: icon,
      viewType: viewType,
      isInbox: isInbox,
      showInCalendar: showInCalendar,
      sortOrder: resolvedOrder,
      createdAt: now,
      updatedAt: now,
    );

    final json = list.toJson();
    json['_id'] = id;
    json['ownerId'] = ownerOid;
    json['createdAt'] = now;
    json['updatedAt'] = now;

    await _lists.insertOne(json);
    return list;
  }

  Future<int> _nextSortOrder(ObjectId ownerOid) async {
    final count = await _lists.count(where.eq('ownerId', ownerOid));
    return count;
  }

  /// Updates mutable attributes of a list owned by [ownerId].
  Future<CalendarList?> updateList(
    String id,
    String ownerId, {
    String? name,
    String? color,
    String? icon,
    ListViewType? viewType,
    bool? showInCalendar,
    int? sortOrder,
  }) async {
    final oid = tryParseObjectId(id);
    final ownerOid = tryParseObjectId(ownerId);
    if (oid == null || ownerOid == null) return null;

    final existing = await getListById(id, ownerId);
    if (existing == null) return null;

    final modifier = modify.set('updatedAt', DateTime.now().toUtc());
    if (name != null && name.trim().isNotEmpty && !existing.isInbox) {
      modifier.set('name', name.trim());
    }
    if (color != null) modifier.set('color', color);
    if (icon != null) modifier.set('icon', icon);
    if (viewType != null) modifier.set('viewType', viewType.name);
    if (showInCalendar != null) modifier.set('showInCalendar', showInCalendar);
    if (sortOrder != null) modifier.set('sortOrder', sortOrder);

    await _lists.updateOne(
      where.id(oid).eq('ownerId', ownerOid),
      modifier,
    );
    return getListById(id, ownerId);
  }

  /// Deletes a non-Inbox list and soft-deletes its associated events/tasks.
  ///
  /// Returns `false` if not found, or throws [FormatException] for Inbox.
  Future<bool> deleteList(String id, String ownerId) async {
    final existing = await getListById(id, ownerId);
    if (existing == null) return false;
    if (existing.isInbox) {
      throw const FormatException('Default Inbox list cannot be deleted');
    }

    final oid = ObjectId.parse(id);
    final ownerOid = ObjectId.parse(ownerId);

    await _lists.deleteOne(where.id(oid).eq('ownerId', ownerOid));
    await _events.updateMany(
      where.eq('listId', oid).eq('ownerId', ownerOid).eq('deletedAt', null),
      modify.set('deletedAt', DateTime.now().toUtc()),
    );
    return true;
  }

  CalendarList _fromDoc(Map<String, dynamic> doc) {
    final sanitized = sanitizeMongoDocument(
      doc,
      objectIdFields: const ['_id', 'ownerId'],
    );
    return CalendarList.fromJson(sanitized);
  }
}
