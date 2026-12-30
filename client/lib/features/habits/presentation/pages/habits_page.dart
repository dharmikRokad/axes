import 'package:flutter/material.dart';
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
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/habits/presentation/widgets/habit_card.dart';
import 'package:axes_client/features/habits/presentation/widgets/habit_goal_dialog.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Main Habits screen with 7-day selector bar and section-grouped habit cards.
class HabitsPage extends ConsumerWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(habitSelectedDateProvider);
    final includeArchived = ref.watch(habitIncludeArchivedProvider);
    final habitsAsync = ref.watch(habitsProvider);
    final startWeekOnStr = ref.watch(
      settingsProvider.select((s) => s.value?.startWeekOn ?? 'monday'),
    );
    final startWeekOn = DateTimeX.parseStartWeekOn(startWeekOnStr);

    return CosmicScaffold(
      pageProgress: 1.05,
      appBar: AppBar(
        leading: AxesShellScope.leadingDrawerButton(context),
        title: const Text('Habits'),
        actions: [
          if (!selectedDate.isSameCalendarDay(DateTime.now()))
            TextButton(
              onPressed: () =>
                  ref.read(habitSelectedDateProvider.notifier).goToday(),
              child: const Text('Today'),
            ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'archived') {
                ref.read(habitIncludeArchivedProvider.notifier).toggle();
              }
            },
            itemBuilder: (_) => [
              CheckedPopupMenuItem(
                value: 'archived',
                checked: includeArchived,
                child: const Text('Show Archived'),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: AxesShellScope.showPageFab(context)
          ? FloatingActionButton(
              tooltip: 'New Habit',
              onPressed: () => context.push('/habits/new'),
              child: const Icon(Icons.add_rounded),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            _HabitWeekStrip(
              selectedDate: selectedDate,
              startWeekOn: startWeekOn,
              onSelectDate: (d) =>
                  ref.read(habitSelectedDateProvider.notifier).selectDate(d),
            ),
            Expanded(
              child: habitsAsync.when(
                skipLoadingOnReload: true,
                skipLoadingOnRefresh: true,
                loading: () => const AxesLoadingView(),
                error: (error, _) => AxesErrorView(
                  message: error.toString(),
                  onRetry: () => ref.read(habitsProvider.notifier).refresh(),
                ),
                data: (habits) {
                  if (habits.isEmpty) {
                    return AxesEmptyState(
                      icon: Icons.repeat_rounded,
                      title: 'Build your daily routines',
                      subtitle:
                          'Create a habit with goals and reminder times to see it here and on your calendar.',
                      actionLabel: 'Create Habit',
                      onAction: () => context.push('/habits/new'),
                    );
                  }
                  return _HabitSectionList(
                    habits: habits,
                    selectedDate: selectedDate,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HabitWeekStrip extends StatelessWidget {
  const _HabitWeekStrip({
    required this.selectedDate,
    required this.startWeekOn,
    required this.onSelectDate,
  });

  final DateTime selectedDate;
  final int startWeekOn;
  final ValueChanged<DateTime> onSelectDate;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().startOfDay;
    final diff = (selectedDate.weekday - startWeekOn + 7) % 7;
    final weekStart = selectedDate.subtract(Duration(days: diff));
    final days = [
      for (var i = 0; i < 7; i++) weekStart.add(Duration(days: i)),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: context.appColors.subtleSurface,
        border: Border(bottom: BorderSide(color: context.appColors.cardBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: days.map((day) {
          final isSelected = day.isSameCalendarDay(selectedDate);
          final isToday = day.isSameCalendarDay(today);

          return Expanded(
            child: Semantics(
              label: DateFormat('EEEE, MMM d').format(day),
              selected: isSelected,
              button: true,
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.small),
                onTap: () => onSelectDate(day),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateFormat('E').format(day).substring(0, 1),
                        style: context.text.labelSmall?.copyWith(
                          color: isSelected
                              ? context.color.primary
                              : context.color.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      AppSpacing.xs.vBox,
                      AnimatedContainer(
                        duration: AppDurations.fast,
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? context.color.primary
                              : (isToday
                                  ? context.color.primaryContainer
                                  : Colors.transparent),
                        ),
                        child: Text(
                          '${day.day}',
                          style: context.text.bodyMedium?.copyWith(
                            color: isSelected
                                ? context.color.onPrimary
                                : (isToday
                                    ? context.color.onPrimaryContainer
                                    : context.color.onSurface),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _HabitSectionList extends ConsumerWidget {
  const _HabitSectionList({
    required this.habits,
    required this.selectedDate,
  });

  final List<HabitEntity> habits;
  final DateTime selectedDate;

  static const _preferredOrder = ['Morning', 'Afternoon', 'Night', 'Others'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final grouped = <String, List<HabitEntity>>{};
    for (final h in habits) {
      grouped.putIfAbsent(h.section, () => []).add(h);
    }

    final sectionKeys = grouped.keys.toList()
      ..sort((a, b) {
        final idxA = _preferredOrder.indexOf(a);
        final idxB = _preferredOrder.indexOf(b);
        if (idxA != -1 && idxB != -1) return idxA.compareTo(idxB);
        if (idxA != -1) return -1;
        if (idxB != -1) return 1;
        return a.compareTo(b);
      });

    return RefreshIndicator(
      onRefresh: () => ref.read(habitsProvider.notifier).refresh(),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xxl * 2,
        ),
        itemCount: sectionKeys.length,
        separatorBuilder: (_, _) => AppSpacing.md.vBox,
        itemBuilder: (context, index) {
          final section = sectionKeys[index];
          final items = grouped[section]!;
          return AxesCollapsibleSection(
            title: section,
            count: items.length,
            children: [
              for (final habit in items)
                Consumer(
                  builder: (context, habitRef, _) {
                    final habitKey =
                        CompletionKeys.habitForDate(habit.id, selectedDate);
                    final isLoading = habitRef.watch(
                      completionGuardProvider.select((g) => g.isBusy(habitKey)),
                    );
                    return HabitCard(
                      habit: habit,
                      isLoading: isLoading,
                      onCardTap: () => context.push('/habits/${habit.id}'),
                      onCheckTap: () => _handleQuickCheck(context, ref, habit),
                      onCheckLongPress: () =>
                          _openGoalDialog(context, ref, habit),
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _handleQuickCheck(
    BuildContext context,
    WidgetRef ref,
    HabitEntity habit,
  ) async {
    if (habit.autoPopupLog ||
        habit.goal.checkingMode == HabitCheckingMode.manual) {
      await _openGoalDialog(context, ref, habit);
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
      (failure) => AxesSnackBar.error(context, failure.message),
      (_) {},
    );
  }

  Future<void> _openGoalDialog(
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
      (failure) => AxesSnackBar.error(context, failure.message),
      (_) {},
    );
  }
}
