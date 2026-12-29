import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

/// User-configurable appearance, display, and date/time preferences.
@freezed
abstract class UserPreferences with _$UserPreferences {
  /// Creates a [UserPreferences] configuration with sensible defaults.
  const factory UserPreferences({
    @Default('system') String themeMode,
    @Default('default') String colorSeries,
    @Default('default') String appIcon,
    @Default('default') String fontSize,
    @Default(true) bool showSidebarCount,
    @Default(false) bool hideNote,
    @Default(true) bool showListColor,
    @Default('default') String completedTaskStyle,
    @Default('system') String timeFormat,
    @Default('monday') String startWeekOn,
    @Default('none') String additionalCalendar,
    @Default(false) bool showWeekNumbers,
    @Default(false) bool timeZoneEnabled,
    @Default(['today', 'calendar', 'habits', 'countdown', 'settings'])
    List<String> tabBarOrder,
    @Default({}) Map<String, dynamic> extra,
  }) = _UserPreferences;

  /// Deserializes [UserPreferences] from JSON.
  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
