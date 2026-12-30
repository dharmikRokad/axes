import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_completion_spinner.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';

/// Reusable Habit check-in row shared between HabitsPage and TodayPage.
class HabitCard extends StatelessWidget {
  const HabitCard({
    super.key,
    required this.habit,
    required this.onCheckTap,
    required this.onCardTap,
    this.onCheckLongPress,
    this.isLoading = false,
  });

  final HabitEntity habit;
  final VoidCallback onCheckTap;
  final VoidCallback onCardTap;
  final VoidCallback? onCheckLongPress;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final isDone = habit.dateLog?.completed ?? false;
    final currentVal = habit.dateLog?.value ?? 0;
    final accent = AppPaletteSwatches.parseHex(
      habit.color,
      fallback: context.color.primary,
    );

    return Opacity(
      opacity: isDone ? 0.72 : 1,
      child: AxesCard(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        onTap: onCardTap,
        child: Row(
          children: [
            EntityIconBadge(
              iconKey: habit.icon,
              colorHex: habit.color,
              size: AppSizes.iconBadgeMd,
            ),
            AppSpacing.md.hBox,
            Expanded(
              child: _HabitInfoColumn(
                habit: habit,
                currentValue: currentVal,
                isDone: isDone,
                accent: accent,
              ),
            ),
            AppSpacing.sm.hBox,
            _HabitStreakChip(streak: habit.currentStreak),
            AppSpacing.xs.hBox,
            _HabitCheckCircle(
              isDone: isDone,
              isLoading: isLoading,
              accent: accent,
              onTap: onCheckTap,
              onLongPress: onCheckLongPress,
            ),
          ],
        ),
      ),
    );
  }
}

class _HabitInfoColumn extends StatelessWidget {
  const _HabitInfoColumn({
    required this.habit,
    required this.currentValue,
    required this.isDone,
    required this.accent,
  });

  final HabitEntity habit;
  final double currentValue;
  final bool isDone;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final goal = habit.goal;
    final showProgress = goal.type == HabitGoalType.reachAmount &&
        goal.targetAmount > 0;
    final progress = showProgress
        ? (currentValue / goal.targetAmount).clamp(0.0, 1.0)
        : (isDone ? 1.0 : 0.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          habit.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        if (habit.description.isNotEmpty) ...[
          AppSpacing.xxs.vBox,
          Text(
            habit.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySmall?.copyWith(
              color: context.color.onSurfaceVariant,
            ),
          ),
        ],
        if (showProgress) ...[
          AppSpacing.xs.vBox,
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5,
                    backgroundColor: accent.withValues(alpha: 0.16),
                    valueColor: AlwaysStoppedAnimation(accent),
                  ),
                ),
              ),
              AppSpacing.sm.hBox,
              Text(
                '${_numLabel(currentValue)}/${_numLabel(goal.targetAmount)} ${goal.unit}',
                style: context.text.labelSmall?.copyWith(
                  color: context.color.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ] else if (habit.reminders.isNotEmpty) ...[
          AppSpacing.xxs.vBox,
          Text(
            habit.reminders.join(' • '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.labelSmall?.copyWith(
              color: context.color.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  String _numLabel(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
}

class _HabitStreakChip extends StatelessWidget {
  const _HabitStreakChip({required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    if (streak <= 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: context.appColors.streakAccent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            size: 14,
            color: context.appColors.streakAccent,
          ),
          AppSpacing.xxs.hBox,
          Text(
            '$streak',
            style: context.text.labelSmall?.copyWith(
              color: context.appColors.streakAccent,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _HabitCheckCircle extends StatelessWidget {
  const _HabitCheckCircle({
    required this.isDone,
    required this.isLoading,
    required this.accent,
    required this.onTap,
    this.onLongPress,
  });

  final bool isDone;
  final bool isLoading;
  final Color accent;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: isLoading
          ? 'Updating habit'
          : (isDone ? 'Uncheck habit' : 'Check in habit'),
      enabled: !isLoading,
      button: true,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: isLoading ? () {} : onTap,
        onLongPress: isLoading ? () {} : onLongPress,
        child: SizedBox(
          width: AppSizes.minTouchTarget,
          height: AppSizes.minTouchTarget,
          child: Center(
            child: AnimatedContainer(
              duration: AppDurations.fast,
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: !isLoading && isDone ? accent : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: (isDone || isLoading)
                      ? accent
                      : context.color.outline,
                  width: 2,
                ),
              ),
              child: AnimatedSwitcher(
                duration: AppDurations.fast,
                child: isLoading
                    ? AxesCompletionSpinner(
                        key: const ValueKey('loading'),
                        size: AppSizes.spinnerSm,
                        color: accent,
                      )
                    : isDone
                        ? Icon(
                            Icons.check_rounded,
                            key: const ValueKey('done'),
                            size: 16,
                            color: ColorScheme.fromSeed(
                              seedColor: accent,
                              brightness:
                                  ThemeData.estimateBrightnessForColor(accent),
                            ).onPrimary,
                          )
                        : Icon(
                            Icons.add_rounded,
                            key: const ValueKey('idle'),
                            size: 16,
                            color: context.color.onSurfaceVariant,
                          ),
              ),
            ).centered(),
          ),
        ),
      ),
    );
  }
}
