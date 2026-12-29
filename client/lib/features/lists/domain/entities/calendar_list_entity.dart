import 'package:freezed_annotation/freezed_annotation.dart';

part 'calendar_list_entity.freezed.dart';

enum ListViewType { list, kanban, timeline }

/// Pure Dart entity representing a user List (calendar/category).
@freezed
abstract class CalendarListEntity with _$CalendarListEntity {
  const factory CalendarListEntity({
    required String id,
    required String ownerId,
    required String name,
    @Default('#3B82F6') String color,
    @Default('list') String icon,
    @Default(ListViewType.list) ListViewType viewType,
    @Default(false) bool isInbox,
    @Default(true) bool showInCalendar,
    @Default(0) int sortOrder,
    @Default(0) int incompleteCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CalendarListEntity;
}
