import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/state/completion_guard_provider.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_completion_spinner.dart';
import 'package:axes_client/core/widgets/axes_snackbar.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/core/widgets/cosmic_scaffold.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';
import 'package:axes_client/features/habits/presentation/widgets/habit_goal_dialog.dart';

/// Displays detailed streak statistics, check-in log history, and actions
/// (Edit, Archive, Delete) for a single Habit.
class HabitDetailPage extends ConsumerWidget {
  const HabitDetailPage({super.key, required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitAsync = ref.watch(habitDetailProvider(habitId));

    return habitAsync.when(
      skipLoadingOnReload: true,
      skipLoadingOnRefresh: true,
      loading: () => const CosmicScaffold(body: AxesLoadingView()),
      error: (error, _) => CosmicScaffold(
        appBar: AppBar(title: const Text('Habit')),
        body: AxesErrorView(
          message: error.toString(),
          onRetry: () => ref.invalidate(habitDetailProvider(habitId)),
        ),
      ),
      data: (habit) => CosmicScaffold(
        pageProgress: 1.2,
        appBar: AppBar(
          title: Text(habit.name),
          actions: [
            IconButton(
              tooltip: 'Edit Habit',
              onPressed: () => context.push('/habits/new', extra: habit),
              icon: const Icon(Icons.edit_outlined),
            ),
            PopupMenuButton<String>(
              onSelected: (choice) {
                if (choice == 'archive') _toggleArchive(context, ref, habit);
                if (choice == 'delete') _confirmDelete(context, ref, habit);
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'archive',
                  child: Text(habit.archived ? 'Unarchive' : 'Archive'),
                ),
                const PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ],
        ),
        floatingActionButton: Consumer(
          builder: (context, fabRef, _) {
            final lockKey =
                CompletionKeys.habitForDate(habit.id, DateTime.now());
            final isBusy = fabRef.watch(
              completionGuardProvider.select((g) => g.isBusy(lockKey)),
            );
            return FloatingActionButton.extended(
              shape: const StadiumBorder(),
              onPressed: isBusy ? () {} : () => _logToday(context, ref, habit),
              icon: isBusy
                  ? AxesCompletionSpinner(
                      size: AppSizes.spinnerSm,
                      color: context.color.onPrimary,
                    )
                  : const Icon(Icons.check_rounded),
              label: Text(isBusy ? 'Saving...' : 'Log Today'),
            );
          },
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xxl * 2,
            ),
            children: [
              _HabitHeroCard(habit: habit),
              AppSpacing.lg.vBox,
              _HabitHistoryCard(logs: habit.logs, accentHex: habit.color),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _logToday(
    BuildContext context,
    WidgetRef ref,
    HabitEntity habit,
  ) async {
    final result = await HabitGoalDialog.show(context, habit: habit);
    if (result == null || !context.mounted) return;

    final res = await ref.read(habitsProvider.notifier).logHabit(
          LogHabitParams(
            habitId: habit.id,
            dateKey: DateTime.now().dateKey,
            value: result.value,
            completed: result.completed,
            note: result.note,
          ),
        );
    if (!context.mounted) return;
    res?.fold(
      (f) => AxesSnackBar.error(context, f.message),
      (_) {},
    );
  }

  Future<void> _toggleArchive(
    BuildContext context,
    WidgetRef ref,
    HabitEntity habit,
  ) async {
    final res = await ref.read(habitsProvider.notifier).updateHabit(
          UpdateHabitParams(id: habit.id, archived: !habit.archived),
        );
    if (!context.mounted) return;
    res.fold(
      (f) => AxesSnackBar.error(context, f.message),
      (_) => AxesSnackBar.success(
        context,
        habit.archived ? 'Habit restored' : 'Habit archived',
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    HabitEntity habit,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Habit'),
        content: Text('Delete "${habit.name}" and its check-in history?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final failure =
        await ref.read(habitsProvider.notifier).deleteHabit(habit.id);
    if (!context.mounted) return;
    if (failure != null) {
      AxesSnackBar.error(context, failure.message);
      return;
    }
    context.pop();
  }
}

class _HabitHeroCard extends StatelessWidget {
  const _HabitHeroCard({required this.habit});

  final HabitEntity habit;

  @override
  Widget build(BuildContext context) {
    final completedCount = habit.logs.where((l) => l.completed).length;

    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              EntityIconBadge(
                iconKey: habit.icon,
                colorHex: habit.color,
                size: 52,
              ),
              AppSpacing.md.hBox,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      habit.name,
                      style: context.text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${habit.section} • ${habit.frequencyType.name.toUpperCase()}',
                      style: context.text.bodySmall?.copyWith(
                        color: context.color.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (habit.description.isNotEmpty) ...[
            AppSpacing.md.vBox,
            Text(habit.description, style: context.text.bodyMedium),
          ],
          AppSpacing.lg.vBox,
          Row(
            children: [
              Expanded(
                child: _StatBox(
                  label: 'Current Streak',
                  value: '${habit.currentStreak}d',
                  icon: Icons.local_fire_department_rounded,
                  tint: context.appColors.streakAccent,
                ),
              ),
              AppSpacing.md.hBox,
              Expanded(
                child: _StatBox(
                  label: 'Completed Logs',
                  value: '$completedCount',
                  icon: Icons.check_circle_outline_rounded,
                  tint: context.appColors.success,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.label,
    required this.value,
    required this.icon,
    required this.tint,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: tint, size: 20),
          AppSpacing.xs.vBox,
          Text(
            value,
            style: context.text.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            style: context.text.bodySmall?.copyWith(
              color: context.color.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _HabitHistoryCard extends StatelessWidget {
  const _HabitHistoryCard({required this.logs, required this.accentHex});

  final List<HabitLogEntity> logs;
  final String accentHex;

  @override
  Widget build(BuildContext context) {
    final sorted = List<HabitLogEntity>.from(logs)
      ..sort((a, b) => b.dateKey.compareTo(a.dateKey));
    final accent = AppPaletteSwatches.parseHex(
      accentHex,
      fallback: context.color.primary,
    );

    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Check-in History', style: context.text.titleMedium),
          AppSpacing.md.vBox,
          if (sorted.isEmpty)
            Text(
              'No check-ins recorded yet.',
              style: context.text.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
              ),
            )
          else
            for (final log in sorted.take(30))
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  log.completed
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: log.completed ? accent : context.color.outline,
                ),
                title: Text(_formatKey(log.dateKey)),
                subtitle: log.note.isNotEmpty ? Text(log.note) : null,
                trailing: Text(
                  log.value == log.value.roundToDouble()
                      ? '${log.value.toInt()}'
                      : log.value.toStringAsFixed(1),
                  style: context.text.labelLarge,
                ),
              ),
        ],
      ),
    );
  }

  String _formatKey(String key) {
    final dt = DateTime.tryParse(key);
    return dt == null ? key : DateFormat('EEE, MMM d, yyyy').format(dt);
  }
}
