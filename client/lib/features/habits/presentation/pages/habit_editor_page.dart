import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_pickers.dart';
import 'package:axes_client/features/habits/domain/entities/habit_entity.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';
import 'package:axes_client/features/habits/presentation/providers/habits_provider.dart';

/// Create or edit a Habit including Frequency, Goal targets, Section, and Reminders.
class HabitEditorPage extends ConsumerStatefulWidget {
  const HabitEditorPage({super.key, this.existing});

  final HabitEntity? existing;

  @override
  ConsumerState<HabitEditorPage> createState() => _HabitEditorPageState();
}

class _HabitEditorPageState extends ConsumerState<HabitEditorPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late final TextEditingController _targetController;
  late final TextEditingController _stepController;
  late final TextEditingController _goalDaysController;

  late String _icon;
  late String _color;
  late String _section;
  late HabitFrequencyType _frequencyType;
  late List<int> _weekDays;
  late int _intervalDays;
  late int _weeklyTarget;
  late DateTime _startDate;
  late bool _forever;
  late HabitGoalType _goalType;
  late String _unit;
  late HabitCheckingMode _checkingMode;
  late List<String> _reminders;
  late bool _constantReminder;
  late bool _autoPopupLog;
  late bool _showInCalendar;
  bool _saving = false;

  static const _units = [
    'Count',
    'Cup',
    'Milliliter',
    'Minute',
    'Hour',
    'Kilometer',
    'Page',
  ];

  static const _sections = ['Morning', 'Afternoon', 'Night', 'Others'];

  @override
  void initState() {
    super.initState();
    final h = widget.existing;
    _nameController = TextEditingController(text: h?.name ?? '');
    _descController = TextEditingController(text: h?.description ?? '');
    _targetController = TextEditingController(
      text: _formatDouble(h?.goal.targetAmount ?? 1),
    );
    _stepController = TextEditingController(
      text: _formatDouble(h?.goal.recordStep ?? 1),
    );
    _goalDaysController = TextEditingController(
      text: (h?.goalDays ?? 21).toString(),
    );

    _icon = h?.icon ?? AppIconCatalog.habitIcons.first;
    _color = h?.color ?? AppPaletteSwatches.hexColors.first;
    _section = h?.section ?? 'Morning';
    _frequencyType = h?.frequencyType ?? HabitFrequencyType.daily;
    _weekDays = List<int>.from(h?.weekDays ?? const [1, 2, 3, 4, 5, 6, 7]);
    _intervalDays = h?.intervalDays ?? 2;
    _weeklyTarget = h?.weeklyTarget ?? 3;
    _startDate = h?.startDate ?? DateTime.now();
    _forever = h?.goalDays == null;
    _goalType = h?.goal.type ?? HabitGoalType.achieveAll;
    _unit = _units.contains(h?.goal.unit) ? h!.goal.unit : 'Count';
    _checkingMode = h?.goal.checkingMode ?? HabitCheckingMode.auto;
    _reminders = List<String>.from(h?.reminders ?? const []);
    _constantReminder = h?.constantReminder ?? false;
    _autoPopupLog = h?.autoPopupLog ?? false;
    _showInCalendar = h?.showInCalendar ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _targetController.dispose();
    _stepController.dispose();
    _goalDaysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Habit' : 'New Habit'),
        actions: [
          FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
          AppSpacing.md.hBox,
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              _IdentitySection(
                nameController: _nameController,
                descController: _descController,
                icon: _icon,
                color: _color,
                onIconChanged: (v) => setState(() => _icon = v),
                onColorChanged: (v) => setState(() => _color = v),
              ),
              AppSpacing.lg.vBox,
              _FrequencySection(
                frequencyType: _frequencyType,
                weekDays: _weekDays,
                intervalDays: _intervalDays,
                weeklyTarget: _weeklyTarget,
                onTypeChanged: (v) => setState(() => _frequencyType = v),
                onToggleWeekday: _toggleWeekday,
                onIntervalChanged: (v) => setState(() => _intervalDays = v),
                onWeeklyTargetChanged: (v) => setState(() => _weeklyTarget = v),
              ),
              AppSpacing.lg.vBox,
              _GoalSection(
                goalType: _goalType,
                unit: _unit,
                units: _units,
                checkingMode: _checkingMode,
                targetController: _targetController,
                stepController: _stepController,
                onGoalTypeChanged: (v) => setState(() => _goalType = v),
                onUnitChanged: (v) => setState(() => _unit = v),
                onCheckingChanged: (v) => setState(() => _checkingMode = v),
              ),
              AppSpacing.lg.vBox,
              _ScheduleAndSectionCard(
                startDate: _startDate,
                forever: _forever,
                goalDaysController: _goalDaysController,
                section: _section,
                sections: _sections,
                onPickStartDate: _pickStartDate,
                onToggleForever: (v) => setState(() => _forever = v),
                onSectionChanged: (s) => setState(() => _section = s),
                onAddCustomSection: _promptCustomSection,
              ),
              AppSpacing.lg.vBox,
              _RemindersAndBehaviorCard(
                reminders: _reminders,
                constantReminder: _constantReminder,
                autoPopupLog: _autoPopupLog,
                showInCalendar: _showInCalendar,
                onAddReminder: _addReminder,
                onRemoveReminder: (t) => setState(() => _reminders.remove(t)),
                onChangedConstant: (v) =>
                    setState(() => _constantReminder = v),
                onChangedAutoPopup: (v) => setState(() => _autoPopupLog = v),
                onChangedShowInCalendar: (v) =>
                    setState(() => _showInCalendar = v),
              ),
              AppSpacing.xxl.vBox,
            ],
          ),
        ),
      ),
    );
  }

  void _toggleWeekday(int weekday) {
    setState(() {
      if (_weekDays.contains(weekday)) {
        if (_weekDays.length > 1) _weekDays.remove(weekday);
      } else {
        _weekDays.add(weekday);
        _weekDays.sort();
      }
    });
  }

  Future<void> _pickStartDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null && mounted) {
      setState(() => _startDate = picked);
    }
  }

  Future<void> _promptCustomSection() async {
    final ctrl = TextEditingController();
    final custom = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Custom Section'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'e.g. Evening Walk'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
            child: const Text('Set'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (custom != null && custom.isNotEmpty && mounted) {
      setState(() => _section = custom);
    }
  }

  Future<void> _addReminder() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked == null || !mounted) return;
    final formatted =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    if (!_reminders.contains(formatted)) {
      setState(() {
        _reminders.add(formatted);
        _reminders.sort();
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _saving) return;
    setState(() => _saving = true);

    final targetAmount = _goalType == HabitGoalType.reachAmount
        ? (double.tryParse(_targetController.text.trim()) ?? 1)
        : 1.0;
    final recordStep = _goalType == HabitGoalType.reachAmount
        ? (double.tryParse(_stepController.text.trim()) ?? 1)
        : 1.0;
    final goalDays =
        _forever ? null : int.tryParse(_goalDaysController.text.trim());

    final goal = HabitGoalEntity(
      type: _goalType,
      targetAmount: targetAmount > 0 ? targetAmount : 1,
      unit: _unit,
      checkingMode: _checkingMode,
      recordStep: recordStep > 0 ? recordStep : 1,
    );

    final notifier = ref.read(habitsProvider.notifier);
    final editing = widget.existing;

    final result = editing == null
        ? await notifier.createHabit(
            CreateHabitParams(
              name: _nameController.text.trim(),
              startDate: _startDate,
              description: _descController.text.trim(),
              icon: _icon,
              color: _color,
              section: _section,
              frequencyType: _frequencyType,
              weekDays: _weekDays,
              intervalDays: _intervalDays,
              weeklyTarget: _weeklyTarget,
              goalDays: goalDays,
              goal: goal,
              reminders: _reminders,
              constantReminder: _constantReminder,
              autoPopupLog: _autoPopupLog,
              showInCalendar: _showInCalendar,
            ),
          )
        : await notifier.updateHabit(
            UpdateHabitParams(
              id: editing.id,
              name: _nameController.text.trim(),
              description: _descController.text.trim(),
              icon: _icon,
              color: _color,
              section: _section,
              frequencyType: _frequencyType,
              weekDays: _weekDays,
              intervalDays: _intervalDays,
              weeklyTarget: _weeklyTarget,
              goalDays: goalDays,
              clearGoalDays: _forever,
              startDate: _startDate,
              goal: goal,
              reminders: _reminders,
              constantReminder: _constantReminder,
              autoPopupLog: _autoPopupLog,
              showInCalendar: _showInCalendar,
            ),
          );

    if (!mounted) return;
    setState(() => _saving = false);

    result.fold(
      (failure) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message)),
      ),
      (_) => context.pop(),
    );
  }

  String _formatDouble(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString();
}

class _IdentitySection extends StatelessWidget {
  const _IdentitySection({
    required this.nameController,
    required this.descController,
    required this.icon,
    required this.color,
    required this.onIconChanged,
    required this.onColorChanged,
  });

  final TextEditingController nameController;
  final TextEditingController descController;
  final String icon;
  final String color;
  final ValueChanged<String> onIconChanged;
  final ValueChanged<String> onColorChanged;

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              EntityIconBadge(
                iconKey: icon,
                colorHex: color,
                size: AppSizes.iconBadgeMd,
              ),
              AppSpacing.md.hBox,
              Expanded(
                child: TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Habit Name',
                    hintText: 'e.g. Drink Water, Read 20 pages',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              ),
            ],
          ),
          AppSpacing.md.vBox,
          TextFormField(
            controller: descController,
            decoration: const InputDecoration(
              labelText: 'Quote or Motivation (optional)',
            ),
          ),
          AppSpacing.lg.vBox,
          Text('Icon', style: context.text.titleSmall),
          AppSpacing.sm.vBox,
          IconPickerGrid(
            iconKeys: AppIconCatalog.habitIcons,
            selectedKey: icon,
            accentHex: color,
            onSelected: onIconChanged,
          ),
          AppSpacing.md.vBox,
          Text('Color', style: context.text.titleSmall),
          AppSpacing.sm.vBox,
          ColorSwatchGrid(
            selectedHex: color,
            onSelected: onColorChanged,
          ),
        ],
      ),
    );
  }
}

class _FrequencySection extends StatelessWidget {
  const _FrequencySection({
    required this.frequencyType,
    required this.weekDays,
    required this.intervalDays,
    required this.weeklyTarget,
    required this.onTypeChanged,
    required this.onToggleWeekday,
    required this.onIntervalChanged,
    required this.onWeeklyTargetChanged,
  });

  final HabitFrequencyType frequencyType;
  final List<int> weekDays;
  final int intervalDays;
  final int weeklyTarget;
  final ValueChanged<HabitFrequencyType> onTypeChanged;
  final ValueChanged<int> onToggleWeekday;
  final ValueChanged<int> onIntervalChanged;
  final ValueChanged<int> onWeeklyTargetChanged;

  static const _dayLabels = [
    (1, 'M'),
    (2, 'T'),
    (3, 'W'),
    (4, 'T'),
    (5, 'F'),
    (6, 'S'),
    (7, 'S'),
  ];

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Frequency', style: context.text.titleMedium),
          AppSpacing.md.vBox,
          SegmentedButton<HabitFrequencyType>(
            segments: const [
              ButtonSegment(
                value: HabitFrequencyType.daily,
                label: Text('Daily'),
              ),
              ButtonSegment(
                value: HabitFrequencyType.weekly,
                label: Text('Weekly'),
              ),
              ButtonSegment(
                value: HabitFrequencyType.interval,
                label: Text('Interval'),
              ),
            ],
            selected: {frequencyType},
            onSelectionChanged: (sel) => onTypeChanged(sel.first),
          ),
          AppSpacing.md.vBox,
          if (frequencyType == HabitFrequencyType.daily)
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: _dayLabels.map((entry) {
                final selected = weekDays.contains(entry.$1);
                return FilterChip(
                  label: Text(entry.$2),
                  selected: selected,
                  onSelected: (_) => onToggleWeekday(entry.$1),
                );
              }).toList(),
            ),
          if (frequencyType == HabitFrequencyType.weekly)
            DropdownButtonFormField<int>(
              initialValue: weeklyTarget.clamp(1, 7),
              decoration: const InputDecoration(labelText: 'Days per week'),
              items: [
                for (var i = 1; i <= 7; i++)
                  DropdownMenuItem(value: i, child: Text('$i days / week')),
              ],
              onChanged: (v) {
                if (v != null) onWeeklyTargetChanged(v);
              },
            ),
          if (frequencyType == HabitFrequencyType.interval)
            DropdownButtonFormField<int>(
              initialValue: intervalDays.clamp(1, 30),
              decoration: const InputDecoration(labelText: 'Repeat every'),
              items: [
                for (var i = 1; i <= 30; i++)
                  DropdownMenuItem(value: i, child: Text('Every $i days')),
              ],
              onChanged: (v) {
                if (v != null) onIntervalChanged(v);
              },
            ),
        ],
      ),
    );
  }
}

class _GoalSection extends StatelessWidget {
  const _GoalSection({
    required this.goalType,
    required this.unit,
    required this.units,
    required this.checkingMode,
    required this.targetController,
    required this.stepController,
    required this.onGoalTypeChanged,
    required this.onUnitChanged,
    required this.onCheckingChanged,
  });

  final HabitGoalType goalType;
  final String unit;
  final List<String> units;
  final HabitCheckingMode checkingMode;
  final TextEditingController targetController;
  final TextEditingController stepController;
  final ValueChanged<HabitGoalType> onGoalTypeChanged;
  final ValueChanged<String> onUnitChanged;
  final ValueChanged<HabitCheckingMode> onCheckingChanged;

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Goal', style: context.text.titleMedium),
          AppSpacing.md.vBox,
          SegmentedButton<HabitGoalType>(
            segments: const [
              ButtonSegment(
                value: HabitGoalType.achieveAll,
                label: Text('Achieve it all'),
              ),
              ButtonSegment(
                value: HabitGoalType.reachAmount,
                label: Text('Reach an amount'),
              ),
            ],
            selected: {goalType},
            onSelectionChanged: (sel) => onGoalTypeChanged(sel.first),
          ),
          if (goalType == HabitGoalType.reachAmount) ...[
            AppSpacing.md.vBox,
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: targetController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Daily Target'),
                  ),
                ),
                AppSpacing.sm.hBox,
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: unit,
                    decoration: const InputDecoration(labelText: 'Unit'),
                    items: [
                      for (final u in units)
                        DropdownMenuItem(value: u, child: Text(u)),
                    ],
                    onChanged: (v) {
                      if (v != null) onUnitChanged(v);
                    },
                  ),
                ),
              ],
            ),
            AppSpacing.md.vBox,
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<HabitCheckingMode>(
                    initialValue: checkingMode,
                    decoration: const InputDecoration(labelText: 'When Checking'),
                    items: const [
                      DropdownMenuItem(
                        value: HabitCheckingMode.auto,
                        child: Text('Auto Step'),
                      ),
                      DropdownMenuItem(
                        value: HabitCheckingMode.manual,
                        child: Text('Manual Input'),
                      ),
                      DropdownMenuItem(
                        value: HabitCheckingMode.complete,
                        child: Text('Complete Goal'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) onCheckingChanged(v);
                    },
                  ),
                ),
                AppSpacing.sm.hBox,
                Expanded(
                  child: TextFormField(
                    controller: stepController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Record Step'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ScheduleAndSectionCard extends StatelessWidget {
  const _ScheduleAndSectionCard({
    required this.startDate,
    required this.forever,
    required this.goalDaysController,
    required this.section,
    required this.sections,
    required this.onPickStartDate,
    required this.onToggleForever,
    required this.onSectionChanged,
    required this.onAddCustomSection,
  });

  final DateTime startDate;
  final bool forever;
  final TextEditingController goalDaysController;
  final String section;
  final List<String> sections;
  final VoidCallback onPickStartDate;
  final ValueChanged<bool> onToggleForever;
  final ValueChanged<String> onSectionChanged;
  final VoidCallback onAddCustomSection;

  @override
  Widget build(BuildContext context) {
    final allSections =
        sections.contains(section) ? sections : [...sections, section];

    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Start Date'),
            trailing: Text(DateFormat('MMM d, yyyy').format(startDate)),
            onTap: onPickStartDate,
          ),
          const Divider(),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Goal Days: Forever'),
            value: forever,
            onChanged: onToggleForever,
          ),
          if (!forever) ...[
            AppSpacing.xs.vBox,
            TextFormField(
              controller: goalDaysController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Target Streak Days',
                hintText: 'e.g. 21, 66, 100',
              ),
            ),
          ],
          const Divider(),
          AppSpacing.sm.vBox,
          Text('Section', style: context.text.titleSmall),
          AppSpacing.sm.vBox,
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final s in allSections)
                ChoiceChip(
                  label: Text(s),
                  selected: section == s,
                  onSelected: (_) => onSectionChanged(s),
                ),
              ActionChip(
                avatar: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Custom'),
                onPressed: onAddCustomSection,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RemindersAndBehaviorCard extends StatelessWidget {
  const _RemindersAndBehaviorCard({
    required this.reminders,
    required this.constantReminder,
    required this.autoPopupLog,
    required this.showInCalendar,
    required this.onAddReminder,
    required this.onRemoveReminder,
    required this.onChangedConstant,
    required this.onChangedAutoPopup,
    required this.onChangedShowInCalendar,
  });

  final List<String> reminders;
  final bool constantReminder;
  final bool autoPopupLog;
  final bool showInCalendar;
  final VoidCallback onAddReminder;
  final ValueChanged<String> onRemoveReminder;
  final ValueChanged<bool> onChangedConstant;
  final ValueChanged<bool> onChangedAutoPopup;
  final ValueChanged<bool> onChangedShowInCalendar;

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Reminders', style: context.text.titleMedium),
              ),
              TextButton.icon(
                onPressed: onAddReminder,
                icon: const Icon(Icons.add_alarm_rounded),
                label: const Text('Add'),
              ),
            ],
          ),
          if (reminders.isNotEmpty) ...[
            AppSpacing.xs.vBox,
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: reminders
                  .map(
                    (time) => InputChip(
                      label: Text(time),
                      onDeleted: () => onRemoveReminder(time),
                    ),
                  )
                  .toList(),
            ),
          ],
          const Divider(),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Constant Reminder'),
            value: constantReminder,
            onChanged: onChangedConstant,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Auto Pop-up of Habit Log'),
            value: autoPopupLog,
            onChanged: onChangedAutoPopup,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Show on Calendar at Reminder Time'),
            value: showInCalendar,
            onChanged: onChangedShowInCalendar,
          ),
        ],
      ),
    );
  }
}
