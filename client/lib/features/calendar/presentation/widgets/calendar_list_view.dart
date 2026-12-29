import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/calendar/presentation/widgets/calendar_agenda_tile.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

/// Chronological agenda list across all days in [feed] with events, tasks,
/// habit reminders, and countdowns.
class CalendarListView extends StatelessWidget {
  const CalendarListView({
    super.key,
    required this.feed,
    required this.listsById,
    required this.prefs,
    required this.showCompleted,
    required this.onRefresh,
  });

  final CalendarFeedEntity feed;
  final Map<String, CalendarListEntity> listsById;
  final UserPreferencesEntity prefs;
  final bool showCompleted;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final buckets = <String, _DayBucket>{};

    for (final e in feed.events) {
      if (!showCompleted && e.isCompleted) continue;
      final dt = e.startDateTime;
      if (dt == null) continue;
      buckets
          .putIfAbsent(dt.dateKey, () => _DayBucket(dt.startOfDay))
          .events
          .add(e);
    }

    for (final h in feed.habitOccurrences) {
      if (!showCompleted && h.completed) continue;
      buckets
          .putIfAbsent(h.dateKey, () => _DayBucket(h.scheduledDateTime.startOfDay))
          .habits
          .add(h);
    }

    for (final c in feed.countdownOccurrences) {
      buckets
          .putIfAbsent(c.dateKey, () => _DayBucket(c.scheduledDateTime.startOfDay))
          .countdowns
          .add(c);
    }

    final sortedKeys = buckets.keys.toList()..sort();
    if (sortedKeys.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          children: const [
            SizedBox(height: 120),
            AxesEmptyState(
              icon: Icons.event_available_rounded,
              title: 'Nothing scheduled in this range',
              subtitle: 'Switch calendar range or tap + to add items.',
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xxl * 2,
        ),
        itemCount: sortedKeys.length,
        separatorBuilder: (_, _) => AppSpacing.lg.vBox,
        itemBuilder: (context, index) {
          final bucket = buckets[sortedKeys[index]]!;
          final isToday = bucket.day.isSameCalendarDay(DateTime.now());

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${bucket.day.formatRelativeLabel()} • ${DateFormat('EEE, MMM d').format(bucket.day)}',
                style: context.text.titleSmall?.copyWith(
                  color: isToday
                      ? context.color.primary
                      : context.color.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
              AppSpacing.sm.vBox,
              for (final c in bucket.countdowns) ...[
                CalendarCountdownAgendaTile(occurrence: c),
                AppSpacing.xs.vBox,
              ],
              for (final h in bucket.habits) ...[
                CalendarHabitAgendaTile(
                  occurrence: h,
                  timeFormat: prefs.timeFormat,
                ),
                AppSpacing.xs.vBox,
              ],
              for (final e in bucket.events) ...[
                CalendarEventAgendaItem(
                  event: e,
                  listsById: listsById,
                  prefs: prefs,
                ),
                AppSpacing.xs.vBox,
              ],
            ],
          );
        },
      ),
    );
  }
}

class _DayBucket {
  _DayBucket(this.day);

  final DateTime day;
  final List<EventEntity> events = [];
  final List<HabitOccurrenceEntity> habits = [];
  final List<CountdownOccurrenceEntity> countdowns = [];
}
