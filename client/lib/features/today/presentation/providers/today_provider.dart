import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';
import 'package:axes_client/features/today/domain/repositories/today_repository.dart';
import 'package:axes_client/features/today/domain/usecases/get_today_summary_usecase.dart';
import 'package:axes_client/injection_container.dart';

part 'today_provider.g.dart';

@Riverpod(keepAlive: true)
GetTodaySummaryUseCase getTodaySummaryUseCase(Ref ref) =>
    sl<GetTodaySummaryUseCase>();

/// Holds the active day shown on the Today smart list.
@Riverpod(keepAlive: true)
class TodaySelectedDate extends _$TodaySelectedDate {
  @override
  DateTime build() => DateTime.now().startOfDay;

  void selectDate(DateTime date) {
    final normalized = date.startOfDay;
    if (state != normalized) {
      state = normalized;
    }
  }

  void goToday() => selectDate(DateTime.now());
}

/// Fetches aggregated Overdue, Events, Tasks, Habits, Countdowns & Completed.
@Riverpod(keepAlive: true)
class TodaySummaryNotifier extends _$TodaySummaryNotifier {
  @override
  Future<TodaySummaryEntity> build() async {
    final date = ref.watch(todaySelectedDateProvider);
    final useCase = ref.read(getTodaySummaryUseCaseProvider);

    final result = await useCase(GetTodayParams(date: date));
    return result.fold(
      (failure) => throw failure,
      (summary) => summary,
    );
  }

  Future<Failure?> refresh() async {
    final date = ref.read(todaySelectedDateProvider);
    final result =
        await ref.read(getTodaySummaryUseCaseProvider)(GetTodayParams(date: date));
    if (!ref.mounted) return null;

    return result.fold(
      (failure) {
        if (!state.hasValue) {
          state = AsyncError(failure, StackTrace.current);
        }
        return failure;
      },
      (summary) {
        state = AsyncData(summary);
        return null;
      },
    );
  }
}
