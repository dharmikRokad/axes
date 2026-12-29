import 'package:mongo_dart/mongo_dart.dart';

/// Parses a 24-character hex string into an [ObjectId], or `null` if invalid.
ObjectId? tryParseObjectId(String? value) {
  if (value == null) return null;
  final trimmed = value.trim();
  if (trimmed.length != 24) return null;
  try {
    return ObjectId.parse(trimmed);
  } catch (_) {
    return null;
  }
}

/// Parses a [DateTime] or ISO-8601 string into a UTC [DateTime], or `null`.
DateTime? tryParseDateTime(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value.toUtc();
  if (value is String && value.isNotEmpty) {
    return DateTime.tryParse(value)?.toUtc();
  }
  return null;
}

/// Formats a [DateTime] as a `yyyy-MM-dd` UTC calendar date key.
String formatDateKey(DateTime date) {
  final utc = date.toUtc();
  final y = utc.year.toString().padLeft(4, '0');
  final m = utc.month.toString().padLeft(2, '0');
  final d = utc.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

/// Parses a `yyyy-MM-dd` date key into a midnight UTC [DateTime], or `null`.
DateTime? tryParseDateKey(String? key) {
  if (key == null) return null;
  final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(key.trim());
  if (match == null) return null;
  final year = int.parse(match.group(1)!);
  final month = int.parse(match.group(2)!);
  final day = int.parse(match.group(3)!);
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  return DateTime.utc(year, month, day);
}

/// Normalizes [ObjectId] and [DateTime] values in a raw MongoDB document.
Map<String, dynamic> sanitizeMongoDocument(
  Map<String, dynamic> source, {
  List<String> objectIdFields = const ['_id'],
  List<String> dateFields = const ['createdAt', 'updatedAt'],
}) {
  final data = Map<String, dynamic>.from(source);

  for (final field in objectIdFields) {
    final val = data[field];
    if (val is ObjectId) {
      data[field] = val.oid;
    }
  }

  for (final field in dateFields) {
    final val = data[field];
    if (val is DateTime) {
      data[field] = val.toUtc().toIso8601String();
    }
  }

  return data;
}
