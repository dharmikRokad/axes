import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_bottom_sheet.dart';
import 'package:axes_client/core/widgets/axes_pickers.dart';
import 'package:axes_client/core/widgets/axes_snackbar.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';

/// Quick composer and editor for Events (time-blocked) and Tasks (errands/reminders).
class QuickCreateEventSheet extends ConsumerStatefulWidget {
  const QuickCreateEventSheet({
    super.key,
    this.initialType = EventType.task,
    this.initialDate,
    this.initialListId,
    this.editing,
  });

  final EventType initialType;
  final DateTime? initialDate;
  final String? initialListId;
  final EventEntity? editing;

  static Future<void> show(
    BuildContext context, {
    EventType initialType = EventType.task,
    DateTime? initialDate,
    String? initialListId,
    EventEntity? editing,
  }) {
    return showAxesBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => QuickCreateEventSheet(
        initialType: initialType,
        initialDate: initialDate,
        initialListId: initialListId,
        editing: editing,
      ),
    );
  }

  @override
  ConsumerState<QuickCreateEventSheet> createState() =>
      _QuickCreateEventSheetState();
}

class _QuickCreateEventSheetState extends ConsumerState<QuickCreateEventSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _locationController;

  late EventType _type;
  late EventPriority _priority;
  String? _listId;
  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  late bool _allDay;
  late bool _isNote;
  String? _repeatRule;
  int? _reminderOffsetMinutes;
  late List<String> _tags;
  bool _showSchedulePanel = false;
  bool _showLocationField = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.editing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _descController = TextEditingController(text: e?.description ?? '');
    _locationController = TextEditingController(text: e?.location ?? '');

    _type = e?.type ?? widget.initialType;
    _priority = e?.priority ?? EventPriority.none;
    _listId = e?.listId ?? widget.initialListId;
    _allDay = e?.allDay ?? false;
    _isNote = e?.isNote ?? false;
    _repeatRule = e?.recurrenceRule;
    _tags = List<String>.from(e?.tags ?? const []);
    _showLocationField = e != null && e.location.isNotEmpty;

    final baseStart = e?.startDateTime ?? widget.initialDate;
    if (baseStart != null) {
      _selectedDate = baseStart.startOfDay;
      _showSchedulePanel = true;
      if (e != null && e.hasTime && !e.allDay) {
        _startTime = TimeOfDay.fromDateTime(baseStart);
        if (e.endDateTime != null) {
          _endTime = TimeOfDay.fromDateTime(e.endDateTime!);
        }
      } else if (_type == EventType.event && e == null) {
        _startTime = const TimeOfDay(hour: 9, minute: 0);
        _endTime = const TimeOfDay(hour: 10, minute: 0);
      }
    }

    if (e != null && e.reminders.isNotEmpty) {
      final offset = e.reminders.first['offsetMinutes'];
      if (offset is num) {
        _reminderOffsetMinutes = offset.toInt();
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lists = ref.watch(listsProvider).value ?? const [];
    final effectiveListId = _resolveListId(lists);
    final bottomInset = context.viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SheetHeader(
                isEditing: widget.editing != null,
                type: _type,
                onTypeChanged: _onTypeChanged,
              ),
              AppSpacing.md.vBox,
              TextFormField(
                controller: _titleController,
                autofocus: widget.editing == null,
                decoration: InputDecoration(
                  hintText: _type == EventType.event
                      ? 'Event title (e.g., Design Review)'
                      : 'What would you like to get done?',
                ),
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Title is required' : null,
              ),
              AppSpacing.sm.vBox,
              TextFormField(
                controller: _descController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'Description or notes',
                ),
              ),
              if (_showLocationField) ...[
                AppSpacing.sm.vBox,
                TextFormField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    hintText: 'Location',
                    prefixIcon: Icon(Icons.place_outlined),
                  ),
                ),
              ],
              if (_tags.isNotEmpty) ...[
                AppSpacing.sm.vBox,
                Wrap(
                  spacing: AppSpacing.xs,
                  children: _tags
                      .map(
                        (tag) => InputChip(
                          label: Text('#$tag'),
                          onDeleted: () => setState(() => _tags.remove(tag)),
                        ),
                      )
                      .toList(),
                ),
              ],
              if (_showSchedulePanel) ...[
                AppSpacing.md.vBox,
                _SchedulePanel(
                  type: _type,
                  selectedDate: _selectedDate,
                  startTime: _startTime,
                  endTime: _endTime,
                  allDay: _allDay,
                  reminderOffsetMinutes: _reminderOffsetMinutes,
                  repeatRule: _repeatRule,
                  onPickDate: _pickDate,
                  onPickStartTime: _pickStartTime,
                  onPickEndTime: _pickEndTime,
                  onToggleAllDay: (v) => setState(() => _allDay = v),
                  onChangedReminder: (v) =>
                      setState(() => _reminderOffsetMinutes = v),
                  onChangedRepeat: (v) => setState(() => _repeatRule = v),
                  onClearDate: () => setState(() {
                    _selectedDate = null;
                    _startTime = null;
                    _endTime = null;
                    _showSchedulePanel = false;
                  }),
                ),
              ],
              AppSpacing.md.vBox,
              _ActionToolbar(
                lists: lists,
                selectedListId: effectiveListId,
                priority: _priority,
                isNote: _isNote,
                scheduleOpen: _showSchedulePanel,
                onToggleSchedule: () {
                  setState(() {
                    _showSchedulePanel = !_showSchedulePanel;
                    _selectedDate ??= DateTime.now().startOfDay;
                  });
                },
                onSelectList: (id) => setState(() => _listId = id),
                onSelectPriority: (p) => setState(() => _priority = p),
                onAddTag: _promptAddTag,
                onToggleLocation: () =>
                    setState(() => _showLocationField = !_showLocationField),
                onToggleNote: () => setState(() => _isNote = !_isNote),
                saving: _saving,
                onSubmit: () => _submit(effectiveListId),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _resolveListId(List<CalendarListEntity> lists) {
    if (_listId != null && lists.any((l) => l.id == _listId)) {
      return _listId;
    }
    final inbox = lists.where((l) => l.isInbox).firstOrNull;
    return inbox?.id ?? lists.firstOrNull?.id;
  }

  void _onTypeChanged(EventType next) {
    setState(() {
      _type = next;
      if (next == EventType.event) {
        _showSchedulePanel = true;
        _selectedDate ??= DateTime.now().startOfDay;
        _startTime ??= const TimeOfDay(hour: 9, minute: 0);
        _endTime ??= const TimeOfDay(hour: 10, minute: 0);
      }
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedDate = picked.startOfDay;
        _showSchedulePanel = true;
      });
    }
  }

  Future<void> _pickStartTime() async {
    final picked = await showAxesTimePicker(
      context,
      initialTime: _startTime ?? const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null && mounted) {
      setState(() {
        _startTime = picked;
        _allDay = false;
        if (_type == EventType.event && _endTime == null) {
          final endHour = (picked.hour + 1) % 24;
          _endTime = TimeOfDay(hour: endHour, minute: picked.minute);
        }
      });
    }
  }

  Future<void> _pickEndTime() async {
    final picked = await showAxesTimePicker(
      context,
      initialTime: _endTime ??
          TimeOfDay(
            hour: ((_startTime?.hour ?? 9) + 1) % 24,
            minute: _startTime?.minute ?? 0,
          ),
    );
    if (picked != null && mounted) {
      setState(() {
        _endTime = picked;
        _allDay = false;
      });
    }
  }

  Future<void> _promptAddTag() async {
    final ctrl = TextEditingController();
    final tag = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Tag'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'e.g. errand, focus'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (tag != null && tag.isNotEmpty && !_tags.contains(tag) && mounted) {
      setState(() => _tags.add(tag));
    }
  }

  Future<void> _submit(String? listId) async {
    if (!_formKey.currentState!.validate() || _saving) return;
    setState(() => _saving = true);

    DateTime? startDt;
    DateTime? endDt;
    var hasTime = false;

    if (_selectedDate != null) {
      if (_allDay || _startTime == null) {
        startDt = _selectedDate!.startOfDay;
        if (_type == EventType.event && _allDay) {
          endDt = _selectedDate!.endOfDay;
        }
      } else {
        hasTime = true;
        startDt = DateTime(
          _selectedDate!.year,
          _selectedDate!.month,
          _selectedDate!.day,
          _startTime!.hour,
          _startTime!.minute,
        );
        if (_type == EventType.event && _endTime != null) {
          final candidate = DateTime(
            _selectedDate!.year,
            _selectedDate!.month,
            _selectedDate!.day,
            _endTime!.hour,
            _endTime!.minute,
          );
          endDt = candidate.isAfter(startDt)
              ? candidate
              : startDt.add(const Duration(hours: 1));
        }
      }
    }

    final reminders = _reminderOffsetMinutes == null
        ? const <Map<String, dynamic>>[]
        : [
            {'offsetMinutes': _reminderOffsetMinutes!},
          ];

    final timezone = ref.read(authProvider).value?.timezone ?? 'UTC';
    final actions = ref.read(eventActionsProvider.notifier);

    final editing = widget.editing;
    final failure = editing == null
        ? (await actions.createEvent(
            CreateEventParams(
              title: _titleController.text.trim(),
              listId: listId,
              type: _type,
              priority: _priority,
              description: _descController.text.trim(),
              location: _locationController.text.trim(),
              startDateTime: startDt,
              endDateTime: endDt,
              hasTime: hasTime,
              allDay: _allDay,
              timezone: timezone,
              tags: _tags,
              isNote: _isNote,
              recurrenceRule: _repeatRule,
              reminders: reminders,
            ),
          ))
            .fold((f) => f, (_) => null)
        : (await actions.updateEvent(
            UpdateEventParams(
              id: editing.id,
              listId: listId,
              type: _type,
              priority: _priority,
              title: _titleController.text.trim(),
              description: _descController.text.trim(),
              location: _locationController.text.trim(),
              startDateTime: startDt,
              clearStartDateTime: startDt == null,
              endDateTime: endDt,
              clearEndDateTime: endDt == null,
              hasTime: hasTime,
              allDay: _allDay,
              tags: _tags,
              isNote: _isNote,
              recurrenceRule: _repeatRule ?? '',
              reminders: reminders,
            ),
            previousListId: editing.listId,
          ))
            .fold((f) => f, (_) => null);

    if (!mounted) return;
    setState(() => _saving = false);

    if (failure != null) {
      AxesSnackBar.error(context, failure.message);
      return;
    }
    Navigator.of(context).pop();
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({
    required this.isEditing,
    required this.type,
    required this.onTypeChanged,
  });

  final bool isEditing;
  final EventType type;
  final ValueChanged<EventType> onTypeChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            isEditing ? 'Edit Item' : 'New Item',
            style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        SegmentedButton<EventType>(
          segments: const [
            ButtonSegment(
              value: EventType.task,
              label: Text('Task'),
              icon: Icon(Icons.task_alt_rounded),
            ),
            ButtonSegment(
              value: EventType.event,
              label: Text('Event'),
              icon: Icon(Icons.event_rounded),
            ),
          ],
          selected: {type},
          onSelectionChanged: (sel) => onTypeChanged(sel.first),
        ),
      ],
    );
  }
}

class _SchedulePanel extends StatelessWidget {
  const _SchedulePanel({
    required this.type,
    required this.selectedDate,
    required this.startTime,
    required this.endTime,
    required this.allDay,
    required this.reminderOffsetMinutes,
    required this.repeatRule,
    required this.onPickDate,
    required this.onPickStartTime,
    required this.onPickEndTime,
    required this.onToggleAllDay,
    required this.onChangedReminder,
    required this.onChangedRepeat,
    required this.onClearDate,
  });

  final EventType type;
  final DateTime? selectedDate;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final bool allDay;
  final int? reminderOffsetMinutes;
  final String? repeatRule;
  final VoidCallback onPickDate;
  final VoidCallback onPickStartTime;
  final VoidCallback onPickEndTime;
  final ValueChanged<bool> onToggleAllDay;
  final ValueChanged<int?> onChangedReminder;
  final ValueChanged<String?> onChangedRepeat;
  final VoidCallback onClearDate;

  @override
  Widget build(BuildContext context) {
    final dateText = selectedDate == null
        ? 'No Date'
        : DateFormat('EEE, MMM d').format(selectedDate!);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.appColors.subtleSurface,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ActionChip(
                avatar: const Icon(Icons.calendar_today_rounded, size: 16),
                label: Text(dateText),
                onPressed: onPickDate,
              ),
              if (selectedDate != null)
                ActionChip(
                  avatar: const Icon(Icons.schedule_rounded, size: 16),
                  label: Text(
                    allDay || startTime == null
                        ? 'Add Time'
                        : formatTime24Hour(startTime!),
                  ),
                  onPressed: onPickStartTime,
                ),
              if (type == EventType.event &&
                  selectedDate != null &&
                  !allDay &&
                  startTime != null)
                ActionChip(
                  avatar: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: Text(
                    endTime == null ? 'End Time' : formatTime24Hour(endTime!),
                  ),
                  onPressed: onPickEndTime,
                ),
              if (selectedDate != null)
                FilterChip(
                  label: const Text('All day'),
                  selected: allDay,
                  onSelected: onToggleAllDay,
                ),
              if (selectedDate != null)
                IconButton(
                  tooltip: 'Clear schedule',
                  onPressed: onClearDate,
                  icon: const Icon(Icons.close_rounded, size: 18),
                ),
            ],
          ),
          AppSpacing.md.vBox,
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int?>(
                  initialValue: reminderOffsetMinutes,
                  decoration: const InputDecoration(
                    labelText: 'Reminder',
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(value: null, child: Text('None')),
                    DropdownMenuItem(value: 0, child: Text('On time')),
                    DropdownMenuItem(value: 5, child: Text('5 min early')),
                    DropdownMenuItem(value: 15, child: Text('15 min early')),
                    DropdownMenuItem(value: 30, child: Text('30 min early')),
                    DropdownMenuItem(value: 60, child: Text('1 hour early')),
                    DropdownMenuItem(value: 1440, child: Text('1 day early')),
                  ],
                  onChanged: onChangedReminder,
                ),
              ),
              AppSpacing.sm.hBox,
              Expanded(
                child: DropdownButtonFormField<String?>(
                  initialValue: _normalizeRepeat(repeatRule),
                  decoration: const InputDecoration(
                    labelText: 'Repeat',
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(value: null, child: Text('None')),
                    DropdownMenuItem(value: 'FREQ=DAILY', child: Text('Daily')),
                    DropdownMenuItem(
                      value: 'FREQ=WEEKLY',
                      child: Text('Weekly'),
                    ),
                    DropdownMenuItem(
                      value: 'FREQ=MONTHLY',
                      child: Text('Monthly'),
                    ),
                    DropdownMenuItem(
                      value: 'FREQ=YEARLY',
                      child: Text('Yearly'),
                    ),
                  ],
                  onChanged: onChangedRepeat,
                ),
              ),
            ],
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

class _ActionToolbar extends StatelessWidget {
  const _ActionToolbar({
    required this.lists,
    required this.selectedListId,
    required this.priority,
    required this.isNote,
    required this.scheduleOpen,
    required this.onToggleSchedule,
    required this.onSelectList,
    required this.onSelectPriority,
    required this.onAddTag,
    required this.onToggleLocation,
    required this.onToggleNote,
    required this.saving,
    required this.onSubmit,
  });

  final List<CalendarListEntity> lists;
  final String? selectedListId;
  final EventPriority priority;
  final bool isNote;
  final bool scheduleOpen;
  final VoidCallback onToggleSchedule;
  final ValueChanged<String?> onSelectList;
  final ValueChanged<EventPriority> onSelectPriority;
  final VoidCallback onAddTag;
  final VoidCallback onToggleLocation;
  final VoidCallback onToggleNote;
  final bool saving;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final activeList = lists.where((l) => l.id == selectedListId).firstOrNull;

    return Row(
      children: [
        IconButton(
          tooltip: 'Schedule date and time',
          onPressed: onToggleSchedule,
          color: scheduleOpen ? context.color.primary : null,
          icon: const Icon(Icons.calendar_month_outlined),
        ),
        PopupMenuButton<EventPriority>(
          tooltip: 'Priority',
          onSelected: onSelectPriority,
          icon: PriorityFlag(priority: priority.name),
          itemBuilder: (_) => const [
            PopupMenuItem(value: EventPriority.high, child: Text('High')),
            PopupMenuItem(value: EventPriority.medium, child: Text('Medium')),
            PopupMenuItem(value: EventPriority.low, child: Text('Low')),
            PopupMenuItem(value: EventPriority.none, child: Text('None')),
          ],
        ),
        IconButton(
          tooltip: 'Add Tag',
          onPressed: onAddTag,
          icon: const Icon(Icons.tag_rounded),
        ),
        if (lists.isNotEmpty)
          PopupMenuButton<String>(
            tooltip: 'Select List',
            onSelected: onSelectList,
            itemBuilder: (_) => [
              for (final list in lists)
                PopupMenuItem(
                  value: list.id,
                  child: Row(
                    children: [
                      EntityIconBadge(
                        iconKey: list.icon,
                        colorHex: list.color,
                        size: 24,
                      ),
                      AppSpacing.sm.hBox,
                      Text(list.name),
                    ],
                  ),
                ),
            ],
            child: Chip(
              label: Text(activeList?.name ?? 'Inbox'),
              visualDensity: VisualDensity.compact,
            ).paddingSymmetric(h: AppSpacing.xs),
          ),
        PopupMenuButton<String>(
          tooltip: 'More options',
          onSelected: (choice) {
            if (choice == 'location') onToggleLocation();
            if (choice == 'note') onToggleNote();
          },
          itemBuilder: (_) => [
            const PopupMenuItem(
              value: 'location',
              child: Text('Toggle Location Field'),
            ),
            PopupMenuItem(
              value: 'note',
              child: Text(isNote ? 'Unmark as Note' : 'Convert to Note'),
            ),
          ],
        ),
        const Spacer(),
        FilledButton.icon(
          onPressed: saving ? null : onSubmit,
          icon: saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.send_rounded),
          label: const Text('Save'),
        ),
      ],
    );
  }
}
