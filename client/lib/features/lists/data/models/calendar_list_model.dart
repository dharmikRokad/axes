import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

part 'calendar_list_model.freezed.dart';
part 'calendar_list_model.g.dart';

@freezed
abstract class CalendarListModel with _$CalendarListModel {
  const CalendarListModel._();

  const factory CalendarListModel({
    @JsonKey(name: '_id') required String id,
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
  }) = _CalendarListModel;

  factory CalendarListModel.fromJson(Map<String, dynamic> json) =>
      _$CalendarListModelFromJson(json);

  CalendarListEntity toEntity() {
    return CalendarListEntity(
      id: id,
      ownerId: ownerId,
      name: name,
      color: color,
      icon: icon,
      viewType: viewType,
      isInbox: isInbox,
      showInCalendar: showInCalendar,
      sortOrder: sortOrder,
      incompleteCount: incompleteCount,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
