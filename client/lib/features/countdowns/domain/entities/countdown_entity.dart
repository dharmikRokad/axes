import 'package:freezed_annotation/freezed_annotation.dart';

part 'countdown_entity.freezed.dart';

enum CountdownType { countdown, anniversary, birthday, holiday }

enum TimerMode { countdown, countUp }

enum CountdownSmartListMode { never, onTheDay, always }

/// Pure Dart entity representing a countdown / anniversary / birthday / holiday.
@freezed
abstract class CountdownEntity with _$CountdownEntity {
  const factory CountdownEntity({
    required String id,
    required String ownerId,
    required String name,
    required DateTime targetDate,
    @Default('hourglass') String icon,
    @Default('#3B82F6') String color,
    @Default(CountdownType.countdown) CountdownType type,
    @Default(TimerMode.countdown) TimerMode timerMode,
    String? repeatRule,
    @Default([]) List<Map<String, dynamic>> reminders,
    @Default(false) bool constantReminder,
    @Default(false) bool showAge,
    @Default(CountdownSmartListMode.onTheDay)
    CountdownSmartListMode showInSmartList,
    DateTime? effectiveDate,
    String? effectiveDateKey,
    @Default(0) int daysDelta,
    @Default('Days Left') String label,
    int? ageYears,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CountdownEntity;
}
