import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/state/completion_guard_provider.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_completion_spinner.dart';
import 'package:axes_client/core/widgets/axes_snackbar.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/widgets/event_detail_sheet.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

/// Shared multi-day vertical 24h timeline rendering Events, Tasks, Habit
/// reminder slots, and All-Day/Countdown banners for Day, 3-Day, and Week views.
class CalendarTimelineView extends ConsumerStatefulWidget {
  const CalendarTimelineView({
    super.key,
    required this.days,
    required this.focusDate,
    required this.feed,
    required this.listsById,
    required this.prefs,
    required this.showCompleted,
    required this.onSelectDay,
  });

  final List<DateTime> days;
  final DateTime focusDate;
  final CalendarFeedEntity feed;
  final Map<String, CalendarListEntity> listsById;
  final UserPreferencesEntity prefs;
  final bool showCompleted;
  final ValueChanged<DateTime> onSelectDay;

  @override
  ConsumerState<CalendarTimelineView> createState() =>
      _CalendarTimelineViewState();
}

class _CalendarTimelineViewState extends ConsumerState<CalendarTimelineView> {
  static const double _timeRailWidth = 54;
  late final ScrollController _scrollController;
  bool _allDayExpanded = true;

  double get _hourHeight =>
      widget.days.length == 1 ? AppSizes.dayHourHeight : AppSizes.weekHourHeight;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(
      initialScrollOffset: 7.5 * _hourHeight,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allDayByDay = _collectAllDayItems();
    final hasAnyAllDay = allDayByDay.values.any((list) => list.isNotEmpty);

    return Column(
      children: [
        _DayHeadersRow(
          days: widget.days,
          focusDate: widget.focusDate,
          timeRailWidth: _timeRailWidth,
          onSelectDay: widget.onSelectDay,
        ),
        if (hasAnyAllDay)
          _AllDayStrip(
            days: widget.days,
            allDayByDay: allDayByDay,
            timeRailWidth: _timeRailWidth,
            expanded: _allDayExpanded,
            onToggleExpanded: () =>
                setState(() => _allDayExpanded = !_allDayExpanded),
          ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            child: SizedBox(
              height: 24 * _hourHeight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HourLabelsColumn(
                    width: _timeRailWidth,
                    hourHeight: _hourHeight,
                    timeFormat: widget.prefs.timeFormat,
                  ),
                  for (final day in widget.days)
                    Expanded(
                      child: _DayTimelineColumn(
                        day: day,
                        hourHeight: _hourHeight,
                        blocks: _buildTimedBlocksForDay(context, day),
                        onToggleHabit: (h) => _toggleHabit(h),
                        onOpenEvent: (e) =>
                            EventDetailSheet.show(context, event: e),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Map<String, List<_AllDayChipData>> _collectAllDayItems() {
    final map = <String, List<_AllDayChipData>>{};
    for (final day in widget.days) {
      map[day.dateKey] = [];
    }

    for (final c in widget.feed.countdownOccurrences) {
      map[c.dateKey]?.add(
        _AllDayChipData(
          label: c.name,
          colorHex: c.color,
          onTap: () => context.push('/countdowns/${c.countdownId}'),
        ),
      );
    }

    for (final h in widget.feed.habitOccurrences) {
      if (!h.allDay) continue;
      if (!widget.showCompleted && h.completed) continue;
      map[h.dateKey]?.add(
        _AllDayChipData(
          label: h.name,
          colorHex: h.color,
          completed: h.completed,
          busyKey: CompletionKeys.habit(h.habitId, h.dateKey),
          onTap: () => _toggleHabit(h),
        ),
      );
    }

    for (final e in widget.feed.events) {
      if (!widget.showCompleted && e.isCompleted) continue;
      final start = e.startDateTime;
      if (start == null || (e.hasTime && !e.allDay)) continue;
      final list = widget.listsById[e.listId];
      map[start.dateKey]?.add(
        _AllDayChipData(
          label: e.title,
          colorHex: list?.color ?? '#3B82F6',
          completed: e.isCompleted,
          onTap: () => EventDetailSheet.show(context, event: e),
        ),
      );
    }

    return map;
  }

  List<_TimelineBlock> _buildTimedBlocksForDay(
    BuildContext context,
    DateTime day,
  ) {
    final key = day.dateKey;
    final raw = <_TimelineBlock>[];

    for (final e in widget.feed.events) {
      if (!widget.showCompleted && e.isCompleted) continue;
      final start = e.startDateTime;
      if (start == null || e.allDay || !e.hasTime || start.dateKey != key) {
        continue;
      }
      final startMins = start.hour * 60 + start.minute;
      final durationMins = e.endDateTime != null
          ? e.endDateTime!.difference(start).inMinutes.clamp(30, 720)
          : (e.type == EventType.event ? 60 : 40);
      final list = widget.listsById[e.listId];
      raw.add(
        _TimelineBlock(
          startMinutes: startMins,
          endMinutes: math.min(1440, startMins + durationMins),
          title: e.title,
          subtitle: widget.days.length <= 3 ? e.description : null,
          colorHex: list?.color ?? '#3B82F6',
          isCompleted: e.isCompleted,
          event: e,
        ),
      );
    }

    for (final h in widget.feed.habitOccurrences) {
      if (h.allDay || h.dateKey != key) continue;
      if (!widget.showCompleted && h.completed) continue;
      final dt = h.scheduledDateTime;
      final startMins = dt.hour * 60 + dt.minute;
      raw.add(
        _TimelineBlock(
          startMinutes: startMins,
          endMinutes: math.min(1440, startMins + 35),
          title: h.name,
          subtitle: h.reminderTime,
          colorHex: h.color,
          isCompleted: h.completed,
          busyKey: CompletionKeys.habit(h.habitId, h.dateKey),
          habit: h,
        ),
      );
    }

    return _assignOverlapColumns(raw);
  }

  List<_TimelineBlock> _assignOverlapColumns(List<_TimelineBlock> blocks) {
    if (blocks.isEmpty) return blocks;
    blocks.sort((a, b) => a.startMinutes.compareTo(b.startMinutes));

    final result = <_TimelineBlock>[];
    var group = <_TimelineBlock>[];
    var groupEnd = -1;

    void flushGroup() {
      if (group.isEmpty) return;
      final colsEnd = <int>[];
      final assignments = <int>[];
      for (final b in group) {
        var placedCol = -1;
        for (var c = 0; c < colsEnd.length; c++) {
          if (colsEnd[c] <= b.startMinutes) {
            placedCol = c;
            colsEnd[c] = b.endMinutes;
            break;
          }
        }
        if (placedCol == -1) {
          placedCol = colsEnd.length;
          colsEnd.add(b.endMinutes);
        }
        assignments.add(placedCol);
      }
      final totalCols = math.max(1, colsEnd.length);
      for (var i = 0; i < group.length; i++) {
        result.add(
          group[i].copyWith(columnIndex: assignments[i], columnCount: totalCols),
        );
      }
      group = [];
      groupEnd = -1;
    }

    for (final b in blocks) {
      if (group.isEmpty || b.startMinutes < groupEnd) {
        group.add(b);
        groupEnd = math.max(groupEnd, b.endMinutes);
      } else {
        flushGroup();
        group.add(b);
        groupEnd = b.endMinutes;
      }
    }
    flushGroup();
    return result;
  }

  Future<void> _toggleHabit(HabitOccurrenceEntity occ) async {
    final res = await ref.read(habitsProvider.notifier).logHabit(
          LogHabitParams(
            habitId: occ.habitId,
            dateKey: occ.dateKey,
            completed: !occ.completed,
            value: !occ.completed ? occ.goal.targetAmount : 0,
          ),
        );
    if (!mounted) return;
    res?.fold(
      (f) => AxesSnackBar.error(context, f.message),
      (_) {},
    );
  }
}

class _DayHeadersRow extends StatelessWidget {
  const _DayHeadersRow({
    required this.days,
    required this.focusDate,
    required this.timeRailWidth,
    required this.onSelectDay,
  });

  final List<DateTime> days;
  final DateTime focusDate;
  final double timeRailWidth;
  final ValueChanged<DateTime> onSelectDay;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().startOfDay;
    return Container(
      decoration: BoxDecoration(
        color: context.appColors.subtleSurface,
        border: Border(bottom: BorderSide(color: context.appColors.cardBorder)),
      ),
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          SizedBox(width: timeRailWidth),
          for (final day in days)
            Expanded(
              child: InkWell(
                onTap: () => onSelectDay(day),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      DateFormat('E').format(day).substring(0, days.length > 3 ? 1 : 3),
                      style: context.text.labelSmall?.copyWith(
                        color: day.isSameCalendarDay(today)
                            ? context.color.primary
                            : context.color.onSurfaceVariant,
                      ),
                    ),
                    AppSpacing.xxs.vBox,
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: day.isSameCalendarDay(today)
                            ? context.color.primary
                            : (day.isSameCalendarDay(focusDate)
                                ? context.color.primaryContainer
                                : Colors.transparent),
                      ),
                      child: Text(
                        '${day.day}',
                        style: context.text.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: day.isSameCalendarDay(today)
                              ? context.color.onPrimary
                              : context.color.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _AllDayStrip extends StatelessWidget {
  const _AllDayStrip({
    required this.days,
    required this.allDayByDay,
    required this.timeRailWidth,
    required this.expanded,
    required this.onToggleExpanded,
  });

  final List<DateTime> days;
  final Map<String, List<_AllDayChipData>> allDayByDay;
  final double timeRailWidth;
  final bool expanded;
  final VoidCallback onToggleExpanded;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.appColors.subtleSurface,
        border: Border(bottom: BorderSide(color: context.appColors.cardBorder)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onToggleExpanded,
            child: SizedBox(
              width: timeRailWidth,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.xs,
                ),
                child: Text(
                  expanded ? 'All day' : 'All...',
                  textAlign: TextAlign.center,
                  style: context.text.labelSmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
          if (expanded)
            for (final day in days)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final item in (allDayByDay[day.dateKey] ?? const []).take(3))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 2),
                          child: _AllDayChip(item: item),
                        ),
                    ],
                  ),
                ),
              )
          else
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xs),
                child: Text(
                  'Tap "All..." to expand all-day items',
                  style: context.text.labelSmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HourLabelsColumn extends StatelessWidget {
  const _HourLabelsColumn({
    required this.width,
    required this.hourHeight,
    required this.timeFormat,
  });

  final double width;
  final double hourHeight;
  final String timeFormat;

  @override
  Widget build(BuildContext context) {
    final use24Hour = MediaQuery.alwaysUse24HourFormatOf(context);
    return SizedBox(
      width: width,
      child: Column(
        children: [
          for (var hour = 0; hour < 24; hour++)
            SizedBox(
              height: hourHeight,
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    DateTime(2026, 1, 1, hour).formatTime(
                      timeFormat: timeFormat,
                      use24Hour: use24Hour,
                    ),
                    style: context.text.labelSmall?.copyWith(
                      fontSize: 10,
                      color: context.color.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DayTimelineColumn extends StatelessWidget {
  const _DayTimelineColumn({
    required this.day,
    required this.hourHeight,
    required this.blocks,
    required this.onToggleHabit,
    required this.onOpenEvent,
  });

  final DateTime day;
  final double hourHeight;
  final List<_TimelineBlock> blocks;
  final ValueChanged<HabitOccurrenceEntity> onToggleHabit;
  final ValueChanged<EventEntity> onOpenEvent;

  @override
  Widget build(BuildContext context) {
    final isToday = day.isSameCalendarDay(DateTime.now());
    final now = DateTime.now();
    final nowTop = ((now.hour * 60 + now.minute) / 60) * hourHeight;

    return LayoutBuilder(
      builder: (context, constraints) {
        final colWidth = constraints.maxWidth;
        return Stack(
          children: [
            Column(
              children: [
                for (var h = 0; h < 24; h++)
                  Container(
                    height: hourHeight,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: context.appColors.cardBorder,
                          width: 0.6,
                        ),
                        left: BorderSide(
                          color: context.appColors.cardBorder,
                          width: 0.6,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            for (final block in blocks)
              _PositionedBlockWidget(
                block: block,
                colWidth: colWidth,
                hourHeight: hourHeight,
                onTap: () {
                  if (block.event != null) onOpenEvent(block.event!);
                  if (block.habit != null) onToggleHabit(block.habit!);
                },
              ),
            if (isToday)
              Positioned(
                top: nowTop,
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  color: context.color.error,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _PositionedBlockWidget extends StatelessWidget {
  const _PositionedBlockWidget({
    required this.block,
    required this.colWidth,
    required this.hourHeight,
    required this.onTap,
  });

  final _TimelineBlock block;
  final double colWidth;
  final double hourHeight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final top = (block.startMinutes / 60) * hourHeight;
    final rawHeight = ((block.endMinutes - block.startMinutes) / 60) * hourHeight;
    final height = math.max(24.0, rawHeight);
    final sliceWidth = colWidth / block.columnCount;
    final left = block.columnIndex * sliceWidth;
    final tint = AppPaletteSwatches.parseHex(
      block.colorHex,
      fallback: context.color.primary,
    );

    return Positioned(
      top: top,
      left: left + 1,
      width: math.max(12, sliceWidth - 2),
      height: height,
      child: Consumer(
        builder: (context, ref, _) {
          final isBusy = block.busyKey != null &&
              ref.watch(
                completionGuardProvider.select((g) => g.isBusy(block.busyKey!)),
              );
          return Material(
            color: tint.withValues(alpha: block.isCompleted ? 0.1 : 0.2),
            borderRadius: BorderRadius.circular(AppRadius.xs),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.xs),
              onTap: isBusy ? null : onTap,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  border: Border(left: BorderSide(color: tint, width: 3)),
                  borderRadius: BorderRadius.circular(AppRadius.xs),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (isBusy) ...[
                          AxesCompletionSpinner(
                            size: AppSizes.spinnerXs,
                            color: tint,
                            strokeWidth: 1.6,
                          ),
                          AppSpacing.xs.hBox,
                        ],
                        Expanded(
                          child: Text(
                            block.habit != null
                                ? '● ${block.title}'
                                : block.title,
                            maxLines: height > 38 ? 2 : 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.labelSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                              decoration: block.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (block.subtitle != null &&
                        block.subtitle!.isNotEmpty &&
                        height >= 44)
                      Text(
                        block.subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.labelSmall?.copyWith(
                          fontSize: 10,
                          color: context.color.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AllDayChip extends StatelessWidget {
  const _AllDayChip({required this.item});

  final _AllDayChipData item;

  @override
  Widget build(BuildContext context) {
    final tint = AppPaletteSwatches.parseHex(
      item.colorHex,
      fallback: context.color.primary,
    );
    return Consumer(
      builder: (context, ref, _) {
        final isBusy = item.busyKey != null &&
            ref.watch(
              completionGuardProvider.select((g) => g.isBusy(item.busyKey!)),
            );
        return InkWell(
          onTap: isBusy ? null : item.onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: Row(
              children: [
                if (isBusy) ...[
                  AxesCompletionSpinner(
                    size: AppSizes.spinnerXs,
                    color: tint,
                    strokeWidth: 1.5,
                  ),
                  AppSpacing.xxs.hBox,
                ],
                Expanded(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelSmall?.copyWith(
                      fontSize: 10,
                      decoration:
                          item.completed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AllDayChipData {
  const _AllDayChipData({
    required this.label,
    required this.colorHex,
    required this.onTap,
    this.completed = false,
    this.busyKey,
  });

  final String label;
  final String colorHex;
  final VoidCallback onTap;
  final bool completed;
  final String? busyKey;
}

class _TimelineBlock {
  const _TimelineBlock({
    required this.startMinutes,
    required this.endMinutes,
    required this.title,
    required this.colorHex,
    this.subtitle,
    this.isCompleted = false,
    this.busyKey,
    this.event,
    this.habit,
    this.columnIndex = 0,
    this.columnCount = 1,
  });

  final int startMinutes;
  final int endMinutes;
  final String title;
  final String? subtitle;
  final String colorHex;
  final bool isCompleted;
  final String? busyKey;
  final EventEntity? event;
  final HabitOccurrenceEntity? habit;
  final int columnIndex;
  final int columnCount;

  _TimelineBlock copyWith({int? columnIndex, int? columnCount}) {
    return _TimelineBlock(
      startMinutes: startMinutes,
      endMinutes: endMinutes,
      title: title,
      subtitle: subtitle,
      colorHex: colorHex,
      isCompleted: isCompleted,
      busyKey: busyKey,
      event: event,
      habit: habit,
      columnIndex: columnIndex ?? this.columnIndex,
      columnCount: columnCount ?? this.columnCount,
    );
  }
}
