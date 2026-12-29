import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';

class HabitLogDialogResult {
  const HabitLogDialogResult({
    this.value,
    this.completed,
    this.note,
  });

  final double? value;
  final bool? completed;
  final String? note;
}

/// Interactive goal logger dialog for amount-based or manual-check habits.
class HabitGoalDialog extends StatefulWidget {
  const HabitGoalDialog({super.key, required this.habit});

  final HabitEntity habit;

  static Future<HabitLogDialogResult?> show(
    BuildContext context, {
    required HabitEntity habit,
  }) {
    return showDialog<HabitLogDialogResult>(
      context: context,
      builder: (_) => HabitGoalDialog(habit: habit),
    );
  }

  @override
  State<HabitGoalDialog> createState() => _HabitGoalDialogState();
}

class _HabitGoalDialogState extends State<HabitGoalDialog> {
  late final TextEditingController _valueController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    final initialValue = widget.habit.dateLog?.value ?? widget.habit.goal.recordStep;
    _valueController = TextEditingController(
      text: _formatNumber(initialValue),
    );
    _noteController = TextEditingController(
      text: widget.habit.dateLog?.note ?? '',
    );
  }

  @override
  void dispose() {
    _valueController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final goal = widget.habit.goal;
    final targetStr = _formatNumber(goal.targetAmount);

    return AlertDialog(
      title: Text(widget.habit.name),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (goal.type == HabitGoalType.reachAmount) ...[
              Text(
                'Goal: $targetStr ${goal.unit}',
                style: context.text.bodyMedium?.copyWith(
                  color: context.color.onSurfaceVariant,
                ),
              ),
              AppSpacing.md.vBox,
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _valueController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Amount (${goal.unit})',
                      ),
                    ),
                  ),
                  AppSpacing.sm.hBox,
                  FilledButton.tonal(
                    onPressed: _stepUp,
                    child: Text('+${_formatNumber(goal.recordStep)}'),
                  ),
                ],
              ),
              AppSpacing.md.vBox,
            ],
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Check-in Note (optional)',
              ),
            ),
          ],
        ),
      ),
      actions: [
        if (widget.habit.dateLog?.completed == true ||
            (widget.habit.dateLog?.value ?? 0) > 0)
          TextButton(
            onPressed: () => Navigator.of(context).pop(
              HabitLogDialogResult(
                value: 0,
                completed: false,
                note: _noteController.text.trim(),
              ),
            ),
            child: const Text('Clear'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.tonal(
          onPressed: () => Navigator.of(context).pop(
            HabitLogDialogResult(
              value: goal.type == HabitGoalType.reachAmount
                  ? goal.targetAmount
                  : 1,
              completed: true,
              note: _noteController.text.trim(),
            ),
          ),
          child: const Text('Complete'),
        ),
        if (goal.type == HabitGoalType.reachAmount)
          FilledButton(
            onPressed: () {
              final parsed = double.tryParse(_valueController.text.trim()) ?? 0;
              Navigator.of(context).pop(
                HabitLogDialogResult(
                  value: parsed,
                  completed: parsed >= goal.targetAmount,
                  note: _noteController.text.trim(),
                ),
              );
            },
            child: const Text('Save'),
          ),
      ],
    );
  }

  void _stepUp() {
    final current = double.tryParse(_valueController.text.trim()) ?? 0;
    final next = current + widget.habit.goal.recordStep;
    _valueController.text = _formatNumber(next);
  }

  String _formatNumber(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toStringAsFixed(1);
  }
}
