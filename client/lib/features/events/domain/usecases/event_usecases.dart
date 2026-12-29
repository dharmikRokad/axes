import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';

class GetEventsParams {
  const GetEventsParams({
    this.type,
    this.listIds,
    this.from,
    this.to,
    this.completed,
    this.overdue,
    this.unscheduled,
    this.tag,
    this.priority,
  });

  final EventType? type;
  final List<String>? listIds;
  final DateTime? from;
  final DateTime? to;
  final bool? completed;
  final bool? overdue;
  final bool? unscheduled;
  final String? tag;
  final EventPriority? priority;
}

class GetEventsUseCase implements UseCase<List<EventEntity>, GetEventsParams> {
  GetEventsUseCase(this._repository);

  final EventRepository _repository;

  @override
  Future<Either<Failure, List<EventEntity>>> call(GetEventsParams params) {
    return _repository.getEvents(
      type: params.type,
      listIds: params.listIds,
      from: params.from,
      to: params.to,
      completed: params.completed,
      overdue: params.overdue,
      unscheduled: params.unscheduled,
      tag: params.tag,
      priority: params.priority,
    );
  }
}

class CreateEventUseCase implements UseCase<EventEntity, CreateEventParams> {
  CreateEventUseCase(this._repository);

  final EventRepository _repository;

  @override
  Future<Either<Failure, EventEntity>> call(CreateEventParams params) {
    if (params.title.trim().isEmpty) {
      return Future.value(
        left(const ValidationFailure('Title is required')),
      );
    }
    return _repository.createEvent(params);
  }
}

class UpdateEventUseCase implements UseCase<EventEntity, UpdateEventParams> {
  UpdateEventUseCase(this._repository);

  final EventRepository _repository;

  @override
  Future<Either<Failure, EventEntity>> call(UpdateEventParams params) {
    return _repository.updateEvent(params);
  }
}

class DeleteEventUseCase implements UseCase<Unit, String> {
  DeleteEventUseCase(this._repository);

  final EventRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String id) => _repository.deleteEvent(id);
}

class PostponeEventsParams {
  const PostponeEventsParams({
    required this.targetDate,
    this.eventIds,
    this.overdueBefore,
  });

  final DateTime targetDate;
  final List<String>? eventIds;
  final DateTime? overdueBefore;
}

class PostponeEventsUseCase
    implements UseCase<List<EventEntity>, PostponeEventsParams> {
  PostponeEventsUseCase(this._repository);

  final EventRepository _repository;

  @override
  Future<Either<Failure, List<EventEntity>>> call(PostponeEventsParams params) {
    return _repository.postponeEvents(
      targetDate: params.targetDate,
      eventIds: params.eventIds,
      overdueBefore: params.overdueBefore,
    );
  }
}
