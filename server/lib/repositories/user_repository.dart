import 'package:axes_server/data_sources/mongo_data_source.dart';
import 'package:axes_server/models/user.dart';
import 'package:axes_server/models/user_preferences.dart';
import 'package:axes_server/utils/mongo_helpers.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Persistence layer for user accounts and settings.
class UserRepository {
  DbCollection get _users => MongoDataSource.db.collection('users');

  /// Finds a user by normalized email address.
  Future<User?> findByEmail(String email) async {
    final normalized = email.trim().toLowerCase();
    final data = await _users.findOne(where.eq('email', normalized));
    if (data == null) return null;
    return _fromDoc(data);
  }

  /// Finds a user by string ObjectId [id].
  Future<User?> findById(String id) async {
    final oid = tryParseObjectId(id);
    if (oid == null) return null;
    final data = await _users.findOne(where.id(oid));
    if (data == null) return null;
    return _fromDoc(data);
  }

  /// Creates and persists a new user account.
  Future<User> createUser({
    required String email,
    required String passwordHash,
    String name = '',
    String timezone = 'UTC',
  }) async {
    final id = ObjectId();
    final now = DateTime.now().toUtc();
    final normalizedEmail = email.trim().toLowerCase();
    final resolvedName =
        name.trim().isNotEmpty ? name.trim() : normalizedEmail.split('@').first;

    final user = User(
      id: id.oid,
      email: normalizedEmail,
      passwordHash: passwordHash,
      name: resolvedName,
      timezone: timezone,
      createdAt: now,
      updatedAt: now,
    );

    final json = user.toJson();
    json['_id'] = id;
    json['preferences'] = user.preferences.toJson();
    json['createdAt'] = now;
    json['updatedAt'] = now;

    await _users.insertOne(json);
    return user;
  }

  /// Updates profile and/or preferences fields for user [id].
  Future<User?> updateUser(
    String id, {
    String? name,
    String? avatarUrl,
    bool clearAvatar = false,
    String? timezone,
    Map<String, dynamic>? preferencesPatch,
  }) async {
    final existing = await findById(id);
    if (existing == null) return null;

    final oid = ObjectId.parse(id);
    final now = DateTime.now().toUtc();
    final modifier = modify.set('updatedAt', now);

    if (name != null) {
      modifier.set('name', name.trim());
    }
    if (clearAvatar) {
      modifier.set('avatarUrl', null);
    } else if (avatarUrl != null) {
      modifier.set('avatarUrl', avatarUrl);
    }
    if (timezone != null && timezone.trim().isNotEmpty) {
      modifier.set('timezone', timezone.trim());
    }
    if (preferencesPatch != null && preferencesPatch.isNotEmpty) {
      final merged = _mergePreferences(existing.preferences, preferencesPatch);
      modifier.set('preferences', merged.toJson());
    }

    await _users.updateOne(where.id(oid), modifier);
    return findById(id);
  }

  UserPreferences _mergePreferences(
    UserPreferences current,
    Map<String, dynamic> patch,
  ) {
    final currentMap = current.toJson();
    final mergedMap = <String, dynamic>{...currentMap};

    for (final entry in patch.entries) {
      if (entry.key == 'extra' && entry.value is Map) {
        final existingExtra = Map<String, dynamic>.from(current.extra)
          ..addAll(Map<String, dynamic>.from(entry.value as Map));
        mergedMap['extra'] = existingExtra;
      } else {
        mergedMap[entry.key] = entry.value;
      }
    }

    return UserPreferences.fromJson(mergedMap);
  }

  User _fromDoc(Map<String, dynamic> doc) {
    final sanitized = sanitizeMongoDocument(
      doc,
    );
    return User.fromJson(sanitized);
  }
}
