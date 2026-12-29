import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/lists/data/datasources/list_remote_datasource.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/domain/repositories/list_repository.dart';

class ListRepositoryImpl implements ListRepository {
  ListRepositoryImpl(this._remote);

  final ListRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<CalendarListEntity>>> getLists() {
    return guardRepo(() async {
      final models = await _remote.getLists();
      return models.map((m) => m.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, CalendarListEntity>> createList({
    required String name,
    required String color,
    required String icon,
    required ListViewType viewType,
    required bool showInCalendar,
  }) {
    return guardRepo(() async {
      final model = await _remote.createList(
        name: name,
        color: color,
        icon: icon,
        viewType: viewType.name,
        showInCalendar: showInCalendar,
      );
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, CalendarListEntity>> updateList({
    required String id,
    String? name,
    String? color,
    String? icon,
    ListViewType? viewType,
    bool? showInCalendar,
  }) {
    return guardRepo(() async {
      final model = await _remote.updateList(
        id: id,
        name: name,
        color: color,
        icon: icon,
        viewType: viewType?.name,
        showInCalendar: showInCalendar,
      );
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, Unit>> deleteList(String id) {
    return guardRepo(() async {
      await _remote.deleteList(id);
      return unit;
    });
  }
}
