import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

abstract interface class ListRepository {
  Future<Either<Failure, List<CalendarListEntity>>> getLists();

  Future<Either<Failure, CalendarListEntity>> createList({
    required String name,
    required String color,
    required String icon,
    required ListViewType viewType,
    required bool showInCalendar,
  });

  Future<Either<Failure, CalendarListEntity>> updateList({
    required String id,
    String? name,
    String? color,
    String? icon,
    ListViewType? viewType,
    bool? showInCalendar,
  });

  Future<Either<Failure, Unit>> deleteList(String id);
}
