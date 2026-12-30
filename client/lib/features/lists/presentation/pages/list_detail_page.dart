import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/core/widgets/cosmic_scaffold.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/events/presentation/widgets/event_detail_sheet.dart';
import 'package:axes_client/features/events/presentation/widgets/event_tile.dart';
import 'package:axes_client/features/events/presentation/widgets/quick_create_event_sheet.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/lists/presentation/widgets/list_editor_sheet.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Displays all Events and Tasks belonging to a specific [listId], honoring the
/// list's configured [ListViewType] (List, Kanban, or Timeline).
class ListDetailPage extends ConsumerStatefulWidget {
  const ListDetailPage({super.key, required this.listId});

  final String listId;

  @override
  ConsumerState<ListDetailPage> createState() => _ListDetailPageState();
}

class _ListDetailPageState extends ConsumerState<ListDetailPage> {
  EventType? _typeFilter;

  @override
  Widget build(BuildContext context) {
    final list = ref.watch(
      listsProvider.select(
        (s) => s.value?.where((l) => l.id == widget.listId).firstOrNull,
      ),
    );
    final eventsAsync = ref.watch(listEventsProvider(widget.listId));
    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );

    if (list == null) {
      return const CosmicScaffold(
        body: AxesEmptyState(
          icon: Icons.folder_off_outlined,
          title: 'List not found',
          subtitle: 'Select another list from the navigation drawer.',
        ),
      );
    }

    return CosmicScaffold(
      pageProgress: 0.9,
      appBar: AppBar(
        leading: AxesShellScope.leadingDrawerButton(context),
        title: Row(
          children: [
            EntityIconBadge(
              iconKey: list.icon,
              colorHex: list.color,
              size: 28,
            ),
            AppSpacing.sm.hBox,
            Expanded(
              child: Text(
                list.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<EventType?>(
            tooltip: 'Filter type',
            initialValue: _typeFilter,
            onSelected: (v) => setState(() => _typeFilter = v),
            icon: const Icon(Icons.filter_list_rounded),
            itemBuilder: (_) => const [
              PopupMenuItem(value: null, child: Text('All Items')),
              PopupMenuItem(value: EventType.task, child: Text('Tasks Only')),
              PopupMenuItem(
                value: EventType.event,
                child: Text('Events Only'),
              ),
            ],
          ),
          if (!list.isInbox)
            IconButton(
              tooltip: 'Edit List',
              onPressed: () => ListEditorSheet.show(context, existing: list),
              icon: const Icon(Icons.tune_rounded),
            ),
        ],
      ),
      floatingActionButton: AxesShellScope.showPageFab(context)
          ? FloatingActionButton(
              tooltip: 'Add item to ${list.name}',
              onPressed: () => QuickCreateEventSheet.show(
                context,
                initialListId: list.id,
              ),
              child: const Icon(Icons.add_rounded),
            )
          : null,
      body: SafeArea(
        child: eventsAsync.when(
          loading: () => const AxesLoadingView(),
          error: (error, _) => AxesErrorView(
            message: error.toString(),
            onRetry: () =>
                ref.read(listEventsProvider(widget.listId).notifier).refresh(),
          ),
          data: (items) {
            final filtered = _typeFilter == null
                ? items
                : items.where((e) => e.type == _typeFilter).toList();
            if (filtered.isEmpty) {
              return AxesEmptyState(
                icon: Icons.check_circle_outline_rounded,
                title: 'Nothing in ${list.name}',
                subtitle: 'Add an event or task to organize this list.',
                actionLabel: 'Add Item',
                onAction: () => QuickCreateEventSheet.show(
                  context,
                  initialListId: list.id,
                ),
              );
            }

            return switch (list.viewType) {
              ListViewType.list => _ListStandardView(
                  list: list,
                  items: filtered,
                  prefs: prefs,
                  onRefresh: () => ref
                      .read(listEventsProvider(widget.listId).notifier)
                      .refresh(),
                ),
              ListViewType.kanban => _ListKanbanView(
                  list: list,
                  items: filtered,
                  prefs: prefs,
                ),
              ListViewType.timeline => _ListTimelineView(
                  list: list,
                  items: filtered,
                  prefs: prefs,
                ),
            };
          },
        ),
      ),
    );
  }
}

class _ListStandardView extends ConsumerWidget {
  const _ListStandardView({
    required this.list,
    required this.items,
    required this.prefs,
    required this.onRefresh,
  });

  final CalendarListEntity list;
  final List<EventEntity> items;
  final UserPreferencesEntity prefs;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = items.where((e) => !e.isCompleted).toList();
    final completed = items.where((e) => e.isCompleted).toList();

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xxl * 2,
        ),
        children: [
          for (final item in active) ...[
            EventTile(
              event: item,
              list: list,
              showListColor: prefs.showListColor,
              hideNote: prefs.hideNote,
              completedTaskStyle: prefs.completedTaskStyle,
              timeFormat: prefs.timeFormat,
              onToggleComplete: () =>
                  ref.read(eventActionsProvider.notifier).toggleComplete(item),
              onTap: () => EventDetailSheet.show(context, event: item),
            ),
            AppSpacing.sm.vBox,
          ],
          if (completed.isNotEmpty)
            AxesCollapsibleSection(
              title: 'Completed',
              count: completed.length,
              initiallyExpanded: false,
              children: [
                for (final item in completed)
                  EventTile(
                    event: item,
                    list: list,
                    showListColor: prefs.showListColor,
                    hideNote: prefs.hideNote,
                    completedTaskStyle: prefs.completedTaskStyle,
                    timeFormat: prefs.timeFormat,
                    onToggleComplete: () => ref
                        .read(eventActionsProvider.notifier)
                        .toggleComplete(item),
                    onTap: () => EventDetailSheet.show(context, event: item),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _ListKanbanView extends ConsumerWidget {
  const _ListKanbanView({
    required this.list,
    required this.items,
    required this.prefs,
  });

  final CalendarListEntity list;
  final List<EventEntity> items;
  final UserPreferencesEntity prefs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = items
        .where((e) => !e.isCompleted && e.type == EventType.task)
        .toList();
    final events = items
        .where((e) => !e.isCompleted && e.type == EventType.event)
        .toList();
    final done = items.where((e) => e.isCompleted).toList();

    final columns = [
      ('Tasks', tasks),
      ('Events', events),
      ('Completed', done),
    ];

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: columns.length,
      separatorBuilder: (_, _) => AppSpacing.md.hBox,
      itemBuilder: (context, index) {
        final (title, columnItems) = columns[index];
        return SizedBox(
          width: 300,
          child: AxesCard(
            backgroundColor: context.appColors.subtleSurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '$title (${columnItems.length})',
                  style: context.text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                AppSpacing.md.vBox,
                Expanded(
                  child: ListView.separated(
                    itemCount: columnItems.length,
                    separatorBuilder: (_, _) => AppSpacing.sm.vBox,
                    itemBuilder: (context, i) {
                      final item = columnItems[i];
                      return EventTile(
                        event: item,
                        list: list,
                        showListColor: prefs.showListColor,
                        hideNote: prefs.hideNote,
                        completedTaskStyle: prefs.completedTaskStyle,
                        timeFormat: prefs.timeFormat,
                        onToggleComplete: () => ref
                            .read(eventActionsProvider.notifier)
                            .toggleComplete(item),
                        onTap: () => EventDetailSheet.show(context, event: item),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ListTimelineView extends ConsumerWidget {
  const _ListTimelineView({
    required this.list,
    required this.items,
    required this.prefs,
  });

  final CalendarListEntity list;
  final List<EventEntity> items;
  final UserPreferencesEntity prefs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sorted = List<EventEntity>.from(items)
      ..sort((a, b) {
        if (a.startDateTime == null && b.startDateTime == null) return 0;
        if (a.startDateTime == null) return 1;
        if (b.startDateTime == null) return -1;
        return a.startDateTime!.compareTo(b.startDateTime!);
      });

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xxl * 2,
      ),
      itemCount: sorted.length,
      itemBuilder: (context, index) {
        final item = sorted[index];
        final prev = index > 0 ? sorted[index - 1] : null;
        final currentHeader = _headerFor(item);
        final showHeader = prev == null || _headerFor(prev) != currentHeader;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showHeader) ...[
              if (index > 0) AppSpacing.md.vBox,
              Text(
                currentHeader,
                style: context.text.titleSmall?.copyWith(
                  color: context.color.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              AppSpacing.xs.vBox,
            ],
            EventTile(
              event: item,
              list: list,
              showListColor: prefs.showListColor,
              hideNote: prefs.hideNote,
              completedTaskStyle: prefs.completedTaskStyle,
              timeFormat: prefs.timeFormat,
              onToggleComplete: () =>
                  ref.read(eventActionsProvider.notifier).toggleComplete(item),
              onTap: () => EventDetailSheet.show(context, event: item),
            ),
            AppSpacing.sm.vBox,
          ],
        );
      },
    );
  }

  String _headerFor(EventEntity item) {
    if (item.startDateTime == null) return 'Unscheduled';
    return DateFormat('EEE, MMM d, yyyy').format(item.startDateTime!);
  }
}
