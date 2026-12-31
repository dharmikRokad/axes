import 'package:flutter/material.dart';
import 'package:axes_client/core/widgets/axes_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/state/completion_guard_provider.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/core/widgets/axes_snackbar.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/core/widgets/cosmic_scaffold.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/countdowns/presentation/widgets/countdown_card.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/events/presentation/widgets/connected_event_tile.dart';
import 'package:axes_client/features/events/presentation/widgets/quick_create_event_sheet.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/habits/presentation/widgets/habit_card.dart';
import 'package:axes_client/features/habits/presentation/widgets/habit_goal_dialog.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:axes_client/features/today/domain/entities/today_summary_entity.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';

/// Master daily view combining Overdue (+ bulk Postpone), Events, Tasks, Habits,
/// Countdowns, and Completed items.
class TodayPage extends ConsumerWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(todaySelectedDateProvider);
    final summaryAsync = ref.watch(todaySummaryProvider);
    final isToday = selectedDate.isSameCalendarDay(DateTime.now());

    return CosmicScaffold(
      pageProgress: 0.2,
      appBar: AppBar(
        leading: AxesShellScope.leadingDrawerButton(context),
        title: Text(
          isToday
              ? 'Today'
              : DateFormat('EEE, MMM d').format(selectedDate),
        ),
        actions: [
          if (!isToday)
            TextButton(
              onPressed: () =>
                  ref.read(todaySelectedDateProvider.notifier).goToday(),
              child: const Text('Today'),
            ),
          IconButton(
            tooltip: 'Change day',
            onPressed: () => _pickDate(context, ref, selectedDate),
            icon: const Icon(Icons.calendar_today_outlined),
          ),
        ],
      ),
      floatingActionButton: AxesShellScope.showPageFab(context)
          ? FloatingActionButton(
              tooltip: 'Quick Add',
              onPressed: () => TodayPage.showQuickAddSheet(context, selectedDate),
              child: const Icon(Icons.add_rounded),
            )
          : null,
      body: SafeArea(
        child: summaryAsync.when(
          skipLoadingOnReload: true,
          skipLoadingOnRefresh: true,
          loading: () => const AxesLoadingView(),
          error: (error, _) => AxesErrorView(
            message: error.toString(),
            onRetry: () => ref.read(todaySummaryProvider.notifier).refresh(),
          ),
          data: (summary) => _TodayContent(
            summary: summary,
            selectedDate: selectedDate,
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate(
    BuildContext context,
    WidgetRef ref,
    DateTime current,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(current.year - 2),
      lastDate: DateTime(current.year + 5),
    );
    if (picked != null && context.mounted) {
      ref.read(todaySelectedDateProvider.notifier).selectDate(picked);
    }
  }

  static Future<void> showQuickAddSheet(
    BuildContext context,
    DateTime selectedDate,
  ) async {
    final choice = await showAxesBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.task_alt_rounded),
              title: const Text('New Task'),
              subtitle: const Text('Quick reminder or errand'),
              onTap: () => Navigator.of(ctx).pop('task'),
            ),
            ListTile(
              leading: const Icon(Icons.event_rounded),
              title: const Text('New Event'),
              subtitle: const Text('Time-blocked schedule item'),
              onTap: () => Navigator.of(ctx).pop('event'),
            ),
            ListTile(
              leading: const Icon(Icons.repeat_rounded),
              title: const Text('New Habit'),
              subtitle: const Text('Daily routine & goal tracking'),
              onTap: () => Navigator.of(ctx).pop('habit'),
            ),
            ListTile(
              leading: const Icon(Icons.hourglass_bottom_rounded),
              title: const Text('New Countdown'),
              subtitle: const Text('Birthday, holiday, or milestone'),
              onTap: () => Navigator.of(ctx).pop('countdown'),
            ),
          ],
        ),
      ),
    );
    if (choice == null || !context.mounted) return;
    if (choice == 'task') {
      await QuickCreateEventSheet.show(
        context,
        initialType: EventType.task,
        initialDate: selectedDate,
      );
    } else if (choice == 'event') {
      await QuickCreateEventSheet.show(
        context,
        initialType: EventType.event,
        initialDate: selectedDate,
      );
    } else if (choice == 'habit') {
      await context.push('/habits/new');
    } else if (choice == 'countdown') {
      await context.push('/countdowns/new');
    }
  }
}

class _TodayContent extends ConsumerWidget {
  const _TodayContent({
    required this.summary,
    required this.selectedDate,
  });

  final TodaySummaryEntity summary;
  final DateTime selectedDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lists = ref.watch(listsProvider).value ?? const <CalendarListEntity>[];
    final listMap = {for (final l in lists) l.id: l};
    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );

    final hasAnything = summary.overdue.isNotEmpty ||
        summary.events.isNotEmpty ||
        summary.tasks.isNotEmpty ||
        summary.habits.isNotEmpty ||
        summary.countdowns.isNotEmpty ||
        summary.completed.isNotEmpty;

    if (!hasAnything) {
      return RefreshIndicator(
        onRefresh: () => ref.read(todaySummaryProvider.notifier).refresh(),
        child: ListView(
          children: const [
            SizedBox(height: 120),
            AxesEmptyState(
              icon: Icons.wb_sunny_outlined,
              title: 'All clear for today',
              subtitle: 'Tap + to add an event, task, habit, or countdown.',
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(todaySummaryProvider.notifier).refresh(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.xxl * 2,
        ),
        children: [
          _TodayStatsStrip(counts: summary.counts),
          AppSpacing.md.vBox,
          if (summary.overdue.isNotEmpty) ...[
            AxesCollapsibleSection(
              title: 'Overdue',
              count: summary.overdue.length,
              trailingAction: TextButton(
                onPressed: () => _postponeOverdue(context, ref),
                child: Text(
                  'Postpone',
                  style: context.text.labelLarge?.copyWith(
                    color: context.appColors.overdueText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              children: _buildEventRows(
                context,
                ref,
                summary.overdue,
                listMap,
                prefs,
                isOverdue: true,
              ),
            ),
            AppSpacing.md.vBox,
          ],
          if (summary.events.isNotEmpty) ...[
            AxesCollapsibleSection(
              title: 'Events',
              count: summary.events.length,
              children: _buildEventRows(
                context,
                ref,
                summary.events,
                listMap,
                prefs,
              ),
            ),
            AppSpacing.md.vBox,
          ],
          if (summary.tasks.isNotEmpty) ...[
            AxesCollapsibleSection(
              title: 'Tasks',
              count: summary.tasks.length,
              children: _buildEventRows(
                context,
                ref,
                summary.tasks,
                listMap,
                prefs,
              ),
            ),
            AppSpacing.md.vBox,
          ],
          if (summary.habits.isNotEmpty) ...[
            AxesCollapsibleSection(
              title: 'Habit',
              count: summary.habits.length,
              children: [
                for (final habit in summary.habits)
                  Consumer(
                    builder: (context, habitRef, _) {
                      final habitKey =
                          CompletionKeys.habitForDate(habit.id, selectedDate);
                      final isLoading = habitRef.watch(
                        completionGuardProvider
                            .select((g) => g.isBusy(habitKey)),
                      );
                      final patch = habitRef.watch(
                        calendarOptimisticPatchesProvider.select(
                          (s) => s.resolveHabitPatch(
                            habit.id,
                            selectedDate.dateKey,
                          ),
                        ),
                      );
                      final effectiveHabit = patch == null
                          ? habit
                          : habit.copyWith(
                              dateLog: (habit.dateLog ??
                                      HabitLogEntity(
                                        id: '',
                                        habitId: habit.id,
                                        ownerId: habit.ownerId,
                                        dateKey: selectedDate.dateKey,
                                      ))
                                  .copyWith(
                                completed: patch.completed,
                                value: patch.value,
                              ),
                            );
                      return HabitCard(
                        habit: effectiveHabit,
                        isLoading: isLoading,
                        onCardTap: () => context.push('/habits/${habit.id}'),
                        onCheckTap: () =>
                            _checkHabit(context, ref, effectiveHabit),
                        onCheckLongPress: () =>
                            _openHabitDialog(context, ref, effectiveHabit),
                      );
                    },
                  ),
              ],
            ),
            AppSpacing.md.vBox,
          ],
          if (summary.countdowns.isNotEmpty) ...[
            AxesCollapsibleSection(
              title: 'Countdowns',
              count: summary.countdowns.length,
              children: [
                for (final item in summary.countdowns)
                  CountdownCard(
                    countdown: item,
                    onTap: () =>
                        context.push('/countdowns/${item.id}', extra: item),
                  ),
              ],
            ),
            AppSpacing.md.vBox,
          ],
          if (summary.completed.isNotEmpty)
            AxesCollapsibleSection(
              title: 'Completed',
              count: summary.completed.length,
              initiallyExpanded: false,
              children: _buildEventRows(
                context,
                ref,
                summary.completed,
                listMap,
                prefs,
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _buildEventRows(
    BuildContext context,
    WidgetRef ref,
    List<EventEntity> items,
    Map<String, CalendarListEntity> listMap,
    UserPreferencesEntity prefs, {
    bool isOverdue = false,
  }) {
    return [
      for (final event in items)
        ConnectedEventTile(
          event: event,
          list: listMap[event.listId],
          prefs: prefs,
          isOverdue: isOverdue,
        ),
    ];
  }

  Future<void> _postponeOverdue(BuildContext context, WidgetRef ref) async {
    final failure = await ref.read(eventActionsProvider.notifier).postponeEvents(
          targetDate: selectedDate,
          overdueBefore: selectedDate.startOfDay,
        );
    if (!context.mounted) return;
    if (failure != null) {
      AxesSnackBar.error(context, failure.message);
      return;
    }
    AxesSnackBar.success(
      context,
      'Overdue items moved to ${selectedDate.formatRelativeLabel()}',
    );
  }

  Future<void> _checkHabit(
    BuildContext context,
    WidgetRef ref,
    HabitEntity habit,
  ) async {
    if (habit.autoPopupLog ||
        habit.goal.checkingMode == HabitCheckingMode.manual) {
      await _openHabitDialog(context, ref, habit);
      return;
    }

    final isDone = habit.dateLog?.completed ?? false;
    final params = habit.goal.type == HabitGoalType.reachAmount &&
            habit.goal.checkingMode == HabitCheckingMode.auto &&
            !isDone
        ? LogHabitParams(
            habitId: habit.id,
            dateKey: selectedDate.dateKey,
            incrementBy: habit.goal.recordStep,
          )
        : LogHabitParams(
            habitId: habit.id,
            dateKey: selectedDate.dateKey,
            completed: !isDone,
            value: !isDone ? habit.goal.targetAmount : 0,
          );

    final result = await ref.read(habitsProvider.notifier).logHabit(params);
    if (!context.mounted) return;
    result?.fold(
      (f) => AxesSnackBar.error(context, f.message),
      (_) {},
    );
  }

  Future<void> _openHabitDialog(
    BuildContext context,
    WidgetRef ref,
    HabitEntity habit,
  ) async {
    final res = await HabitGoalDialog.show(context, habit: habit);
    if (res == null || !context.mounted) return;

    final result = await ref.read(habitsProvider.notifier).logHabit(
          LogHabitParams(
            habitId: habit.id,
            dateKey: selectedDate.dateKey,
            value: res.value,
            completed: res.completed,
            note: res.note,
          ),
        );
    if (!context.mounted) return;
    result?.fold(
      (f) => AxesSnackBar.error(context, f.message),
      (_) {},
    );
  }
}

class _TodayStatsStrip extends StatelessWidget {
  const _TodayStatsStrip({required this.counts});

  final TodayCountsEntity counts;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        _StatPill(
          label: 'Due',
          count: counts.activeTotal,
          color: context.color.primary,
        ),
        if (counts.overdue > 0)
          _StatPill(
            label: 'Overdue',
            count: counts.overdue,
            color: context.appColors.overdueText,
          ),
        if (counts.habits > 0)
          _StatPill(
            label: counts.habits == 1 ? 'Habit' : 'Habits',
            count: counts.habits,
            color: context.appColors.streakAccent,
          ),
        if (counts.countdowns > 0)
          _StatPill(
            label: counts.countdowns == 1 ? 'Countdown' : 'Countdowns',
            count: counts.countdowns,
            color: context.appColors.success,
          ),
      ],
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        '$count $label',
        style: context.text.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
