import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';

/// Pure Dart user appearance, display, and date/time preferences entity.
@freezed
abstract class UserPreferencesEntity with _$UserPreferencesEntity {
  const factory UserPreferencesEntity({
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
  }) = _UserPreferencesEntity;
}

/// Pure Dart authenticated user entity.
@freezed
abstract class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String id,
    required String email,
    @Default('') String name,
    String? avatarUrl,
    @Default('UTC') String timezone,
    @Default(UserPreferencesEntity()) UserPreferencesEntity preferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserEntity;
}
