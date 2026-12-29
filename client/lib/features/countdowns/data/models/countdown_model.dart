import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';

part 'countdown_model.freezed.dart';
part 'countdown_model.g.dart';

CountdownSmartListMode parseSmartListMode(String? raw) {
  return switch (raw) {
    'never' => CountdownSmartListMode.never,
    'always' => CountdownSmartListMode.always,
    _ => CountdownSmartListMode.onTheDay,
  };
}

String serializeSmartListMode(CountdownSmartListMode mode) {
  return switch (mode) {
    CountdownSmartListMode.never => 'never',
    CountdownSmartListMode.onTheDay => 'on_the_day',
    CountdownSmartListMode.always => 'always',
  };
}

DateTime _preserveUtcCalendarDate(DateTime dt) {
  final utc = dt.toUtc();
  return DateTime(utc.year, utc.month, utc.day);
}

@freezed
abstract class CountdownModel with _$CountdownModel {
  const CountdownModel._();

  const factory CountdownModel({
    @JsonKey(name: '_id') required String id,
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
    @Default('on_the_day') String showInSmartList,
    DateTime? effectiveDate,
    String? effectiveDateKey,
    @Default(0) int daysDelta,
    @Default('Days Left') String label,
    int? ageYears,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CountdownModel;

  factory CountdownModel.fromJson(Map<String, dynamic> json) =>
      _$CountdownModelFromJson(json);

  CountdownEntity toEntity() => CountdownEntity(
        id: id,
        ownerId: ownerId,
        name: name,
        targetDate: _preserveUtcCalendarDate(targetDate),
        icon: icon,
        color: color,
        type: type,
        timerMode: timerMode,
        repeatRule: repeatRule,
        reminders: reminders,
        constantReminder: constantReminder,
        showAge: showAge,
        showInSmartList: parseSmartListMode(showInSmartList),
        effectiveDate: effectiveDate == null
            ? null
            : _preserveUtcCalendarDate(effectiveDate!),
        effectiveDateKey: effectiveDateKey,
        daysDelta: daysDelta,
        label: label,
        ageYears: ageYears,
        createdAt: createdAt?.toLocal(),
        updatedAt: updatedAt?.toLocal(),
      );
}
