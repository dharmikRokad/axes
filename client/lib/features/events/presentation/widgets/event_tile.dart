import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_completion_spinner.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

/// Presentational card/row for a single Event or Task item.
class EventTile extends StatelessWidget {
  const EventTile({
    super.key,
    required this.event,
    required this.onToggleComplete,
    required this.onTap,
    this.list,
    this.showListColor = true,
    this.hideNote = false,
    this.completedTaskStyle = 'default',
    this.timeFormat = 'system',
    this.isOverdue = false,
    this.isToggling = false,
  });

  final EventEntity event;
  final CalendarListEntity? list;
  final VoidCallback onToggleComplete;
  final VoidCallback onTap;
  final bool showListColor;
  final bool hideNote;
  final String completedTaskStyle;
  final String timeFormat;
  final bool isOverdue;
  final bool isToggling;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final listTint = list == null
        ? context.color.primary
        : AppPaletteSwatches.parseHex(
            list!.color,
            fallback: context.color.primary,
          );
    final strikethrough =
        event.isCompleted && completedTaskStyle == 'strikethrough';

    return Opacity(
      opacity: event.isCompleted ? 0.62 : 1,
      child: AxesCard(
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showListColor)
                Container(
                  width: AppSizes.priorityStripWidth,
                  margin: const EdgeInsets.only(
                    left: AppSpacing.sm,
                    top: AppSpacing.md,
                    bottom: AppSpacing.md,
                  ),
                  decoration: BoxDecoration(
                    color: listTint,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _EventCheckButton(
                      isCompleted: event.isCompleted,
                      priority: event.priority,
                      isToggling: isToggling,
                      onPressed: onToggleComplete,
                    ),
                    Expanded(
                      child: _EventTileContent(
                        event: event,
                        list: list,
                        showListColor: showListColor,
                        hideNote: hideNote,
                        strikethrough: strikethrough,
                        timeFormat: timeFormat,
                        isOverdue: isOverdue,
                        overdueColor: colors.overdueText,
                      ).paddingOnly(
                        top: AppSpacing.md,
                        right: AppSpacing.md,
                        bottom: AppSpacing.md,
                      ),
                    ),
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

class _EventCheckButton extends StatelessWidget {
  const _EventCheckButton({
    required this.isCompleted,
    required this.priority,
    required this.isToggling,
    required this.onPressed,
  });

  final bool isCompleted;
  final EventPriority priority;
  final bool isToggling;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final borderColor = switch (priority) {
      EventPriority.high => colors.priorityHigh,
      EventPriority.medium => colors.priorityMedium,
      EventPriority.low => colors.priorityLow,
      EventPriority.none => context.color.outline,
    };

    return Semantics(
      label: isToggling
          ? 'Updating item'
          : (isCompleted ? 'Mark incomplete' : 'Mark complete'),
      enabled: !isToggling,
      button: true,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: isToggling ? () {} : onPressed,
        child: SizedBox(
          width: AppSizes.minTouchTarget,
          height: AppSizes.minTouchTarget,
          child: Center(
            child: AnimatedSwitcher(
              duration: AppDurations.fast,
              child: isToggling
                  ? AxesCompletionSpinner(
                      key: const ValueKey('toggling'),
                      size: AppSizes.spinnerSm,
                      color: borderColor,
                    )
                  : AnimatedContainer(
                      key: ValueKey('check_$isCompleted'),
                      duration: AppDurations.fast,
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? context.color.primary
                            : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isCompleted
                              ? context.color.primary
                              : borderColor,
                          width: 2,
                        ),
                      ),
                      child: isCompleted
                          ? Icon(
                              Icons.check_rounded,
                              size: 14,
                              color: context.color.onPrimary,
                            )
                          : null,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EventTileContent extends StatelessWidget {
  const _EventTileContent({
    required this.event,
    required this.list,
    required this.showListColor,
    required this.hideNote,
    required this.strikethrough,
    required this.timeFormat,
    required this.isOverdue,
    required this.overdueColor,
  });

  final EventEntity event;
  final CalendarListEntity? list;
  final bool showListColor;
  final bool hideNote;
  final bool strikethrough;
  final String timeFormat;
  final bool isOverdue;
  final Color overdueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                event.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  decoration:
                      strikethrough ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            if (event.priority != EventPriority.none) ...[
              AppSpacing.xs.hBox,
              PriorityFlag(priority: event.priority.name, size: 16),
            ],
          ],
        ),
        if (!hideNote && event.description.isNotEmpty) ...[
          AppSpacing.xxs.vBox,
          Text(
            event.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySmall?.copyWith(
              color: context.color.onSurfaceVariant,
            ),
          ),
        ],
        AppSpacing.xs.vBox,
        _EventMetadataWrap(
          event: event,
          list: list,
          showListColor: showListColor,
          timeFormat: timeFormat,
          isOverdue: isOverdue,
          overdueColor: overdueColor,
        ),
      ],
    );
  }
}

class _EventMetadataWrap extends StatelessWidget {
  const _EventMetadataWrap({
    required this.event,
    required this.list,
    required this.showListColor,
    required this.timeFormat,
    required this.isOverdue,
    required this.overdueColor,
  });

  final EventEntity event;
  final CalendarListEntity? list;
  final bool showListColor;
  final String timeFormat;
  final bool isOverdue;
  final Color overdueColor;

  @override
  Widget build(BuildContext context) {
    final use24Hour = MediaQuery.alwaysUse24HourFormatOf(context);
    final timeLabel = _buildTimeLabel(use24Hour);
    final completedSubtasks =
        event.subtasks.where((s) => s.isCompleted).length;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xxs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _TypeBadge(type: event.type),
        if (timeLabel != null)
          Text(
            timeLabel,
            style: context.text.labelSmall?.copyWith(
              color: isOverdue
                  ? overdueColor
                  : context.color.onSurfaceVariant,
              fontWeight: isOverdue ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        if (event.reminders.isNotEmpty)
          Icon(
            Icons.notifications_active_outlined,
            size: 14,
            color: context.color.onSurfaceVariant,
          ),
        if (event.recurrenceRule != null && event.recurrenceRule!.isNotEmpty)
          Icon(
            Icons.repeat_rounded,
            size: 14,
            color: context.color.onSurfaceVariant,
          ),
        if (event.subtasks.isNotEmpty)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.checklist_rounded,
                size: 14,
                color: context.color.onSurfaceVariant,
              ),
              AppSpacing.xxs.hBox,
              Text(
                '$completedSubtasks/${event.subtasks.length}',
                style: context.text.labelSmall?.copyWith(
                  color: context.color.onSurfaceVariant,
                ),
              ),
            ],
          ),
        if (list != null)
          Text(
            list!.name,
            style: context.text.labelSmall?.copyWith(
              color: showListColor
                  ? AppPaletteSwatches.parseHex(
                      list!.color,
                      fallback: context.color.primary,
                    )
                  : context.color.onSurfaceVariant,
            ),
          ),
        for (final tag in event.tags)
          Text(
            '#$tag',
            style: context.text.labelSmall?.copyWith(
              color: context.color.primary,
            ),
          ),
      ],
    );
  }

  String? _buildTimeLabel(bool use24Hour) {
    final start = event.startDateTime;
    if (start == null) return null;
    final datePart = start.formatRelativeLabel();
    if (event.allDay || !event.hasTime) return datePart;
    final startStr = start.formatTime(
      timeFormat: timeFormat,
      use24Hour: use24Hour,
    );
    final end = event.endDateTime;
    if (event.type == EventType.event && end != null) {
      final endStr = end.formatTime(
        timeFormat: timeFormat,
        use24Hour: use24Hour,
      );
      return '$datePart • $startStr–$endStr';
    }
    return '$datePart • $startStr';
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final EventType type;

  @override
  Widget build(BuildContext context) {
    final isEvent = type == EventType.event;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: isEvent
            ? context.color.primaryContainer
            : context.appColors.subtleSurface,
        borderRadius: BorderRadius.circular(AppRadius.xs),
      ),
      child: Text(
        isEvent ? 'Event' : 'Task',
        style: context.text.labelSmall?.copyWith(
          color: isEvent
              ? context.color.onPrimaryContainer
              : context.color.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
