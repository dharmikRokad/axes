import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/presentation/widgets/calendar_agenda_tile.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

/// Monthly calendar grid via `table_calendar` paired with the selected day's
/// agenda (stacked vertically on mobile, side-by-side on tablet/desktop).
class CalendarMonthView extends StatelessWidget {
  const CalendarMonthView({
    super.key,
    required this.focusDate,
    required this.feed,
    required this.listsById,
    required this.prefs,
    required this.showCompleted,
    required this.onSelectDay,
    required this.onPageChanged,
  });

  final DateTime focusDate;
  final CalendarFeedEntity feed;
  final Map<String, CalendarListEntity> listsById;
  final UserPreferencesEntity prefs;
  final bool showCompleted;
  final ValueChanged<DateTime> onSelectDay;
  final ValueChanged<DateTime> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final dayItemsMap = _indexMarkersByDateKey();
    final selectedKey = focusDate.dateKey;
    final dayEvents = _eventsForKey(selectedKey);
    final dayHabits = feed.habitOccurrences
        .where((h) => h.dateKey == selectedKey && (showCompleted || !h.completed))
        .toList();
    final dayCountdowns = feed.countdownOccurrences
        .where((c) => c.dateKey == selectedKey)
        .toList();

    final calendar = _MonthGridCard(
      focusDate: focusDate,
      prefs: prefs,
      dayItemsMap: dayItemsMap,
      onSelectDay: onSelectDay,
      onPageChanged: onPageChanged,
    );

    final agenda = _SelectedDayAgenda(
      focusDate: focusDate,
      events: dayEvents,
      habits: dayHabits,
      countdowns: dayCountdowns,
      listsById: listsById,
      prefs: prefs,
    );

    if (context.isMobile) {
      return Column(
        children: [
          calendar,
          Expanded(child: agenda),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: calendar,
          ),
        ),
        Expanded(flex: 6, child: agenda),
      ],
    );
  }

  Map<String, List<Object>> _indexMarkersByDateKey() {
    final map = <String, List<Object>>{};
    for (final e in feed.events) {
      if (!showCompleted && e.isCompleted) continue;
      final start = e.startDateTime;
      if (start == null) continue;
      map.putIfAbsent(start.dateKey, () => []).add(e);
    }
    for (final h in feed.habitOccurrences) {
      if (!showCompleted && h.completed) continue;
      map.putIfAbsent(h.dateKey, () => []).add(h);
    }
    for (final c in feed.countdownOccurrences) {
      map.putIfAbsent(c.dateKey, () => []).add(c);
    }
    return map;
  }

  List<EventEntity> _eventsForKey(String dateKey) {
    return feed.events.where((e) {
      if (!showCompleted && e.isCompleted) return false;
      return e.startDateTime?.dateKey == dateKey;
    }).toList();
  }
}

class _MonthGridCard extends StatelessWidget {
  const _MonthGridCard({
    required this.focusDate,
    required this.prefs,
    required this.dayItemsMap,
    required this.onSelectDay,
    required this.onPageChanged,
  });

  final DateTime focusDate;
  final UserPreferencesEntity prefs;
  final Map<String, List<Object>> dayItemsMap;
  final ValueChanged<DateTime> onSelectDay;
  final ValueChanged<DateTime> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final startingDay = switch (prefs.startWeekOn) {
      'sunday' => StartingDayOfWeek.sunday,
      'saturday' => StartingDayOfWeek.saturday,
      _ => StartingDayOfWeek.monday,
    };

    return AxesCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.sm,
      ),
      child: TableCalendar<Object>(
        focusedDay: focusDate,
        firstDay: DateTime(focusDate.year - 5, 1, 1),
        lastDay: DateTime(focusDate.year + 5, 12, 31),
        headerVisible: false,
        startingDayOfWeek: startingDay,
        weekNumbersVisible: prefs.showWeekNumbers,
        availableGestures: AvailableGestures.horizontalSwipe,
        selectedDayPredicate: (day) => day.isSameCalendarDay(focusDate),
        eventLoader: (day) => dayItemsMap[day.dateKey] ?? const [],
        onDaySelected: (selected, focused) => onSelectDay(selected),
        onPageChanged: onPageChanged,
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: context.color.primaryContainer,
            shape: BoxShape.circle,
          ),
          todayTextStyle: TextStyle(
            color: context.color.onPrimaryContainer,
            fontWeight: FontWeight.w700,
          ),
          selectedDecoration: BoxDecoration(
            color: context.color.primary,
            shape: BoxShape.circle,
          ),
          selectedTextStyle: TextStyle(
            color: context.color.onPrimary,
            fontWeight: FontWeight.w700,
          ),
          markerDecoration: BoxDecoration(
            color: context.color.tertiary,
            shape: BoxShape.circle,
          ),
          markersMaxCount: 3,
        ),
      ),
    );
  }
}

class _SelectedDayAgenda extends StatelessWidget {
  const _SelectedDayAgenda({
    required this.focusDate,
    required this.events,
    required this.habits,
    required this.countdowns,
    required this.listsById,
    required this.prefs,
  });

  final DateTime focusDate;
  final List<EventEntity> events;
  final List<HabitOccurrenceEntity> habits;
  final List<CountdownOccurrenceEntity> countdowns;
  final Map<String, CalendarListEntity> listsById;
  final UserPreferencesEntity prefs;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty && habits.isEmpty && countdowns.isEmpty) {
      return AxesEmptyState(
        icon: Icons.event_note_outlined,
        title: DateFormat('EEEE, MMM d').format(focusDate),
        subtitle: 'No scheduled items on this day.',
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xxl * 2,
      ),
      children: [
        Text(
          DateFormat('EEEE, MMM d').format(focusDate),
          style: context.text.titleSmall?.copyWith(
            color: context.color.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        AppSpacing.sm.vBox,
        for (final c in countdowns) ...[
          CalendarCountdownAgendaTile(occurrence: c),
          AppSpacing.xs.vBox,
        ],
        for (final h in habits) ...[
          CalendarHabitAgendaTile(
            occurrence: h,
            timeFormat: prefs.timeFormat,
          ),
          AppSpacing.xs.vBox,
        ],
        for (final e in events) ...[
          CalendarEventAgendaItem(
            event: e,
            listsById: listsById,
            prefs: prefs,
          ),
          AppSpacing.xs.vBox,
        ],
      ],
    );
  }
}
