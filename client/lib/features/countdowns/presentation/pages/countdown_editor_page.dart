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
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/domain/repositories/countdown_repository.dart';
import 'package:axes_client/features/countdowns/presentation/providers/countdowns_provider.dart';

/// Create or edit a Countdown / Birthday / Anniversary / Holiday record.
class CountdownEditorPage extends ConsumerWidget {
  const CountdownEditorPage({
    super.key,
    this.countdownId,
    this.initialType = CountdownType.countdown,
    this.prefetched,
  });

  final String? countdownId;
  final CountdownType initialType;
  final CountdownEntity? prefetched;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (countdownId == null || prefetched != null) {
      return _CountdownEditorForm(
        existing: prefetched,
        initialType: prefetched?.type ?? initialType,
      );
    }

    final detailAsync = ref.watch(countdownDetailProvider(countdownId!));
    return detailAsync.when(
      loading: () => const Scaffold(body: AxesLoadingView()),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: const Text('Countdown')),
        body: AxesErrorView(
          message: error.toString(),
          onRetry: () => ref.invalidate(countdownDetailProvider(countdownId!)),
        ),
      ),
      data: (item) => _CountdownEditorForm(
        existing: item,
        initialType: item.type,
      ),
    );
  }
}

class _CountdownEditorForm extends ConsumerStatefulWidget {
  const _CountdownEditorForm({
    this.existing,
    required this.initialType,
  });

  final CountdownEntity? existing;
  final CountdownType initialType;

  @override
  ConsumerState<_CountdownEditorForm> createState() =>
      _CountdownEditorFormState();
}

class _CountdownEditorFormState extends ConsumerState<_CountdownEditorForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late DateTime _targetDate;
  late String _icon;
  late String _color;
  late CountdownType _type;
  late TimerMode _timerMode;
  String? _repeatRule;
  int? _reminderDaysBefore;
  late bool _constantReminder;
  late bool _showAge;
  late CountdownSmartListMode _smartListMode;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final c = widget.existing;
    _type = c?.type ?? widget.initialType;
    _nameController = TextEditingController(text: c?.name ?? '');
    _targetDate = c?.targetDate ?? DateTime.now();
    _icon = c?.icon ?? _defaultIconFor(_type);
    _color = c?.color ?? AppPaletteSwatches.hexColors.first;
    _timerMode = c?.timerMode ?? TimerMode.countdown;
    _repeatRule = c?.repeatRule ??
        ((c == null &&
                (_type == CountdownType.birthday ||
                    _type == CountdownType.anniversary))
            ? 'FREQ=YEARLY'
            : null);
    _constantReminder = c?.constantReminder ?? false;
    _showAge = c?.showAge ?? (c == null && _type == CountdownType.birthday);
    _smartListMode = c?.showInSmartList ?? CountdownSmartListMode.onTheDay;

    if (c != null && c.reminders.isNotEmpty) {
      final days = c.reminders.first['daysBefore'];
      if (days is num) {
        _reminderDaysBefore = days.toInt();
      } else {
        _reminderDaysBefore = 0;
      }
    }
  }

  String _defaultIconFor(CountdownType type) {
    return switch (type) {
      CountdownType.birthday => 'birthday',
      CountdownType.anniversary => 'anniversary',
      CountdownType.holiday => 'holiday',
      CountdownType.countdown => 'hourglass',
    };
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Countdown' : 'Add Countdown'),
        actions: [
          if (isEditing)
            IconButton(
              tooltip: 'Delete',
              onPressed: _saving ? null : _confirmDelete,
              icon: Icon(
                Icons.delete_outline_rounded,
                color: context.color.error,
              ),
            ),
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
              _IdentityCard(
                nameController: _nameController,
                icon: _icon,
                color: _color,
                onIconChanged: (v) => setState(() => _icon = v),
                onColorChanged: (v) => setState(() => _color = v),
              ),
              AppSpacing.lg.vBox,
              _TimingCard(
                targetDate: _targetDate,
                type: _type,
                timerMode: _timerMode,
                repeatRule: _repeatRule,
                onPickDate: _pickDate,
                onTypeChanged: (t) => setState(() {
                  _type = t;
                  if (widget.existing == null) {
                    _icon = _defaultIconFor(t);
                    _showAge = t == CountdownType.birthday;
                  }
                }),
                onTimerModeChanged: (m) => setState(() => _timerMode = m),
                onRepeatChanged: (r) => setState(() => _repeatRule = r),
              ),
              AppSpacing.lg.vBox,
              _OptionsCard(
                reminderDaysBefore: _reminderDaysBefore,
                constantReminder: _constantReminder,
                showAge: _showAge,
                smartListMode: _smartListMode,
                onReminderChanged: (v) =>
                    setState(() => _reminderDaysBefore = v),
                onConstantChanged: (v) => setState(() => _constantReminder = v),
                onShowAgeChanged: (v) => setState(() => _showAge = v),
                onSmartListChanged: (v) => setState(() => _smartListMode = v),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _targetDate,
      firstDate: DateTime(now.year - 120),
      lastDate: DateTime(now.year + 50),
    );
    if (picked != null && mounted) {
      setState(() => _targetDate = picked);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _saving) return;
    setState(() => _saving = true);

    final reminders = _reminderDaysBefore == null
        ? const <Map<String, dynamic>>[]
        : [
            {'daysBefore': _reminderDaysBefore!, 'time': '09:00'},
          ];

    final notifier = ref.read(countdownsProvider.notifier);
    final editing = widget.existing;
    final res = editing == null
        ? await notifier.createCountdown(
            CreateCountdownParams(
              name: _nameController.text.trim(),
              targetDate: _targetDate,
              icon: _icon,
              color: _color,
              type: _type,
              timerMode: _timerMode,
              repeatRule: _repeatRule,
              reminders: reminders,
              constantReminder: _constantReminder,
              showAge: _showAge,
              showInSmartList: _smartListMode,
            ),
          )
        : await notifier.updateCountdown(
            UpdateCountdownParams(
              id: editing.id,
              name: _nameController.text.trim(),
              targetDate: _targetDate,
              icon: _icon,
              color: _color,
              type: _type,
              timerMode: _timerMode,
              repeatRule: _repeatRule,
              clearRepeatRule: _repeatRule == null,
              reminders: reminders,
              constantReminder: _constantReminder,
              showAge: _showAge,
              showInSmartList: _smartListMode,
            ),
          );

    if (!mounted) return;
    setState(() => _saving = false);

    res.fold(
      (f) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(f.message)),
      ),
      (_) => context.pop(),
    );
  }

  Future<void> _confirmDelete() async {
    final editing = widget.existing;
    if (editing == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Countdown'),
        content: Text('Delete "${editing.name}"?'),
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
    if (confirmed != true || !mounted) return;

    final failure =
        await ref.read(countdownsProvider.notifier).deleteCountdown(editing.id);
    if (!mounted) return;
    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message)),
      );
      return;
    }
    context.pop();
  }
}

class _IdentityCard extends StatelessWidget {
  const _IdentityCard({
    required this.nameController,
    required this.icon,
    required this.color,
    required this.onIconChanged,
    required this.onColorChanged,
  });

  final TextEditingController nameController;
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
                    labelText: 'Name',
                    hintText: 'e.g. Mom Birthday, Vacation',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              ),
            ],
          ),
          AppSpacing.lg.vBox,
          Text('Icon', style: context.text.titleSmall),
          AppSpacing.sm.vBox,
          IconPickerGrid(
            iconKeys: AppIconCatalog.countdownIcons,
            selectedKey: icon,
            accentHex: color,
            onSelected: onIconChanged,
          ),
          AppSpacing.md.vBox,
          Text('Color', style: context.text.titleSmall),
          AppSpacing.sm.vBox,
          ColorSwatchGrid(selectedHex: color, onSelected: onColorChanged),
        ],
      ),
    );
  }
}

class _TimingCard extends StatelessWidget {
  const _TimingCard({
    required this.targetDate,
    required this.type,
    required this.timerMode,
    required this.repeatRule,
    required this.onPickDate,
    required this.onTypeChanged,
    required this.onTimerModeChanged,
    required this.onRepeatChanged,
  });

  final DateTime targetDate;
  final CountdownType type;
  final TimerMode timerMode;
  final String? repeatRule;
  final VoidCallback onPickDate;
  final ValueChanged<CountdownType> onTypeChanged;
  final ValueChanged<TimerMode> onTimerModeChanged;
  final ValueChanged<String?> onRepeatChanged;

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Date'),
            trailing: Text(DateFormat('MMM d, yyyy').format(targetDate)),
            onTap: onPickDate,
          ),
          const Divider(),
          DropdownButtonFormField<CountdownType>(
            initialValue: type,
            decoration: const InputDecoration(labelText: 'Type'),
            items: const [
              DropdownMenuItem(
                value: CountdownType.countdown,
                child: Text('Countdown'),
              ),
              DropdownMenuItem(
                value: CountdownType.birthday,
                child: Text('Birthday'),
              ),
              DropdownMenuItem(
                value: CountdownType.anniversary,
                child: Text('Anniversary'),
              ),
              DropdownMenuItem(
                value: CountdownType.holiday,
                child: Text('Holiday'),
              ),
            ],
            onChanged: (v) {
              if (v != null) onTypeChanged(v);
            },
          ),
          AppSpacing.md.vBox,
          SegmentedButton<TimerMode>(
            segments: const [
              ButtonSegment(
                value: TimerMode.countdown,
                label: Text('Countdown'),
              ),
              ButtonSegment(
                value: TimerMode.countUp,
                label: Text('Count Up'),
              ),
            ],
            selected: {timerMode},
            onSelectionChanged: (sel) => onTimerModeChanged(sel.first),
          ),
          AppSpacing.md.vBox,
          DropdownButtonFormField<String?>(
            initialValue: _normalizeRepeat(repeatRule),
            decoration: const InputDecoration(labelText: 'Repeat'),
            items: const [
              DropdownMenuItem(value: null, child: Text('None')),
              DropdownMenuItem(value: 'FREQ=DAILY', child: Text('Daily')),
              DropdownMenuItem(value: 'FREQ=WEEKLY', child: Text('Weekly')),
              DropdownMenuItem(value: 'FREQ=MONTHLY', child: Text('Monthly')),
              DropdownMenuItem(value: 'FREQ=YEARLY', child: Text('Yearly')),
            ],
            onChanged: onRepeatChanged,
          ),
        ],
      ),
    );
  }

  String? _normalizeRepeat(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    const allowed = {
      'FREQ=DAILY',
      'FREQ=WEEKLY',
      'FREQ=MONTHLY',
      'FREQ=YEARLY',
    };
    return allowed.contains(raw) ? raw : null;
  }
}

class _OptionsCard extends StatelessWidget {
  const _OptionsCard({
    required this.reminderDaysBefore,
    required this.constantReminder,
    required this.showAge,
    required this.smartListMode,
    required this.onReminderChanged,
    required this.onConstantChanged,
    required this.onShowAgeChanged,
    required this.onSmartListChanged,
  });

  final int? reminderDaysBefore;
  final bool constantReminder;
  final bool showAge;
  final CountdownSmartListMode smartListMode;
  final ValueChanged<int?> onReminderChanged;
  final ValueChanged<bool> onConstantChanged;
  final ValueChanged<bool> onShowAgeChanged;
  final ValueChanged<CountdownSmartListMode> onSmartListChanged;

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<int?>(
            initialValue: reminderDaysBefore,
            decoration: const InputDecoration(labelText: 'Reminder (09:00)'),
            items: const [
              DropdownMenuItem(value: null, child: Text('None')),
              DropdownMenuItem(value: 0, child: Text('On the day')),
              DropdownMenuItem(value: 1, child: Text('1 day early')),
              DropdownMenuItem(value: 2, child: Text('2 days early')),
              DropdownMenuItem(value: 3, child: Text('3 days early')),
              DropdownMenuItem(value: 7, child: Text('1 week early')),
            ],
            onChanged: onReminderChanged,
          ),
          AppSpacing.sm.vBox,
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Constant Reminder'),
            value: constantReminder,
            onChanged: onConstantChanged,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Show Age'),
            value: showAge,
            onChanged: onShowAgeChanged,
          ),
          const Divider(),
          AppSpacing.xs.vBox,
          DropdownButtonFormField<CountdownSmartListMode>(
            initialValue: smartListMode,
            decoration: const InputDecoration(labelText: 'Show in Smart List'),
            items: const [
              DropdownMenuItem(
                value: CountdownSmartListMode.never,
                child: Text('Never'),
              ),
              DropdownMenuItem(
                value: CountdownSmartListMode.onTheDay,
                child: Text('On the day'),
              ),
              DropdownMenuItem(
                value: CountdownSmartListMode.always,
                child: Text('Always'),
              ),
            ],
            onChanged: (v) {
              if (v != null) onSmartListChanged(v);
            },
          ),
        ],
      ),
    );
  }
}
