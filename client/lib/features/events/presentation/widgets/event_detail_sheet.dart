import 'package:flutter/material.dart';
import 'package:axes_client/core/widgets/axes_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/state/completion_guard_provider.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_completion_spinner.dart';
import 'package:axes_client/core/widgets/axes_snackbar.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/events/presentation/widgets/quick_create_event_sheet.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Detail view for inspecting and updating an Event or Task (subtasks, tags,
/// attachments, priority, list, and completion).
class EventDetailSheet extends ConsumerStatefulWidget {
  const EventDetailSheet({super.key, required this.initialEvent});

  final EventEntity initialEvent;

  static Future<void> show(
    BuildContext context, {
    required EventEntity event,
  }) {
    return showAxesBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => EventDetailSheet(initialEvent: event),
    );
  }

  @override
  ConsumerState<EventDetailSheet> createState() => _EventDetailSheetState();
}

class _EventDetailSheetState extends ConsumerState<EventDetailSheet> {
  late EventEntity _event;
  final TextEditingController _subtaskController = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _event = widget.initialEvent;
  }

  @override
  void dispose() {
    _subtaskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lists = ref.watch(listsProvider).value ?? const [];
    final timeFormat =
        ref.watch(settingsProvider.select((s) => s.value?.timeFormat ?? 'system'));
    final isCompletionBusy = ref.watch(
      completionGuardProvider
          .select((g) => g.isBusy(CompletionKeys.event(_event))),
    );
    final bottomInset = context.viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DetailHeaderBar(
              event: _event,
              lists: lists,
              onChangeList: (listId) => _applyPatch(listId: listId),
              onChangePriority: (priority) => _applyPatch(priority: priority),
              onEditFull: _openEditor,
              onDelete: _confirmDelete,
            ),
            AppSpacing.md.vBox,
            _DetailTitleSection(
              event: _event,
              timeFormat: timeFormat,
              busy: _busy || isCompletionBusy,
              onToggleComplete: () => _applyPatch(isCompleted: !_event.isCompleted),
            ),
            AppSpacing.lg.vBox,
            _SubtasksSection(
              subtasks: _event.subtasks,
              controller: _subtaskController,
              onToggle: _toggleSubtask,
              onAdd: _addSubtask,
              onRemove: _removeSubtask,
            ),
            if (_event.tags.isNotEmpty) ...[
              AppSpacing.md.vBox,
              Wrap(
                spacing: AppSpacing.xs,
                children: _event.tags
                    .map(
                      (tag) => InputChip(
                        label: Text('#$tag'),
                        onDeleted: () => _applyPatch(
                          tags: _event.tags.where((t) => t != tag).toList(),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            if (_event.attachments.isNotEmpty) ...[
              AppSpacing.md.vBox,
              _AttachmentsSection(
                attachments: _event.attachments,
                onRemove: (id) => _applyPatch(
                  attachments:
                      _event.attachments.where((a) => a.id != id).toList(),
                ),
              ),
            ],
            AppSpacing.md.vBox,
            _DetailFooterActions(
              busy: _busy,
              onAddTag: _promptTag,
              onAddAttachment: _promptAttachment,
              onEditFull: _openEditor,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _applyPatch({
    String? listId,
    EventPriority? priority,
    bool? isCompleted,
    List<SubtaskEntity>? subtasks,
    List<String>? tags,
    List<EventAttachmentEntity>? attachments,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    final prevListId = _event.listId;
    final result = await ref
        .read(eventActionsProvider.notifier)
        .updateEventOrOccurrence(
          _event,
          UpdateEventParams(
            id: _event.id,
            listId: listId,
            priority: priority,
            isCompleted: isCompleted,
            subtasks: subtasks,
            tags: tags,
            attachments: attachments,
          ),
          previousListId: prevListId,
        );
    if (!mounted) return;
    setState(() => _busy = false);

    result?.fold(
      (failure) => AxesSnackBar.error(context, failure.message),
      (updated) => setState(() => _event = updated),
    );
  }

  void _toggleSubtask(SubtaskEntity item) {
    final next = [
      for (final s in _event.subtasks)
        s.id == item.id ? s.copyWith(isCompleted: !s.isCompleted) : s,
    ];
    _applyPatch(subtasks: next);
  }

  void _addSubtask() {
    final title = _subtaskController.text.trim();
    if (title.isEmpty) return;
    _subtaskController.clear();
    final created = SubtaskEntity(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      sortOrder: _event.subtasks.length,
    );
    _applyPatch(subtasks: [..._event.subtasks, created]);
  }

  void _removeSubtask(String id) {
    _applyPatch(
      subtasks: _event.subtasks.where((s) => s.id != id).toList(),
    );
  }

  Future<void> _promptTag() async {
    final ctrl = TextEditingController();
    final tag = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Tag'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Tag name'),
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
    if (tag != null && tag.isNotEmpty && !_event.tags.contains(tag)) {
      await _applyPatch(tags: [..._event.tags, tag]);
    }
  }

  Future<void> _promptAttachment() async {
    final nameCtrl = TextEditingController();
    final urlCtrl = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Attachment Link'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Label'),
            ),
            AppSpacing.sm.vBox,
            TextField(
              controller: urlCtrl,
              decoration: const InputDecoration(labelText: 'URL'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Attach'),
          ),
        ],
      ),
    );

    final url = urlCtrl.text.trim();
    final name =
        nameCtrl.text.trim().isEmpty ? 'Attachment' : nameCtrl.text.trim();
    nameCtrl.dispose();
    urlCtrl.dispose();

    if (confirmed == true && url.isNotEmpty) {
      final item = EventAttachmentEntity(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name,
        url: url,
      );
      await _applyPatch(attachments: [..._event.attachments, item]);
    }
  }

  Future<void> _openEditor() async {
    final rootNav = Navigator.of(context, rootNavigator: true);
    rootNav.pop();
    await QuickCreateEventSheet.show(rootNav.context, editing: _event);
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Item'),
        content: Text('Delete "${_event.title}"?'),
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
        await ref.read(eventActionsProvider.notifier).deleteEvent(_event);
    if (!mounted) return;
    if (failure != null) {
      AxesSnackBar.error(context, failure.message);
      return;
    }
    Navigator.of(context).pop();
  }
}

class _DetailHeaderBar extends StatelessWidget {
  const _DetailHeaderBar({
    required this.event,
    required this.lists,
    required this.onChangeList,
    required this.onChangePriority,
    required this.onEditFull,
    required this.onDelete,
  });

  final EventEntity event;
  final List<CalendarListEntity> lists;
  final ValueChanged<String> onChangeList;
  final ValueChanged<EventPriority> onChangePriority;
  final VoidCallback onEditFull;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final currentList = lists.where((l) => l.id == event.listId).firstOrNull;
    return Row(
      children: [
        if (lists.isNotEmpty)
          PopupMenuButton<String>(
            onSelected: onChangeList,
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
              avatar: EntityIconBadge(
                iconKey: currentList?.icon ?? 'inbox',
                colorHex: currentList?.color ?? '#3B82F6',
                size: 20,
              ),
              label: Text(currentList?.name ?? 'Inbox'),
            ),
          ),
        const Spacer(),
        PopupMenuButton<EventPriority>(
          tooltip: 'Priority',
          onSelected: onChangePriority,
          icon: PriorityFlag(priority: event.priority.name),
          itemBuilder: (_) => const [
            PopupMenuItem(value: EventPriority.high, child: Text('High')),
            PopupMenuItem(value: EventPriority.medium, child: Text('Medium')),
            PopupMenuItem(value: EventPriority.low, child: Text('Low')),
            PopupMenuItem(value: EventPriority.none, child: Text('None')),
          ],
        ),
        IconButton(
          tooltip: 'Edit',
          onPressed: onEditFull,
          icon: const Icon(Icons.edit_outlined),
        ),
        IconButton(
          tooltip: 'Delete',
          onPressed: onDelete,
          icon: Icon(Icons.delete_outline_rounded, color: context.color.error),
        ),
      ],
    );
  }
}

class _DetailTitleSection extends StatelessWidget {
  const _DetailTitleSection({
    required this.event,
    required this.timeFormat,
    required this.busy,
    required this.onToggleComplete,
  });

  final EventEntity event;
  final String timeFormat;
  final bool busy;
  final VoidCallback onToggleComplete;

  @override
  Widget build(BuildContext context) {
    final use24Hour = MediaQuery.alwaysUse24HourFormatOf(context);
    final scheduleLabel = _scheduleLabel(use24Hour);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (busy)
          SizedBox(
            width: AppSizes.minTouchTarget,
            height: AppSizes.minTouchTarget,
            child: AxesCompletionSpinner(
              size: AppSizes.spinnerMd,
              color: context.color.primary,
            ).centered(),
          )
        else
          Checkbox(
            value: event.isCompleted,
            onChanged: (_) => onToggleComplete(),
          ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.title,
                style: context.text.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  decoration:
                      event.isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
              if (scheduleLabel != null) ...[
                AppSpacing.xs.vBox,
                Text(
                  scheduleLabel,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.color.primary,
                  ),
                ),
              ],
              if (event.description.isNotEmpty) ...[
                AppSpacing.sm.vBox,
                Text(event.description, style: context.text.bodyMedium),
              ],
              if (event.location.isNotEmpty) ...[
                AppSpacing.sm.vBox,
                Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      size: 16,
                      color: context.color.onSurfaceVariant,
                    ),
                    AppSpacing.xs.hBox,
                    Expanded(
                      child: Text(
                        event.location,
                        style: context.text.bodySmall?.copyWith(
                          color: context.color.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  String? _scheduleLabel(bool use24Hour) {
    final start = event.startDateTime;
    if (start == null) return null;
    final date = DateFormat('EEE, MMM d, yyyy').format(start);
    if (event.allDay || !event.hasTime) return '$date • All day';
    final startStr = start.formatTime(
      timeFormat: timeFormat,
      use24Hour: use24Hour,
    );
    if (event.endDateTime != null) {
      final endStr = event.endDateTime!.formatTime(
        timeFormat: timeFormat,
        use24Hour: use24Hour,
      );
      return '$date • $startStr – $endStr';
    }
    return '$date • $startStr';
  }
}

class _SubtasksSection extends StatelessWidget {
  const _SubtasksSection({
    required this.subtasks,
    required this.controller,
    required this.onToggle,
    required this.onAdd,
    required this.onRemove,
  });

  final List<SubtaskEntity> subtasks;
  final TextEditingController controller;
  final ValueChanged<SubtaskEntity> onToggle;
  final VoidCallback onAdd;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Subtasks (${subtasks.where((s) => s.isCompleted).length}/${subtasks.length})',
            style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          for (final item in subtasks)
            Row(
              children: [
                Checkbox(
                  value: item.isCompleted,
                  onChanged: (_) => onToggle(item),
                ),
                Expanded(
                  child: Text(
                    item.title,
                    style: context.text.bodyMedium?.copyWith(
                      decoration: item.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Remove subtask',
                  onPressed: () => onRemove(item.id),
                  icon: const Icon(Icons.close_rounded, size: 18),
                ),
              ],
            ),
          AppSpacing.xs.vBox,
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Add a subtask...',
                    isDense: true,
                  ),
                  onSubmitted: (_) => onAdd(),
                ),
              ),
              IconButton(
                tooltip: 'Add subtask',
                onPressed: onAdd,
                icon: const Icon(Icons.add_circle_outline_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttachmentsSection extends StatelessWidget {
  const _AttachmentsSection({
    required this.attachments,
    required this.onRemove,
  });

  final List<EventAttachmentEntity> attachments;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    return AxesCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Attachments',
            style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          AppSpacing.xs.vBox,
          for (final item in attachments)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.attachment_rounded),
              title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(item.url, maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: IconButton(
                tooltip: 'Remove attachment',
                onPressed: () => onRemove(item.id),
                icon: const Icon(Icons.close_rounded, size: 18),
              ),
            ),
        ],
      ),
    );
  }
}

class _DetailFooterActions extends StatelessWidget {
  const _DetailFooterActions({
    required this.busy,
    required this.onAddTag,
    required this.onAddAttachment,
    required this.onEditFull,
  });

  final bool busy;
  final VoidCallback onAddTag;
  final VoidCallback onAddAttachment;
  final VoidCallback onEditFull;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        OutlinedButton.icon(
          onPressed: busy ? null : onAddTag,
          icon: const Icon(Icons.tag_rounded, size: 18),
          label: const Text('Tag'),
        ),
        AppSpacing.sm.hBox,
        OutlinedButton.icon(
          onPressed: busy ? null : onAddAttachment,
          icon: const Icon(Icons.attach_file_rounded, size: 18),
          label: const Text('Attach'),
        ),
        const Spacer(),
        if (busy)
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else
          FilledButton(
            onPressed: onEditFull,
            child: const Text('Full Editor'),
          ),
      ],
    );
  }
}
