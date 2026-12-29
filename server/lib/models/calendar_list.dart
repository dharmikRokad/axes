import 'package:freezed_annotation/freezed_annotation.dart';

part 'calendar_list.freezed.dart';
part 'calendar_list.g.dart';

/// Display layout mode for a list.
enum ListViewType {
  /// Standard vertical task/event list.
  list,

  /// Kanban board grouped by status/section.
  kanban,

  /// Timeline/Gantt view.
  timeline,
}

/// User calendar/list container for separating events and tasks by purpose.
@freezed
abstract class CalendarList with _$CalendarList {
  /// Creates a [CalendarList].
  const factory CalendarList({
    @JsonKey(name: '_id') required String id,
    required String ownerId,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default('#3B82F6') String color,
    @Default('list') String icon,
    @Default(ListViewType.list) ListViewType viewType,
    @Default(false) bool isInbox,
    @Default(true) bool showInCalendar,
    @Default(0) int sortOrder,
  }) = _CalendarList;

  /// Deserializes a [CalendarList] from JSON.
  factory CalendarList.fromJson(Map<String, dynamic> json) =>
      _$CalendarListFromJson(json);
}
