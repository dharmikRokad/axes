import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/notifications/notification_sync_provider.dart';
import 'package:axes_client/core/notifications/notification_trigger_provider.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/core/widgets/cosmic_scaffold.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Root Settings screen matching the Settings hub in the UI references.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CosmicScaffold(
      pageProgress: 1.9,
      appBar: AppBar(
        leading: AxesShellScope.leadingDrawerButton(context),
        title: const Text('Settings'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            const _AccountProfileCard(),
            AppSpacing.lg.vBox,
            AxesCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _SettingsNavTile(
                    icon: Icons.palette_outlined,
                    title: 'Appearance',
                    subtitle: 'Theme, color series, display density',
                    onTap: () => context.push('/settings/appearance'),
                  ),
                  const Divider(height: 1),
                  _SettingsNavTile(
                    icon: Icons.schedule_rounded,
                    title: 'Date & Time',
                    subtitle: 'Time format, start of week, timezone',
                    onTap: () => context.push('/settings/datetime'),
                  ),
                ],
              ),
            ),
            const _MobileRemindersCard(),
            AppSpacing.lg.vBox,
            const _SignOutCard(),
          ],
        ),
      ),
    );
  }
}

class _AccountProfileCard extends ConsumerWidget {
  const _AccountProfileCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider.select((s) => s.value));
    final displayName = (user?.name.isNotEmpty ?? false)
        ? user!.name
        : (user?.email ?? 'Axes User');
    final initial = displayName.substring(0, 1).toUpperCase();

    return AxesCard(
      onTap: user == null ? null : () => _editName(context, ref, user.name),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: context.color.primary.withValues(alpha: 0.16),
            child: Text(
              initial,
              style: context.text.titleLarge?.copyWith(
                color: context.color.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          AppSpacing.lg.hBox,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (user != null)
                  Text(
                    user.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall?.copyWith(
                      color: context.color.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          const Icon(Icons.edit_outlined),
        ],
      ),
    );
  }

  Future<void> _editName(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) async {
    final controller = TextEditingController(text: currentName);
    final saved = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Display Name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogCtx).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (saved == null || saved.isEmpty) return;
    await ref.read(settingsProvider.notifier).updateProfile(name: saved);
  }
}

class _SettingsNavTile extends StatelessWidget {
  const _SettingsNavTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: context.color.primary),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    ).paddingSymmetric(v: AppSpacing.xs);
  }
}

class _MobileRemindersCard extends ConsumerWidget {
  const _MobileRemindersCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMobile =
        ref.watch(localNotificationServiceProvider).isMobileSupported;
    if (!isMobile) return const SizedBox.shrink();

    final status = ref.watch(notificationSyncProvider).value;
    final granted = status?.notificationsGranted ?? false;
    final exact = status?.exactAlarmsGranted ?? false;

    final subtitle = switch ((granted, exact)) {
      (false, _) => 'Notifications disabled • Tap to enable',
      (true, false) => 'Enabled • Tap to allow exact reminder timing',
      (true, true) => 'Enabled • Exact reminder timing active',
    };

    return Column(
      children: [
        AppSpacing.lg.vBox,
        AxesCard(
          onTap: () => _handleEnable(ref, granted),
          child: Row(
            children: [
              Icon(
                granted
                    ? Icons.notifications_active_outlined
                    : Icons.notifications_off_outlined,
                color: granted
                    ? context.color.primary
                    : context.color.onSurfaceVariant,
              ),
              AppSpacing.lg.hBox,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mobile Reminders',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    AppSpacing.xs.vBox,
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall?.copyWith(
                        color: context.color.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (granted)
                TextButton(
                  onPressed: () => ref
                      .read(notificationSyncProvider.notifier)
                      .sendTestNotification(),
                  child: const Text('Test'),
                )
              else
                const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _handleEnable(WidgetRef ref, bool wasGranted) async {
    final updated = await ref
        .read(notificationSyncProvider.notifier)
        .requestPermissionsAndSync();
    if (!updated.notificationsGranted && !wasGranted) {
      await ref.read(notificationSyncProvider.notifier).openSystemSettings();
    }
  }
}

class _SignOutCard extends ConsumerWidget {
  const _SignOutCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AxesCard(
      onTap: () => ref.read(authProvider.notifier).logout(),
      child: Row(
        children: [
          Icon(Icons.logout_rounded, color: context.color.error),
          AppSpacing.md.hBox,
          Text(
            'Sign Out',
            style: context.text.titleMedium?.copyWith(
              color: context.color.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
