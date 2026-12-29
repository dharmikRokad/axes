import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';

class GetCalendarFeedParams {
  const GetCalendarFeedParams({
    required this.from,
    required this.to,
    this.listIds,
    this.includeHabits = true,
    this.includeCountdowns = true,
    this.type,
  });

  final DateTime from;
  final DateTime to;
  final List<String>? listIds;
  final bool includeHabits;
  final bool includeCountdowns;
  final EventType? type;
}

abstract interface class CalendarRepository {
  Future<Either<Failure, CalendarFeedEntity>> getCalendarFeed(
    GetCalendarFeedParams params,
  );
}
