import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/events/data/datasources/event_remote_datasource.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';

class EventRepositoryImpl implements EventRepository {
  EventRepositoryImpl(this._remote);

  final EventRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<EventEntity>>> getEvents({
    EventType? type,
    List<String>? listIds,
    DateTime? from,
    DateTime? to,
    bool? completed,
    bool? overdue,
    bool? unscheduled,
    String? tag,
    EventPriority? priority,
  }) {
    return guardRepo(() async {
      final models = await _remote.getEvents(
        type: type,
        listIds: listIds,
        from: from,
        to: to,
        completed: completed,
        overdue: overdue,
        unscheduled: unscheduled,
        tag: tag,
        priority: priority,
      );
      return models.map((m) => m.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, EventEntity>> createEvent(CreateEventParams params) {
    return guardRepo(() async {
      final model = await _remote.createEvent(params);
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, EventEntity>> updateEvent(UpdateEventParams params) {
    return guardRepo(() async {
      final model = await _remote.updateEvent(params);
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, Unit>> deleteEvent(String id) {
    return guardRepo(() async {
      await _remote.deleteEvent(id);
      return unit;
    });
  }

  @override
  Future<Either<Failure, List<EventEntity>>> postponeEvents({
    required DateTime targetDate,
    List<String>? eventIds,
    DateTime? overdueBefore,
  }) {
    return guardRepo(() async {
      final models = await _remote.postponeEvents(
        targetDate: targetDate,
        eventIds: eventIds,
        overdueBefore: overdueBefore,
      );
      return models.map((m) => m.toEntity()).toList();
    });
  }
}
