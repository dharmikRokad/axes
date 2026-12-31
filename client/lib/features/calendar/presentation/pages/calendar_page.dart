import 'package:flutter/material.dart';
import 'package:axes_client/core/widgets/axes_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/core/widgets/cosmic_scaffold.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/calendar/presentation/widgets/calendar_list_view.dart';
import 'package:axes_client/features/calendar/presentation/widgets/calendar_month_view.dart';
import 'package:axes_client/features/calendar/presentation/widgets/calendar_timeline_view.dart';
import 'package:axes_client/features/calendar/presentation/widgets/calendar_year_view.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/widgets/quick_create_event_sheet.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Multi-view Calendar screen supporting List, Year, Month, Week, 3-Day, and
/// Day views across Events, Tasks, Habit reminder slots, and Countdowns.
class CalendarPage extends ConsumerWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(calendarViewModeProvider);
    final focusDate = ref.watch(calendarFocusDateProvider);
    final options = ref.watch(calendarOptionsProvider);
    final feedAsync = ref.watch(effectiveCalendarFeedProvider);
    final lists =
        ref.watch(listsProvider).value ?? const <CalendarListEntity>[];
    final listsById = {for (final l in lists) l.id: l};
    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );

    final isToday = focusDate.isSameCalendarDay(DateTime.now());
    final title = mode == CalendarViewMode.year
        ? '${focusDate.year}'
        : DateFormat('MMM yyyy').format(focusDate);

    return CosmicScaffold(
      pageProgress: 0.7,
      appBar: AppBar(
        leading: AxesShellScope.leadingDrawerButton(context),
        titleSpacing: AxesShellScope.maybeOf(context)?.hasDrawer == true
            ? 0
            : NavigationToolbar.kMiddleSpacing,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: _PeriodTitleTodayButton(
                title: title,
                isToday: isToday,
                onTapToday: () =>
                    ref.read(calendarFocusDateProvider.notifier).goToday(),
              ),
            ),
            IconButton(
              tooltip: 'Previous period',
              onPressed: () => ref
                  .read(calendarFocusDateProvider.notifier)
                  .stepPeriod(mode, -1),
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            IconButton(
              tooltip: 'Next period',
              onPressed: () => ref
                  .read(calendarFocusDateProvider.notifier)
                  .stepPeriod(mode, 1),
              icon: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<CalendarViewMode>(
            tooltip: 'Calendar View',
            initialValue: mode,
            onSelected: (next) =>
                ref.read(calendarViewModeProvider.notifier).setMode(next),
            child: Chip(
              label: Text(_modeLabel(mode)),
              visualDensity: VisualDensity.compact,
            ),
            itemBuilder: (_) => const [
              PopupMenuItem(value: CalendarViewMode.list, child: Text('List')),
              PopupMenuItem(value: CalendarViewMode.year, child: Text('Year')),
              PopupMenuItem(
                value: CalendarViewMode.month,
                child: Text('Month'),
              ),
              PopupMenuItem(value: CalendarViewMode.week, child: Text('Week')),
              PopupMenuItem(
                value: CalendarViewMode.threeDay,
                child: Text('3 Day'),
              ),
              PopupMenuItem(value: CalendarViewMode.day, child: Text('Day')),
            ],
          ),
          IconButton(
            tooltip: 'Calendar View Options',
            onPressed: () => _CalendarOptionsSheet.show(context),
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      floatingActionButton: AxesShellScope.showPageFab(context)
          ? FloatingActionButton(
              tooltip: 'Schedule Event or Task',
              onPressed: () => QuickCreateEventSheet.show(
                context,
                initialType: EventType.event,
                initialDate: focusDate,
              ),
              child: const Icon(Icons.add_rounded),
            )
          : null,
      body: SafeArea(
        child: feedAsync.when(
          skipLoadingOnReload: true,
          skipLoadingOnRefresh: true,
          loading: () => const AxesLoadingView(),
          error: (error, _) => AxesErrorView(
            message: error.toString(),
            onRetry: () => ref.read(calendarFeedProvider.notifier).refresh(),
          ),
          data: (feed) => _buildBodyForMode(
            ref: ref,
            mode: mode,
            focusDate: focusDate,
            feed: feed,
            listsById: listsById,
            prefs: prefs,
            options: options,
          ),
        ),
      ),
    );
  }

  Widget _buildBodyForMode({
    required WidgetRef ref,
    required CalendarViewMode mode,
    required DateTime focusDate,
    required CalendarFeedEntity feed,
    required Map<String, CalendarListEntity> listsById,
    required UserPreferencesEntity prefs,
    required CalendarOptionsState options,
  }) {
    final startWeekOn = DateTimeX.parseStartWeekOn(prefs.startWeekOn);
    switch (mode) {
      case CalendarViewMode.list:
        return CalendarListView(
          feed: feed,
          listsById: listsById,
          prefs: prefs,
          showCompleted: options.showCompleted,
          onRefresh: () => ref.read(calendarFeedProvider.notifier).refresh(),
        );
      case CalendarViewMode.year:
        return CalendarYearView(
          year: focusDate.year,
          feed: feed,
          showCompleted: options.showCompleted,
          onSelectMonth: (monthStart) {
            ref.read(calendarFocusDateProvider.notifier).setDate(monthStart);
            ref
                .read(calendarViewModeProvider.notifier)
                .setMode(CalendarViewMode.month);
          },
        );
      case CalendarViewMode.month:
        return CalendarMonthView(
          focusDate: focusDate,
          feed: feed,
          listsById: listsById,
          prefs: prefs,
          showCompleted: options.showCompleted,
          onSelectDay: (d) =>
              ref.read(calendarFocusDateProvider.notifier).setDate(d),
          onPageChanged: (d) =>
              ref.read(calendarFocusDateProvider.notifier).setDate(d),
        );
      case CalendarViewMode.week:
      case CalendarViewMode.threeDay:
      case CalendarViewMode.day:
        final days = _timelineDaysForMode(mode, focusDate, startWeekOn);
        return CalendarTimelineView(
          days: days,
          focusDate: focusDate,
          feed: feed,
          listsById: listsById,
          prefs: prefs,
          showCompleted: options.showCompleted,
          onSelectDay: (d) =>
              ref.read(calendarFocusDateProvider.notifier).setDate(d),
        );
    }
  }

  List<DateTime> _timelineDaysForMode(
    CalendarViewMode mode,
    DateTime focus,
    int startWeekOn,
  ) {
    final day = focus.startOfDay;
    if (mode == CalendarViewMode.day) return [day];
    if (mode == CalendarViewMode.threeDay) {
      return [
        day,
        day.add(const Duration(days: 1)),
        day.add(const Duration(days: 2)),
      ];
    }
    final diff = (day.weekday - startWeekOn + 7) % 7;
    final weekStart = day.subtract(Duration(days: diff));
    return [for (var i = 0; i < 7; i++) weekStart.add(Duration(days: i))];
  }

  String _modeLabel(CalendarViewMode mode) {
    return switch (mode) {
      CalendarViewMode.list => 'List',
      CalendarViewMode.year => 'Year',
      CalendarViewMode.month => 'Month',
      CalendarViewMode.week => 'Week',
      CalendarViewMode.threeDay => '3 Day',
      CalendarViewMode.day => 'Day',
    };
  }
}

class _PeriodTitleTodayButton extends StatelessWidget {
  const _PeriodTitleTodayButton({
    required this.title,
    required this.isToday,
    required this.onTapToday,
  });

  final String title;
  final bool isToday;
  final VoidCallback onTapToday;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: isToday ? title : '$title, tap to go to today',
      child: Tooltip(
        message: isToday ? 'Viewing today' : 'Tap to go to today',
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.small),
          onTap: onTapToday,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSizes.minTouchTarget,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: isToday
                          ? null
                          : TextStyle(color: context.color.primary),
                    ),
                  ),
                  if (!isToday) ...[
                    AppSpacing.xs.hBox,
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: context.color.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CalendarOptionsSheet extends ConsumerWidget {
  const _CalendarOptionsSheet();

  static Future<void> show(BuildContext context) {
    return showAxesBottomSheet<void>(
      context: context,
      builder: (_) => const _CalendarOptionsSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = ref.watch(calendarOptionsProvider);
    final optionsNotifier = ref.read(calendarOptionsProvider.notifier);
    final lists =
        ref.watch(listsProvider).value ?? const <CalendarListEntity>[];
    final selectedListIds = ref.watch(selectedListFilterProvider);
    final activeSet = selectedListIds.isEmpty
        ? lists.where((l) => l.showInCalendar).map((l) => l.id).toSet()
        : selectedListIds;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Calendar Options', style: context.text.titleLarge),
            AppSpacing.sm.vBox,
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show Habits'),
              value: options.includeHabits,
              onChanged: (_) => optionsNotifier.toggleHabits(),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show Countdowns'),
              value: options.includeCountdowns,
              onChanged: (_) => optionsNotifier.toggleCountdowns(),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show Completed Items'),
              value: options.showCompleted,
              onChanged: (_) => optionsNotifier.toggleCompleted(),
            ),
            AppSpacing.sm.vBox,
            SegmentedButton<EventType?>(
              segments: const [
                ButtonSegment(value: null, label: Text('All')),
                ButtonSegment(value: EventType.event, label: Text('Events')),
                ButtonSegment(value: EventType.task, label: Text('Tasks')),
              ],
              selected: {options.typeFilter},
              onSelectionChanged: (sel) =>
                  optionsNotifier.setTypeFilter(sel.first),
            ),
            if (lists.isNotEmpty) ...[
              AppSpacing.lg.vBox,
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Calendars / Lists',
                      style: context.text.titleMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        ref.read(selectedListFilterProvider.notifier).clear(),
                    child: const Text('Reset'),
                  ),
                ],
              ),
              for (final list in lists)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: activeSet.contains(list.id),
                  secondary: EntityIconBadge(
                    iconKey: list.icon,
                    colorHex: list.color,
                    size: 28,
                  ),
                  title: Text(list.name),
                  onChanged: (_) => ref
                      .read(selectedListFilterProvider.notifier)
                      .toggle(list.id, lists),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
