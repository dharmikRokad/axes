import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_theme.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Appearance settings with Theme, App Icons, and Display tabs.
class AppearanceSettingsPage extends StatelessWidget {
  const AppearanceSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Appearance'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Theme'),
              Tab(text: 'App Icons'),
              Tab(text: 'Display'),
            ],
          ),
        ),
        body: const SafeArea(
          child: TabBarView(
            children: [
              _ThemeTab(),
              _AppIconsTab(),
              _DisplayTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeTab extends ConsumerWidget {
  const _ThemeTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );
    final followSystem = prefs.themeMode == 'system';
    final notifier = ref.read(settingsProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AxesCard(
          child: Column(
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Follow System Dark Mode'),
                value: followSystem,
                onChanged: (enabled) => notifier.updatePreferencePatch(
                  {'themeMode': enabled ? 'system' : 'dark'},
                  (c) => c.copyWith(themeMode: enabled ? 'system' : 'dark'),
                ),
              ),
              if (!followSystem) ...[
                AppSpacing.sm.vBox,
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'light',
                      icon: Icon(Icons.light_mode_outlined),
                      label: Text('Light'),
                    ),
                    ButtonSegment(
                      value: 'dark',
                      icon: Icon(Icons.dark_mode_outlined),
                      label: Text('Dark'),
                    ),
                  ],
                  selected: {prefs.themeMode},
                  onSelectionChanged: (selection) {
                    final mode = selection.first;
                    notifier.updatePreferencePatch(
                      {'themeMode': mode},
                      (c) => c.copyWith(themeMode: mode),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
        AppSpacing.lg.vBox,
        AxesCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Color Series',
                style: context.text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              AppSpacing.md.vBox,
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: ColorSeriesPreset.values.take(10).map((preset) {
                  return _ColorSeriesTile(
                    preset: preset,
                    isSelected: prefs.colorSeries == preset.key,
                    onTap: () => notifier.updatePreferencePatch(
                      {'colorSeries': preset.key},
                      (c) => c.copyWith(colorSeries: preset.key),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        AppSpacing.lg.vBox,
        AxesCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Seasons Series',
                style: context.text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              AppSpacing.md.vBox,
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: ColorSeriesPreset.values.skip(10).map((preset) {
                  return _SeasonTile(
                    preset: preset,
                    isSelected: prefs.colorSeries == preset.key,
                    onTap: () => notifier.updatePreferencePatch(
                      {'colorSeries': preset.key},
                      (c) => c.copyWith(colorSeries: preset.key),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ColorSeriesTile extends StatelessWidget {
  const _ColorSeriesTile({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  final ColorSeriesPreset preset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${preset.label} theme',
      selected: isSelected,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.small),
        onTap: onTap,
        child: SizedBox(
          width: 72,
          child: Column(
            children: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  AnimatedContainer(
                    duration: AppDurations.fast,
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: preset.seedColor,
                      borderRadius: BorderRadius.circular(AppRadius.small),
                      border: isSelected
                          ? Border.all(
                              color: context.color.onSurface,
                              width: 2.5,
                            )
                          : null,
                    ),
                  ),
                  if (isSelected)
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: context.color.primary,
                      child: Icon(
                        Icons.check,
                        size: 13,
                        color: context.color.onPrimary,
                      ),
                    ),
                ],
              ),
              AppSpacing.xs.vBox,
              Text(
                preset.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SeasonTile extends StatelessWidget {
  const _SeasonTile({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  final ColorSeriesPreset preset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.small),
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        width: 148,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: preset.seedColor.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(AppRadius.small),
          border: Border.all(
            color: isSelected
                ? context.color.primary
                : context.appColors.cardBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.eco_rounded, color: preset.seedColor),
            AppSpacing.sm.hBox,
            Expanded(
              child: Text(
                preset.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleSmall,
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded, color: context.color.primary),
          ],
        ),
      ),
    );
  }
}

class _AppIconsTab extends ConsumerWidget {
  const _AppIconsTab();

  static const _icons = [
    ('default', 'Classic Blue', Icons.event_available_rounded),
    ('minimal', 'Minimal Check', Icons.check_circle_outline_rounded),
    ('calendar', 'Calendar Grid', Icons.calendar_month_rounded),
    ('streak', 'Habit Flame', Icons.local_fire_department_rounded),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      settingsProvider.select((s) => s.value?.appIcon ?? 'default'),
    );

    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 180,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 1.05,
      ),
      itemCount: _icons.length,
      itemBuilder: (context, index) {
        final (key, label, icon) = _icons[index];
        final isSelected = selected == key;
        return AxesCard(
          onTap: () => ref.read(settingsProvider.notifier).updatePreferencePatch(
            {'appIcon': key},
            (c) => c.copyWith(appIcon: key),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 36,
                color: isSelected
                    ? context.color.primary
                    : context.color.onSurfaceVariant,
              ),
              AppSpacing.sm.vBox,
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
              if (isSelected) ...[
                AppSpacing.xs.vBox,
                Icon(
                  Icons.check_circle_rounded,
                  size: 18,
                  color: context.color.primary,
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _DisplayTab extends ConsumerWidget {
  const _DisplayTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );
    final notifier = ref.read(settingsProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AxesCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Font Size', style: context.text.titleMedium),
              AppSpacing.md.vBox,
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'small', label: Text('Small')),
                  ButtonSegment(value: 'default', label: Text('Default')),
                  ButtonSegment(value: 'large', label: Text('Large')),
                ],
                selected: {prefs.fontSize},
                onSelectionChanged: (sel) => notifier.updatePreferencePatch(
                  {'fontSize': sel.first},
                  (c) => c.copyWith(fontSize: sel.first),
                ),
              ),
            ],
          ),
        ),
        AppSpacing.lg.vBox,
        AxesCard(
          child: Column(
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Sidebar Count'),
                subtitle: const Text('Show item counts next to lists'),
                value: prefs.showSidebarCount,
                onChanged: (v) => notifier.updatePreferencePatch(
                  {'showSidebarCount': v},
                  (c) => c.copyWith(showSidebarCount: v),
                ),
              ),
              const Divider(),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Hide Note'),
                subtitle: const Text('Hide task/event descriptions in lists'),
                value: prefs.hideNote,
                onChanged: (v) => notifier.updatePreferencePatch(
                  {'hideNote': v},
                  (c) => c.copyWith(hideNote: v),
                ),
              ),
              const Divider(),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('List Color'),
                subtitle: const Text('Show list color indicators on items'),
                value: prefs.showListColor,
                onChanged: (v) => notifier.updatePreferencePatch(
                  {'showListColor': v},
                  (c) => c.copyWith(showListColor: v),
                ),
              ),
            ],
          ),
        ),
        AppSpacing.lg.vBox,
        AxesCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Completed Task Style', style: context.text.titleMedium),
              AppSpacing.md.vBox,
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'default', label: Text('Default')),
                  ButtonSegment(
                    value: 'strikethrough',
                    label: Text('Strikethrough'),
                  ),
                ],
                selected: {prefs.completedTaskStyle},
                onSelectionChanged: (sel) => notifier.updatePreferencePatch(
                  {'completedTaskStyle': sel.first},
                  (c) => c.copyWith(completedTaskStyle: sel.first),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
