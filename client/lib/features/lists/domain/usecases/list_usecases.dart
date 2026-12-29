import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/domain/repositories/list_repository.dart';

class GetListsUseCase implements UseCase<List<CalendarListEntity>, NoParams> {
  GetListsUseCase(this._repository);

  final ListRepository _repository;

  @override
  Future<Either<Failure, List<CalendarListEntity>>> call(NoParams params) {
    return _repository.getLists();
  }
}

class CreateListParams {
  const CreateListParams({
    required this.name,
    required this.color,
    required this.icon,
    required this.viewType,
    required this.showInCalendar,
  });

  final String name;
  final String color;
  final String icon;
  final ListViewType viewType;
  final bool showInCalendar;
}

class CreateListUseCase
    implements UseCase<CalendarListEntity, CreateListParams> {
  CreateListUseCase(this._repository);

  final ListRepository _repository;

  @override
  Future<Either<Failure, CalendarListEntity>> call(CreateListParams params) {
    if (params.name.trim().isEmpty) {
      return Future.value(
        left(const ValidationFailure('List name is required')),
      );
    }
    return _repository.createList(
      name: params.name.trim(),
      color: params.color,
      icon: params.icon,
      viewType: params.viewType,
      showInCalendar: params.showInCalendar,
    );
  }
}

class UpdateListParams {
  const UpdateListParams({
    required this.id,
    this.name,
    this.color,
    this.icon,
    this.viewType,
    this.showInCalendar,
  });

  final String id;
  final String? name;
  final String? color;
  final String? icon;
  final ListViewType? viewType;
  final bool? showInCalendar;
}

class UpdateListUseCase
    implements UseCase<CalendarListEntity, UpdateListParams> {
  UpdateListUseCase(this._repository);

  final ListRepository _repository;

  @override
  Future<Either<Failure, CalendarListEntity>> call(UpdateListParams params) {
    return _repository.updateList(
      id: params.id,
      name: params.name,
      color: params.color,
      icon: params.icon,
      viewType: params.viewType,
      showInCalendar: params.showInCalendar,
    );
  }
}

class DeleteListUseCase implements UseCase<Unit, String> {
  DeleteListUseCase(this._repository);

  final ListRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String id) => _repository.deleteList(id);
}
