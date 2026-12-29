import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:axes_client/features/calendar/domain/usecases/get_calendar_feed_usecase.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:axes_client/injection_container.dart';

part 'calendar_provider.freezed.dart';
part 'calendar_provider.g.dart';

enum CalendarViewMode { list, year, month, week, threeDay, day }

@freezed
abstract class CalendarOptionsState with _$CalendarOptionsState {
  const factory CalendarOptionsState({
    @Default(true) bool includeHabits,
    @Default(true) bool includeCountdowns,
    @Default(true) bool showCompleted,
    EventType? typeFilter,
  }) = _CalendarOptionsState;
}

@Riverpod(keepAlive: true)
GetCalendarFeedUseCase getCalendarFeedUseCase(Ref ref) =>
    sl<GetCalendarFeedUseCase>();

@Riverpod(keepAlive: true)
class CalendarViewModeNotifier extends _$CalendarViewModeNotifier {
  @override
  CalendarViewMode build() => CalendarViewMode.month;

  void setMode(CalendarViewMode mode) => state = mode;
}

@Riverpod(keepAlive: true)
class CalendarFocusDate extends _$CalendarFocusDate {
  @override
  DateTime build() => DateTime.now().startOfDay;

  void setDate(DateTime date) {
    final normalized = date.startOfDay;
    if (state != normalized) {
      state = normalized;
    }
  }

  void goToday() => setDate(DateTime.now());

  void stepPeriod(CalendarViewMode mode, int delta) {
    final next = switch (mode) {
      CalendarViewMode.day => state.add(Duration(days: delta)),
      CalendarViewMode.threeDay => state.add(Duration(days: 3 * delta)),
      CalendarViewMode.week => state.add(Duration(days: 7 * delta)),
      CalendarViewMode.month ||
      CalendarViewMode.list =>
        DateTime(state.year, state.month + delta, 1),
      CalendarViewMode.year => DateTime(state.year + delta, state.month, 1),
    };
    state = next.startOfDay;
  }
}

@Riverpod(keepAlive: true)
class CalendarOptionsNotifier extends _$CalendarOptionsNotifier {
  @override
  CalendarOptionsState build() => const CalendarOptionsState();

  void toggleHabits() =>
      state = state.copyWith(includeHabits: !state.includeHabits);

  void toggleCountdowns() =>
      state = state.copyWith(includeCountdowns: !state.includeCountdowns);

  void toggleCompleted() =>
      state = state.copyWith(showCompleted: !state.showCompleted);

  void setTypeFilter(EventType? type) =>
      state = state.copyWith(typeFilter: type);
}

/// Computes the date range queried from `/calendar/feed` for a view mode.
({DateTime from, DateTime to}) computeCalendarFeedRange(
  DateTime focus,
  CalendarViewMode mode,
  int startWeekOn,
) {
  final day = focus.startOfDay;
  switch (mode) {
    case CalendarViewMode.day:
      return (from: day, to: day.endOfDay);
    case CalendarViewMode.threeDay:
      return (from: day, to: day.add(const Duration(days: 2)).endOfDay);
    case CalendarViewMode.week:
      final diff = (day.weekday - startWeekOn + 7) % 7;
      final weekStart = day.subtract(Duration(days: diff));
      return (
        from: weekStart,
        to: weekStart.add(const Duration(days: 6)).endOfDay,
      );
    case CalendarViewMode.month:
    case CalendarViewMode.list:
      final firstOfMonth = DateTime(day.year, day.month);
      final lastOfMonth = DateTime(day.year, day.month + 1, 0);
      return (
        from: firstOfMonth.subtract(const Duration(days: 7)),
        to: lastOfMonth.add(const Duration(days: 7)).endOfDay,
      );
    case CalendarViewMode.year:
      return (
        from: DateTime(day.year, 1, 1),
        to: DateTime(day.year, 12, 31).endOfDay,
      );
  }
}

/// Fetches combined Events, Tasks, Habit reminder slots & Countdowns.
@Riverpod(keepAlive: true)
class CalendarFeedNotifier extends _$CalendarFeedNotifier {
  @override
  Future<CalendarFeedEntity> build() async {
    final userId = ref.watch(authProvider.select((s) => s.value?.id));
    final focus = ref.watch(calendarFocusDateProvider);
    final mode = ref.watch(calendarViewModeProvider);
    final options = ref.watch(calendarOptionsProvider);
    final selectedListIds = ref.watch(selectedListFilterProvider);
    final startWeekOnStr = ref.watch(
      settingsProvider.select((s) => s.value?.startWeekOn ?? 'monday'),
    );
    final startWeekOn = DateTimeX.parseStartWeekOn(startWeekOnStr);

    final range = computeCalendarFeedRange(focus, mode, startWeekOn);
    if (userId == null) {
      return CalendarFeedEntity(from: range.from, to: range.to);
    }

    final result = await ref.read(getCalendarFeedUseCaseProvider)(
      GetCalendarFeedParams(
        from: range.from,
        to: range.to,
        listIds:
            selectedListIds.isEmpty ? null : selectedListIds.toList(),
        includeHabits: options.includeHabits,
        includeCountdowns: options.includeCountdowns,
        type: options.typeFilter,
      ),
    );
    return result.fold((failure) => throw failure, (feed) => feed);
  }

  Future<Failure?> refresh() async {
    final focus = ref.read(calendarFocusDateProvider);
    final mode = ref.read(calendarViewModeProvider);
    final options = ref.read(calendarOptionsProvider);
    final selectedListIds = ref.read(selectedListFilterProvider);
    final startWeekOn = DateTimeX.parseStartWeekOn(
      ref.read(settingsProvider).value?.startWeekOn ?? 'monday',
    );
    final range = computeCalendarFeedRange(focus, mode, startWeekOn);

    final result = await ref.read(getCalendarFeedUseCaseProvider)(
      GetCalendarFeedParams(
        from: range.from,
        to: range.to,
        listIds:
            selectedListIds.isEmpty ? null : selectedListIds.toList(),
        includeHabits: options.includeHabits,
        includeCountdowns: options.includeCountdowns,
        type: options.typeFilter,
      ),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) {
        if (!state.hasValue) {
          state = AsyncError(failure, StackTrace.current);
        }
        return failure;
      },
      (feed) {
        state = AsyncData(feed);
        return null;
      },
    );
  }
}
