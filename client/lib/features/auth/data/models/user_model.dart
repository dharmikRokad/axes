import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/auth/domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserPreferencesModel with _$UserPreferencesModel {
  const UserPreferencesModel._();

  const factory UserPreferencesModel({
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
  }) = _UserPreferencesModel;

  factory UserPreferencesModel.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesModelFromJson(json);

  factory UserPreferencesModel.fromEntity(UserPreferencesEntity entity) {
    return UserPreferencesModel(
      themeMode: entity.themeMode,
      colorSeries: entity.colorSeries,
      appIcon: entity.appIcon,
      fontSize: entity.fontSize,
      showSidebarCount: entity.showSidebarCount,
      hideNote: entity.hideNote,
      showListColor: entity.showListColor,
      completedTaskStyle: entity.completedTaskStyle,
      timeFormat: entity.timeFormat,
      startWeekOn: entity.startWeekOn,
      additionalCalendar: entity.additionalCalendar,
      showWeekNumbers: entity.showWeekNumbers,
      timeZoneEnabled: entity.timeZoneEnabled,
      tabBarOrder: entity.tabBarOrder,
      extra: entity.extra,
    );
  }

  UserPreferencesEntity toEntity() {
    return UserPreferencesEntity(
      themeMode: themeMode,
      colorSeries: colorSeries,
      appIcon: appIcon,
      fontSize: fontSize,
      showSidebarCount: showSidebarCount,
      hideNote: hideNote,
      showListColor: showListColor,
      completedTaskStyle: completedTaskStyle,
      timeFormat: timeFormat,
      startWeekOn: startWeekOn,
      additionalCalendar: additionalCalendar,
      showWeekNumbers: showWeekNumbers,
      timeZoneEnabled: timeZoneEnabled,
      tabBarOrder: tabBarOrder,
      extra: extra,
    );
  }
}

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    @JsonKey(name: '_id') required String id,
    required String email,
    @Default('') String name,
    String? avatarUrl,
    @Default('UTC') String timezone,
    @Default(UserPreferencesModel()) UserPreferencesModel preferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      email: entity.email,
      name: entity.name,
      avatarUrl: entity.avatarUrl,
      timezone: entity.timezone,
      preferences: UserPreferencesModel.fromEntity(entity.preferences),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      name: name,
      avatarUrl: avatarUrl,
      timezone: timezone,
      preferences: preferences.toEntity(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
