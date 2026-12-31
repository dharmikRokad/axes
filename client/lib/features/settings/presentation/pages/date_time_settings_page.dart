import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_bottom_sheet.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/core/widgets/cosmic_scaffold.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/settings/presentation/providers/settings_provider.dart';

/// Date & Time configuration matching the Date & Time settings reference.
class DateTimeSettingsPage extends ConsumerWidget {
  const DateTimeSettingsPage({super.key});

  static const _timezones = [
    'UTC',
    'Asia/Kolkata',
    'America/New_York',
    'America/Los_Angeles',
    'Europe/London',
    'Europe/Berlin',
    'Asia/Tokyo',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(
      settingsProvider.select((s) => s.value ?? const UserPreferencesEntity()),
    );
    final timezone = ref.watch(
      authProvider.select((s) => s.value?.timezone ?? 'UTC'),
    );
    final notifier = ref.read(settingsProvider.notifier);

    return CosmicScaffold(
      pageProgress: 1.85,
      appBar: AppBar(title: const Text('Date & Time')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            AxesCard(
              child: Column(
                children: [
                  _ChoiceRow(
                    title: 'Time Format',
                    value: prefs.timeFormat,
                    options: const {
                      'system': 'System Default',
                      '12h': '12-hour',
                      '24h': '24-hour',
                    },
                    onSelected: (v) => notifier.updatePreferencePatch(
                      {'timeFormat': v},
                      (c) => c.copyWith(timeFormat: v),
                    ),
                  ),
                  const Divider(height: 1),
                  _ChoiceRow(
                    title: 'Start Week on',
                    value: prefs.startWeekOn,
                    options: const {
                      'monday': 'Monday',
                      'sunday': 'Sunday',
                      'saturday': 'Saturday',
                    },
                    onSelected: (v) => notifier.updatePreferencePatch(
                      {'startWeekOn': v},
                      (c) => c.copyWith(startWeekOn: v),
                    ),
                  ),
                ],
              ),
            ),
            AppSpacing.lg.vBox,
            AxesCard(
              child: Column(
                children: [
                  _ChoiceRow(
                    title: 'Additional Calendar',
                    value: prefs.additionalCalendar,
                    options: const {
                      'none': 'None',
                      'indian': 'Indian',
                      'chinese': 'Chinese',
                      'islamic': 'Islamic',
                      'hebrew': 'Hebrew',
                    },
                    onSelected: (v) => notifier.updatePreferencePatch(
                      {'additionalCalendar': v},
                      (c) => c.copyWith(additionalCalendar: v),
                    ),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Show Week Numbers (W)'),
                    value: prefs.showWeekNumbers,
                    onChanged: (v) => notifier.updatePreferencePatch(
                      {'showWeekNumbers': v},
                      (c) => c.copyWith(showWeekNumbers: v),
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
                    title: const Text('Time Zone'),
                    subtitle: const Text(
                      'Select the time zone when setting times for tasks and events.',
                    ),
                    value: prefs.timeZoneEnabled,
                    onChanged: (v) => notifier.updatePreferencePatch(
                      {'timeZoneEnabled': v},
                      (c) => c.copyWith(timeZoneEnabled: v),
                    ),
                  ),
                  if (prefs.timeZoneEnabled) ...[
                    const Divider(height: 1),
                    _ChoiceRow(
                      title: 'Default Time Zone',
                      value: _timezones.contains(timezone) ? timezone : 'UTC',
                      options: {for (final tz in _timezones) tz: tz},
                      onSelected: (tz) => notifier.updateProfile(timezone: tz),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    required this.title,
    required this.value,
    required this.options,
    required this.onSelected,
  });

  final String title;
  final String value;
  final Map<String, String> options;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(options[value] ?? value),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
      onTap: () async {
        final chosen = await showAxesBottomSheet<String>(
          context: context,
          builder: (sheetCtx) => SafeArea(
            child: ListView(
              shrinkWrap: true,
              children: options.entries.map((e) {
                return ListTile(
                  title: Text(e.value),
                  trailing: e.key == value
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => Navigator.of(sheetCtx).pop(e.key),
                );
              }).toList(),
            ),
          ),
        );
        if (chosen != null) onSelected(chosen);
      },
    );
  }
}
