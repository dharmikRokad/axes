import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/presentation/providers/lists_provider.dart';
import 'package:axes_client/features/lists/presentation/widgets/list_editor_sheet.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';

/// Shared navigation panel showing Today + Inbox + user Lists, reused in mobile
/// Drawer and tablet/desktop collapsible sidebar.
class ListsDrawerPanel extends ConsumerWidget {
  const ListsDrawerPanel({super.key, this.onCloseDrawer});

  final VoidCallback? onCloseDrawer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final listsAsync = ref.watch(listsProvider);
    final showCount = ref.watch(
      settingsProvider.select((s) => s.value?.showSidebarCount ?? true),
    );
    final todayCount = ref.watch(
      todaySummaryProvider.select((s) => s.value?.counts.activeTotal ?? 0),
    );
    final currentUri = GoRouterState.of(context).uri.path;

    final lists = listsAsync.value ?? const <CalendarListEntity>[];

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _DrawerUserHeader(
            name: user?.name.isNotEmpty == true ? user!.name : 'Axes User',
            email: user?.email ?? '',
            onOpenSettings: () {
              onCloseDrawer?.call();
              context.go('/settings');
            },
          ),
          const Divider(height: 1),
          _DrawerNavItem(
            icon: Icons.today_rounded,
            color: context.color.primary,
            title: 'Today',
            count: showCount ? todayCount : null,
            selected: currentUri == '/today',
            onTap: () {
              onCloseDrawer?.call();
              context.go('/today');
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: Text(
              'Lists',
              style: context.text.labelLarge?.copyWith(
                color: context.color.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: lists.length,
              itemBuilder: (context, index) {
                final list = lists[index];
                final tint = AppPaletteSwatches.parseHex(
                  list.color,
                  fallback: context.color.primary,
                );
                return _DrawerNavItem(
                  leading: EntityIconBadge(
                    iconKey: list.icon,
                    colorHex: list.color,
                    size: 28,
                  ),
                  color: tint,
                  title: list.name,
                  count: showCount ? list.incompleteCount : null,
                  selected: currentUri == '/lists/${list.id}',
                  onTap: () {
                    onCloseDrawer?.call();
                    context.go('/lists/${list.id}');
                  },
                  onLongPress: list.isInbox
                      ? null
                      : () => ListEditorSheet.show(context, existing: list),
                );
              },
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(Icons.add_rounded, color: context.color.primary),
            title: const Text('Add List'),
            onTap: () => ListEditorSheet.show(context),
          ),
        ],
      ),
    );
  }
}

class _DrawerUserHeader extends StatelessWidget {
  const _DrawerUserHeader({
    required this.name,
    required this.email,
    required this.onOpenSettings,
  });

  final String name;
  final String email;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final initial = name.isNotEmpty ? name[0].toUpperCase() : 'A';
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: context.color.primaryContainer,
          child: Text(
            initial,
            style: context.text.titleMedium?.copyWith(
              color: context.color.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        AppSpacing.md.hBox,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (email.isNotEmpty)
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Settings',
          onPressed: onOpenSettings,
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    ).paddingAll(AppSpacing.lg);
  }
}

class _DrawerNavItem extends StatelessWidget {
  const _DrawerNavItem({
    this.icon,
    this.leading,
    required this.color,
    required this.title,
    required this.selected,
    required this.onTap,
    this.count,
    this.onLongPress,
  });

  final IconData? icon;
  final Widget? leading;
  final Color color;
  final String title;
  final int? count;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
        ),
        selected: selected,
        selectedTileColor: context.color.primaryContainer.withValues(alpha: 0.45),
        leading: leading ?? Icon(icon, color: color),
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text.bodyLarge?.copyWith(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        trailing: count != null && count! > 0
            ? Text(
                '$count',
                style: context.text.labelLarge?.copyWith(
                  color: context.color.onSurfaceVariant,
                ),
              )
            : null,
        onTap: onTap,
        onLongPress: onLongPress,
      ),
    );
  }
}
