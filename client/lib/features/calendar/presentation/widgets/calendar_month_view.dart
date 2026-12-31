import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:axes_client/core/widgets/axes_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/calendar/presentation/widgets/calendar_agenda_tile.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/widgets/event_detail_sheet.dart';
import 'package:axes_client/features/events/presentation/widgets/quick_create_event_sheet.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Google Calendar-style full-bleed monthly grid rendering events, tasks,
/// habit reminders, and countdowns directly inside each day cell.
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
    final startWeekOn = DateTimeX.parseStartWeekOn(prefs.startWeekOn);
    final weeks = _buildWeeksGrid(focusDate, startWeekOn);
    final always24h = MediaQuery.alwaysUse24HourFormatOf(context);
    final entriesByKey = _buildEntriesByDateKey(context, always24h);

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity.abs() < 250) return;
        final delta = velocity < 0 ? 1 : -1;
        onPageChanged(DateTime(focusDate.year, focusDate.month + delta, 1));
      },
      child: Column(
        children: [
          _WeekdayHeaderRow(
            startWeekOn: startWeekOn,
            showWeekNumbers: prefs.showWeekNumbers,
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final rowHeight = constraints.maxHeight / weeks.length;
                final cellWidth =
                    (constraints.maxWidth - (prefs.showWeekNumbers ? 24 : 0)) /
                    7;
                final showInlineTime = cellWidth >= 88;
                final maxVisibleLines =
                    math.max(0, ((rowHeight - 30) / 19).floor());

                return Column(
                  children: [
                    for (final weekDays in weeks)
                      Expanded(
                        child: _MonthWeekRow(
                          days: weekDays,
                          activeMonth: focusDate.month,
                          focusDate: focusDate,
                          showWeekNumbers: prefs.showWeekNumbers,
                          showInlineTime: showInlineTime,
                          entriesByKey: entriesByKey,
                          maxVisibleLines: maxVisibleLines,
                          onDayTap: (day) {
                            onSelectDay(day);
                            _MonthDayAgendaSheet.show(
                              context,
                              day: day,
                              initialFeed: feed,
                            );
                          },
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<List<DateTime>> _buildWeeksGrid(DateTime focus, int startWeekOn) {
    final firstOfMonth = DateTime(focus.year, focus.month, 1);
    final lastOfMonth = DateTime(focus.year, focus.month + 1, 0);
    final leadingDays = (firstOfMonth.weekday - startWeekOn + 7) % 7;
    final gridStart = firstOfMonth.subtract(Duration(days: leadingDays));
    final totalCells = ((leadingDays + lastOfMonth.day + 6) ~/ 7) * 7;

    final weeks = <List<DateTime>>[];
    for (var offset = 0; offset < totalCells; offset += 7) {
      weeks.add([
        for (var i = 0; i < 7; i++) gridStart.add(Duration(days: offset + i)),
      ]);
    }
    return weeks;
  }

  Map<String, List<_MonthCellEntry>> _buildEntriesByDateKey(
    BuildContext context,
    bool always24h,
  ) {
    final map = <String, List<_MonthCellEntry>>{};

    for (final c in feed.countdownOccurrences) {
      final tint = AppPaletteSwatches.parseHex(
        c.color,
        fallback: context.color.primary,
      );
      map.putIfAbsent(c.dateKey, () => []).add(
            _MonthCellEntry(
              title: c.ageYears != null && c.ageYears! >= 0
                  ? '${c.name} (${c.ageYears})'
                  : c.name,
              color: tint,
              isAllDay: true,
              sortMinutes: -2,
              onTap: () => context.push('/countdowns/${c.countdownId}'),
            ),
          );
    }

    for (final e in feed.events) {
      if (!showCompleted && e.isCompleted) continue;
      final start = e.startDateTime;
      if (start == null) continue;
      final list = listsById[e.listId];
      final tint = AppPaletteSwatches.parseHex(
        list?.color ?? '#3B82F6',
        fallback: context.color.primary,
      );
      final isTimed = e.hasTime && !e.allDay;
      final timeLabel = isTimed
          ? _compactTimeLabel(start, prefs.timeFormat, always24h)
          : null;

      map.putIfAbsent(start.dateKey, () => []).add(
            _MonthCellEntry(
              title: e.title,
              timeLabel: timeLabel,
              color: tint,
              isAllDay: e.allDay,
              isHollowDot: e.type == EventType.task,
              isCompleted: e.isCompleted,
              sortMinutes: isTimed ? start.hour * 60 + start.minute : -1,
              onTap: () => EventDetailSheet.show(context, event: e),
            ),
          );
    }

    for (final h in feed.habitOccurrences) {
      if (!showCompleted && h.completed) continue;
      final tint = AppPaletteSwatches.parseHex(
        h.color,
        fallback: context.color.tertiary,
      );
      final isTimed = !h.allDay;
      final timeLabel = isTimed
          ? _compactTimeLabel(
              h.scheduledDateTime,
              prefs.timeFormat,
              always24h,
            )
          : null;
      final dt = h.scheduledDateTime;
      map.putIfAbsent(h.dateKey, () => []).add(
            _MonthCellEntry(
              title: h.name,
              timeLabel: timeLabel,
              color: tint,
              isAllDay: h.allDay,
              isHollowDot: !h.completed,
              isCompleted: h.completed,
              sortMinutes: isTimed ? dt.hour * 60 + dt.minute : -1,
              onTap: () => context.push('/habits/${h.habitId}'),
            ),
          );
    }

    for (final list in map.values) {
      list.sort((a, b) => a.sortMinutes.compareTo(b.sortMinutes));
    }
    return map;
  }

  String _compactTimeLabel(DateTime dt, String timeFormat, bool always24h) {
    final twentyFour = switch (timeFormat) {
      '24h' => true,
      '12h' => false,
      _ => always24h,
    };
    if (twentyFour) {
      return DateFormat('HH:mm').format(dt);
    }
    final period = dt.hour >= 12 ? 'pm' : 'am';
    final hour12 = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    if (dt.minute == 0) return '$hour12$period';
    return '$hour12:${dt.minute.toString().padLeft(2, '0')}$period';
  }
}

class _WeekdayHeaderRow extends StatelessWidget {
  const _WeekdayHeaderRow({
    required this.startWeekOn,
    required this.showWeekNumbers,
  });

  final int startWeekOn;
  final bool showWeekNumbers;

  static const _labels = <int, String>{
    DateTime.monday: 'MON',
    DateTime.tuesday: 'TUE',
    DateTime.wednesday: 'WED',
    DateTime.thursday: 'THU',
    DateTime.friday: 'FRI',
    DateTime.saturday: 'SAT',
    DateTime.sunday: 'SUN',
  };

  @override
  Widget build(BuildContext context) {
    final weekdays = [
      for (var i = 0; i < 7; i++) ((startWeekOn - 1 + i) % 7) + 1,
    ];

    return Container(
      decoration: BoxDecoration(
        color: context.appColors.subtleSurface,
        border: Border(bottom: BorderSide(color: context.appColors.cardBorder)),
      ),
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          if (showWeekNumbers)
            SizedBox(
              width: 24,
              child: Text(
                'W',
                textAlign: TextAlign.center,
                style: context.text.labelSmall?.copyWith(
                  color: context.color.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          for (final w in weekdays)
            Expanded(
              child: Text(
                _labels[w]!,
                textAlign: TextAlign.center,
                style: context.text.labelSmall?.copyWith(
                  fontSize: 11,
                  color: context.color.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MonthWeekRow extends StatelessWidget {
  const _MonthWeekRow({
    required this.days,
    required this.activeMonth,
    required this.focusDate,
    required this.showWeekNumbers,
    required this.showInlineTime,
    required this.entriesByKey,
    required this.maxVisibleLines,
    required this.onDayTap,
  });

  final List<DateTime> days;
  final int activeMonth;
  final DateTime focusDate;
  final bool showWeekNumbers;
  final bool showInlineTime;
  final Map<String, List<_MonthCellEntry>> entriesByKey;
  final int maxVisibleLines;
  final ValueChanged<DateTime> onDayTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = context.appColors.cardBorder;
    final weekNumber = _isoWeekNumber(days.first);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showWeekNumbers)
          Container(
            width: 24,
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(color: borderColor, width: 0.6),
                bottom: BorderSide(color: borderColor, width: 0.6),
              ),
            ),
            child: Text(
              '$weekNumber',
              style: context.text.labelSmall?.copyWith(
                fontSize: 10,
                color: context.color.onSurfaceVariant,
              ),
            ),
          ),
        for (var i = 0; i < days.length; i++)
          Expanded(
            child: _MonthDayCell(
              day: days[i],
              isInActiveMonth: days[i].month == activeMonth,
              isSelected: days[i].isSameCalendarDay(focusDate),
              entries: entriesByKey[days[i].dateKey] ?? const [],
              maxVisibleLines: maxVisibleLines,
              showInlineTime: showInlineTime,
              showRightBorder: i < days.length - 1,
              onTap: () => onDayTap(days[i]),
            ),
          ),
      ],
    );
  }

  int _isoWeekNumber(DateTime date) {
    final thursday = date.add(Duration(days: DateTime.thursday - date.weekday));
    final firstJan = DateTime(thursday.year, 1, 1);
    return ((thursday.difference(firstJan).inDays) ~/ 7) + 1;
  }
}

class _MonthDayCell extends StatelessWidget {
  const _MonthDayCell({
    required this.day,
    required this.isInActiveMonth,
    required this.isSelected,
    required this.entries,
    required this.maxVisibleLines,
    required this.showInlineTime,
    required this.showRightBorder,
    required this.onTap,
  });

  final DateTime day;
  final bool isInActiveMonth;
  final bool isSelected;
  final List<_MonthCellEntry> entries;
  final int maxVisibleLines;
  final bool showInlineTime;
  final bool showRightBorder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = context.appColors.cardBorder;
    final isToday = day.isSameCalendarDay(DateTime.now());
    final dayLabel =
        day.day == 1 ? '${DateFormat('MMM').format(day)} 1' : '${day.day}';

    final showOverflowBadge =
        maxVisibleLines > 0 && entries.length > maxVisibleLines;
    final visibleCount = showOverflowBadge
        ? math.max(0, maxVisibleLines - 1)
        : math.min(entries.length, maxVisibleLines);
    final hiddenCount = entries.length - visibleCount;

    return Semantics(
      label: DateFormat('EEEE, MMM d').format(day),
      button: true,
      selected: isSelected,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected && !isToday
                ? context.color.primaryContainer.withValues(alpha: 0.14)
                : null,
            border: Border(
              right: showRightBorder
                  ? BorderSide(color: borderColor, width: 0.6)
                  : BorderSide.none,
              bottom: BorderSide(color: borderColor, width: 0.6),
            ),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xxs,
            vertical: 2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _DayNumberBadge(
                label: dayLabel,
                isToday: isToday,
                isSelected: isSelected,
                isInActiveMonth: isInActiveMonth,
                isFirstOfMonth: day.day == 1,
              ),
              AppSpacing.xxs.vBox,
              if (maxVisibleLines <= 0 && entries.isNotEmpty)
                _CompactDotsRow(entries: entries)
              else ...[
                for (var i = 0; i < visibleCount; i++)
                  _CellEntryLine(
                    entry: entries[i],
                    showInlineTime: showInlineTime,
                  ),
                if (hiddenCount > 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xxs,
                    ),
                    child: Text(
                      '+$hiddenCount more',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.labelSmall?.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: context.color.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _DayNumberBadge extends StatelessWidget {
  const _DayNumberBadge({
    required this.label,
    required this.isToday,
    required this.isSelected,
    required this.isInActiveMonth,
    required this.isFirstOfMonth,
  });

  final String label;
  final bool isToday;
  final bool isSelected;
  final bool isInActiveMonth;
  final bool isFirstOfMonth;

  @override
  Widget build(BuildContext context) {
    final textColor = isToday
        ? context.color.onPrimary
        : (isSelected
            ? context.color.onPrimaryContainer
            : (isInActiveMonth
                ? context.color.onSurface
                : context.color.onSurfaceVariant.withValues(alpha: 0.65)));

    return Center(
      child: Container(
        constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
        padding: EdgeInsets.symmetric(
          horizontal: isFirstOfMonth ? AppSpacing.xs : 0,
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isToday
              ? context.color.primary
              : (isSelected
                  ? context.color.primaryContainer
                  : Colors.transparent),
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.clip,
          style: context.text.labelSmall?.copyWith(
            fontSize: 11,
            color: textColor,
            fontWeight:
                isToday || isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _CellEntryLine extends StatelessWidget {
  const _CellEntryLine({
    required this.entry,
    required this.showInlineTime,
  });

  final _MonthCellEntry entry;
  final bool showInlineTime;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.text.labelSmall?.copyWith(
      fontSize: 10.5,
      height: 1.25,
      decoration: entry.isCompleted ? TextDecoration.lineThrough : null,
      color: entry.isCompleted
          ? context.appColors.completedText
          : context.color.onSurface,
    );

    if (entry.isAllDay) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: InkWell(
          onTap: entry.onTap,
          borderRadius: BorderRadius.circular(AppRadius.xs),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color:
                  entry.color.withValues(alpha: entry.isCompleted ? 0.12 : 0.24),
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: Text(
              entry.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: InkWell(
        onTap: entry.onTap,
        borderRadius: BorderRadius.circular(AppRadius.xs),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
          child: Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: entry.isHollowDot ? Colors.transparent : entry.color,
                  border: entry.isHollowDot
                      ? Border.all(color: entry.color, width: 1.4)
                      : null,
                ),
              ),
              AppSpacing.xs.hBox,
              if (showInlineTime && entry.timeLabel != null)
                Text(
                  '${entry.timeLabel!} ',
                  style: textStyle?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ),
              Expanded(
                child: Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactDotsRow extends StatelessWidget {
  const _CompactDotsRow({required this.entries});

  final List<_MonthCellEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (final entry in entries.take(3))
          Container(
            width: 5,
            height: 5,
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: entry.color,
            ),
          ),
      ],
    );
  }
}

class _MonthDayAgendaSheet extends ConsumerWidget {
  const _MonthDayAgendaSheet({
    required this.day,
    required this.initialFeed,
  });

  final DateTime day;
  final CalendarFeedEntity initialFeed;

  static Future<void> show(
    BuildContext context, {
    required DateTime day,
    required CalendarFeedEntity initialFeed,
  }) {
    return showAxesBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _MonthDayAgendaSheet(
        day: day,
        initialFeed: initialFeed,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(effectiveCalendarFeedProvider).value ?? initialFeed;
    final lists =
        ref.watch(listsProvider).value ?? const <CalendarListEntity>[];
    final listsById = {for (final l in lists) l.id: l};
    final showCompleted =
        ref.watch(calendarOptionsProvider.select((o) => o.showCompleted));
    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );

    final key = day.dateKey;
    final dayEvents = feed.events.where((e) {
      if (!showCompleted && e.isCompleted) return false;
      return e.startDateTime?.dateKey == key;
    }).toList();
    final dayHabits = feed.habitOccurrences
        .where((h) => h.dateKey == key && (showCompleted || !h.completed))
        .toList();
    final dayCountdowns =
        feed.countdownOccurrences.where((c) => c.dateKey == key).toList();

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: context.height * 0.72),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      DateFormat('EEEE, MMM d, yyyy').format(day),
                      style: context.text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () {
                      final rootNav = Navigator.of(context, rootNavigator: true);
                      rootNav.pop();
                      QuickCreateEventSheet.show(
                        rootNav.context,
                        initialType: EventType.event,
                        initialDate: day,
                      );
                    },
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Add'),
                  ),
                ],
              ),
              AppSpacing.md.vBox,
              if (dayEvents.isEmpty &&
                  dayHabits.isEmpty &&
                  dayCountdowns.isEmpty)
                const AxesEmptyState(
                  icon: Icons.event_note_outlined,
                  title: 'Nothing scheduled',
                  subtitle: 'Tap Add to schedule an event or task on this day.',
                )
              else
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final c in dayCountdowns) ...[
                        CalendarCountdownAgendaTile(occurrence: c),
                        AppSpacing.xs.vBox,
                      ],
                      for (final h in dayHabits) ...[
                        CalendarHabitAgendaTile(
                          occurrence: h,
                          timeFormat: prefs.timeFormat,
                        ),
                        AppSpacing.xs.vBox,
                      ],
                      for (final e in dayEvents) ...[
                        CalendarEventAgendaItem(
                          event: e,
                          listsById: listsById,
                          prefs: prefs,
                        ),
                        AppSpacing.xs.vBox,
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MonthCellEntry {
  const _MonthCellEntry({
    required this.title,
    required this.color,
    required this.sortMinutes,
    required this.onTap,
    this.timeLabel,
    this.isAllDay = false,
    this.isHollowDot = false,
    this.isCompleted = false,
  });

  final String title;
  final String? timeLabel;
  final Color color;
  final bool isAllDay;
  final bool isHollowDot;
  final bool isCompleted;
  final int sortMinutes;
  final VoidCallback onTap;
}
