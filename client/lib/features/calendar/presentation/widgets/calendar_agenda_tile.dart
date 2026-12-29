import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/events/presentation/widgets/event_detail_sheet.dart';
import 'package:axes_client/features/events/presentation/widgets/event_tile.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

/// Unified agenda card/row for Events, Tasks, Habit reminder occurrences, and
/// Countdown occurrences inside Calendar Month & List views.
class CalendarEventAgendaItem extends ConsumerWidget {
  const CalendarEventAgendaItem({
    super.key,
    required this.event,
    required this.listsById,
    required this.prefs,
  });

  final EventEntity event;
  final Map<String, CalendarListEntity> listsById;
  final UserPreferencesEntity prefs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return EventTile(
      event: event,
      list: listsById[event.listId],
      showListColor: prefs.showListColor,
      hideNote: prefs.hideNote,
      completedTaskStyle: prefs.completedTaskStyle,
      timeFormat: prefs.timeFormat,
      onToggleComplete: () =>
          ref.read(eventActionsProvider.notifier).toggleComplete(event),
      onTap: () => EventDetailSheet.show(context, event: event),
    );
  }
}

class CalendarHabitAgendaTile extends ConsumerWidget {
  const CalendarHabitAgendaTile({
    super.key,
    required this.occurrence,
    required this.timeFormat,
  });

  final HabitOccurrenceEntity occurrence;
  final String timeFormat;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accent = AppPaletteSwatches.parseHex(
      occurrence.color,
      fallback: context.color.primary,
    );
    final use24Hour = MediaQuery.alwaysUse24HourFormatOf(context);
    final timeStr = occurrence.allDay
        ? 'All day'
        : occurrence.scheduledDateTime.formatTime(
            timeFormat: timeFormat,
            use24Hour: use24Hour,
          );

    return AxesCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      onTap: () => context.push('/habits/${occurrence.habitId}'),
      child: Row(
        children: [
          EntityIconBadge(
            iconKey: occurrence.icon,
            colorHex: occurrence.color,
            size: AppSizes.iconBadgeSm,
          ),
          AppSpacing.md.hBox,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  occurrence.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    decoration: occurrence.completed
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                Text(
                  'Habit • $timeStr',
                  style: context.text.labelSmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip:
                occurrence.completed ? 'Uncheck habit' : 'Complete habit',
            onPressed: () {
              ref.read(habitsProvider.notifier).logHabit(
                    LogHabitParams(
                      habitId: occurrence.habitId,
                      dateKey: occurrence.dateKey,
                      completed: !occurrence.completed,
                      value: !occurrence.completed
                          ? occurrence.goal.targetAmount
                          : 0,
                    ),
                  );
            },
            icon: Icon(
              occurrence.completed
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: occurrence.completed ? accent : context.color.outline,
            ),
          ),
        ],
      ),
    );
  }
}

class CalendarCountdownAgendaTile extends StatelessWidget {
  const CalendarCountdownAgendaTile({super.key, required this.occurrence});

  final CountdownOccurrenceEntity occurrence;

  @override
  Widget build(BuildContext context) {
    final ageSuffix = occurrence.ageYears != null && occurrence.ageYears! >= 0
        ? ' (${occurrence.ageYears} yrs)'
        : '';

    return AxesCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      onTap: () => context.push('/countdowns/${occurrence.countdownId}'),
      child: Row(
        children: [
          EntityIconBadge(
            iconKey: occurrence.icon,
            colorHex: occurrence.color,
            size: AppSizes.iconBadgeSm,
          ),
          AppSpacing.md.hBox,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${occurrence.name}$ageSuffix',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Countdown • ${occurrence.type.name}',
                  style: context.text.labelSmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
