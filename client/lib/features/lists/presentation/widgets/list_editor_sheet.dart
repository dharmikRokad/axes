import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_pickers.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';

/// Modal bottom sheet / dialog for creating or editing a List.
class ListEditorSheet extends ConsumerStatefulWidget {
  const ListEditorSheet({super.key, this.existing});

  final CalendarListEntity? existing;

  static Future<void> show(
    BuildContext context, {
    CalendarListEntity? existing,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ListEditorSheet(existing: existing),
    );
  }

  @override
  ConsumerState<ListEditorSheet> createState() => _ListEditorSheetState();
}

class _ListEditorSheetState extends ConsumerState<ListEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late String _color;
  late String _icon;
  late ListViewType _viewType;
  late bool _showInCalendar;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _color = widget.existing?.color ?? AppPaletteSwatches.hexColors.first;
    _icon = widget.existing?.icon ?? AppIconCatalog.listIcons.first;
    _viewType = widget.existing?.viewType ?? ListViewType.list;
    _showInCalendar = widget.existing?.showInCalendar ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _saving) return;
    setState(() => _saving = true);

    final notifier = ref.read(listsProvider.notifier);
    final existing = widget.existing;
    final failure = existing == null
        ? await notifier.createList(
            name: _nameController.text,
            color: _color,
            icon: _icon,
            viewType: _viewType,
            showInCalendar: _showInCalendar,
          )
        : await notifier.updateList(
            id: existing.id,
            name: existing.isInbox ? null : _nameController.text,
            color: _color,
            icon: _icon,
            viewType: _viewType,
            showInCalendar: _showInCalendar,
          );

    if (!mounted) return;
    setState(() => _saving = false);

    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(failure.message),
          backgroundColor: context.color.error,
        ),
      );
      return;
    }
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final existing = widget.existing;
    if (existing == null || existing.isInbox || _saving) return;
    setState(() => _saving = true);

    final failure =
        await ref.read(listsProvider.notifier).deleteList(existing.id);

    if (!mounted) return;
    setState(() => _saving = false);

    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(failure.message),
          backgroundColor: context.color.error,
        ),
      );
      return;
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isInbox = widget.existing?.isInbox ?? false;
    return Padding(
      padding: EdgeInsets.only(bottom: context.viewInsets.bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _EditorHeader(
                  title: widget.existing == null ? 'Add List' : 'Edit List',
                  saving: _saving,
                  onClose: () => Navigator.of(context).pop(),
                  onSave: _save,
                ),
                AppSpacing.lg.vBox,
                TextFormField(
                  controller: _nameController,
                  enabled: !isInbox,
                  decoration: const InputDecoration(labelText: 'List Name'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                AppSpacing.lg.vBox,
                AxesCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('List Color', style: context.text.titleSmall),
                      AppSpacing.sm.vBox,
                      ColorSwatchGrid(
                        selectedHex: _color,
                        onSelected: (hex) => setState(() => _color = hex),
                      ),
                      AppSpacing.lg.vBox,
                      Text('Icon', style: context.text.titleSmall),
                      AppSpacing.sm.vBox,
                      IconPickerGrid(
                        iconKeys: AppIconCatalog.listIcons,
                        selectedKey: _icon,
                        accentHex: _color,
                        onSelected: (key) => setState(() => _icon = key),
                      ),
                    ],
                  ),
                ),
                AppSpacing.lg.vBox,
                AxesCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('View Type', style: context.text.titleSmall),
                      AppSpacing.md.vBox,
                      Row(
                        children: ListViewType.values.map((vt) {
                          final selected = _viewType == vt;
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.xs,
                              ),
                              child: _ViewTypeOption(
                                viewType: vt,
                                isSelected: selected,
                                onTap: () => setState(() => _viewType = vt),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      AppSpacing.md.vBox,
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Show in Calendar'),
                        value: _showInCalendar,
                        onChanged: (v) => setState(() => _showInCalendar = v),
                      ),
                    ],
                  ),
                ),
                if (widget.existing != null && !isInbox) ...[
                  AppSpacing.lg.vBox,
                  OutlinedButton.icon(
                    onPressed: _saving ? null : _delete,
                    icon: Icon(Icons.delete_outline, color: context.color.error),
                    label: Text(
                      'Delete List',
                      style: TextStyle(color: context.color.error),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EditorHeader extends StatelessWidget {
  const _EditorHeader({
    required this.title,
    required this.saving,
    required this.onClose,
    required this.onSave,
  });

  final String title;
  final bool saving;
  final VoidCallback onClose;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          tooltip: 'Cancel',
          onPressed: saving ? null : onClose,
          icon: const Icon(Icons.close_rounded),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        IconButton(
          tooltip: 'Save list',
          onPressed: saving ? null : onSave,
          icon: Icon(Icons.check_rounded, color: context.color.primary),
        ),
      ],
    );
  }
}

class _ViewTypeOption extends StatelessWidget {
  const _ViewTypeOption({
    required this.viewType,
    required this.isSelected,
    required this.onTap,
  });

  final ListViewType viewType;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final icon = switch (viewType) {
      ListViewType.list => Icons.view_list_rounded,
      ListViewType.kanban => Icons.view_kanban_outlined,
      ListViewType.timeline => Icons.view_timeline_outlined,
    };
    final label = switch (viewType) {
      ListViewType.list => 'List',
      ListViewType.kanban => 'Kanban',
      ListViewType.timeline => 'Timeline',
    };

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.small),
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? context.color.primary.withValues(alpha: 0.14)
              : context.appColors.subtleSurface,
          borderRadius: BorderRadius.circular(AppRadius.small),
          border: Border.all(
            color: isSelected
                ? context.color.primary
                : context.appColors.cardBorder,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? context.color.primary
                  : context.color.onSurfaceVariant,
            ),
            AppSpacing.xs.vBox,
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelMedium?.copyWith(
                color: isSelected ? context.color.primary : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
