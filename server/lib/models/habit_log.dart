import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_log.freezed.dart';
part 'habit_log.g.dart';

/// Daily progress/completion entry for a habit on a `yyyy-MM-dd` date.
@freezed
abstract class HabitLog with _$HabitLog {
  /// Creates a [HabitLog].
  const factory HabitLog({
    @JsonKey(name: '_id') required String id,
    required String habitId,
    required String ownerId,
    required String dateKey,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(0) double value,
    @Default(false) bool completed,
    @Default('') String note,
  }) = _HabitLog;

  /// Deserializes a [HabitLog] from JSON.
  factory HabitLog.fromJson(Map<String, dynamic> json) =>
      _$HabitLogFromJson(json);
}
