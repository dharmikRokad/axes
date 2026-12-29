import 'package:freezed_annotation/freezed_annotation.dart';

part 'countdown.freezed.dart';
part 'countdown.g.dart';

/// Category of a countdown item.
enum CountdownType {
  /// Generic countdown/count-up event.
  countdown,

  /// Recurring or milestone anniversary.
  anniversary,

  /// Birthday event (often paired with [Countdown.showAge]).
  birthday,

  /// Public or personal holiday.
  holiday,
}

/// Counting direction for a [Countdown].
enum TimerMode {
  /// Counts days remaining until [Countdown.targetDate].
  countdown,

  /// Counts days elapsed since [Countdown.targetDate].
  countUp,
}

/// Countdown / Anniversary / Birthday / Holiday tracking record.
@freezed
abstract class Countdown with _$Countdown {
  /// Creates a [Countdown].
  const factory Countdown({
    @JsonKey(name: '_id') required String id,
    required String ownerId,
    required String name,
    required DateTime targetDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default('hourglass') String icon,
    @Default('#3B82F6') String color,
    @Default(CountdownType.countdown) CountdownType type,
    @Default(TimerMode.countdown) TimerMode timerMode,
    String? repeatRule,
    @Default([]) List<Map<String, dynamic>> reminders,
    @Default(false) bool constantReminder,
    @Default(false) bool showAge,
    @Default('on_the_day') String showInSmartList,
  }) = _Countdown;

  /// Deserializes a [Countdown] from JSON.
  factory Countdown.fromJson(Map<String, dynamic> json) =>
      _$CountdownFromJson(json);
}
