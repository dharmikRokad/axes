import 'dart:io';

import 'package:dotenv/dotenv.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Singleton wrapper managing the MongoDB database connection and indexes.
class MongoDataSource {
  static Db? _db;
  static bool _indexesEnsured = false;
  static Future<void>? _initFuture;

  /// Whether the underlying MongoDB connection is currently open.
  static bool get isConnected => _db != null && _db!.isConnected;

  /// Connects to MongoDB using `MONGODB_URI` from [env] or platform env
  /// and ensures indexes.
  static Future<void> init({DotEnv? env}) {
    if (isConnected) return Future.value();
    return _initFuture ??= _connect(env: env).whenComplete(() {
      _initFuture = null;
    });
  }

  static Future<void> _connect({DotEnv? env}) async {
    if (isConnected) return;

    final connectionString =
        env?['MONGODB_URI'] ?? Platform.environment['MONGODB_URI'];
    if (connectionString == null || connectionString.isEmpty) {
      throw Exception('MONGODB_URI is not set in environment or .env file');
    }

    if (_db != null) {
      try {
        await _db!.close();
      } catch (_) {}
      _db = null;
    }

    final db = await Db.create(connectionString);
    await db.open();
    _db = db;
    await ensureIndexes();
  }

  /// Creates collections indexes idempotently when connected.
  static Future<void> ensureIndexes() async {
    if (_indexesEnsured || _db == null || !_db!.isConnected) return;

    await _db!.createIndex(
      'users',
      keys: {'email': 1},
      unique: true,
    );
    await _db!.createIndex(
      'lists',
      keys: {'ownerId': 1, 'sortOrder': 1},
    );
    await _db!.createIndex(
      'events',
      keys: {'ownerId': 1, 'startDateTime': 1},
    );
    await _db!.createIndex(
      'events',
      keys: {'ownerId': 1, 'listId': 1, 'isCompleted': 1},
    );
    await _db!.createIndex(
      'events',
      keys: {'ownerId': 1, 'deletedAt': 1},
    );
    await _db!.createIndex(
      'habits',
      keys: {'ownerId': 1, 'archived': 1, 'section': 1},
    );
    await _db!.createIndex(
      'habit_logs',
      keys: {'habitId': 1, 'dateKey': 1},
      unique: true,
    );
    await _db!.createIndex(
      'habit_logs',
      keys: {'ownerId': 1, 'dateKey': 1},
    );
    await _db!.createIndex(
      'countdowns',
      keys: {'ownerId': 1, 'targetDate': 1},
    );

    _indexesEnsured = true;
  }

  /// Returns the active [Db] connection.
  static Db get db {
    if (_db == null || !_db!.isConnected) {
      throw Exception('Database not initialized. Call init() first.');
    }
    return _db!;
  }
}
