import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';

class CreateCountdownParams {
  const CreateCountdownParams({
    required this.name,
    required this.targetDate,
    this.icon = 'hourglass',
    this.color = '#3B82F6',
    this.type = CountdownType.countdown,
    this.timerMode = TimerMode.countdown,
    this.repeatRule,
    this.reminders = const [],
    this.constantReminder = false,
    this.showAge = false,
    this.showInSmartList = CountdownSmartListMode.onTheDay,
  });

  final String name;
  final DateTime targetDate;
  final String icon;
  final String color;
  final CountdownType type;
  final TimerMode timerMode;
  final String? repeatRule;
  final List<Map<String, dynamic>> reminders;
  final bool constantReminder;
  final bool showAge;
  final CountdownSmartListMode showInSmartList;
}

class UpdateCountdownParams {
  const UpdateCountdownParams({
    required this.id,
    this.name,
    this.targetDate,
    this.icon,
    this.color,
    this.type,
    this.timerMode,
    this.repeatRule,
    this.clearRepeatRule = false,
    this.reminders,
    this.constantReminder,
    this.showAge,
    this.showInSmartList,
  });

  final String id;
  final String? name;
  final DateTime? targetDate;
  final String? icon;
  final String? color;
  final CountdownType? type;
  final TimerMode? timerMode;
  final String? repeatRule;
  final bool clearRepeatRule;
  final List<Map<String, dynamic>>? reminders;
  final bool? constantReminder;
  final bool? showAge;
  final CountdownSmartListMode? showInSmartList;
}

abstract interface class CountdownRepository {
  Future<Either<Failure, List<CountdownEntity>>> getCountdowns({
    DateTime? date,
    CountdownType? type,
  });

  Future<Either<Failure, CountdownEntity>> getCountdownDetail(String id);

  Future<Either<Failure, CountdownEntity>> createCountdown(
    CreateCountdownParams params,
  );

  Future<Either<Failure, CountdownEntity>> updateCountdown(
    UpdateCountdownParams params,
  );

  Future<Either<Failure, void>> deleteCountdown(String id);
}
