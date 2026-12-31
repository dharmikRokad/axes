import 'package:flutter/material.dart';
import 'package:axes_client/core/widgets/axes_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/core/widgets/axes_state_views.dart';
import 'package:axes_client/core/widgets/cosmic_scaffold.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';
import 'package:axes_client/features/countdowns/presentation/providers/countdowns_provider.dart';
import 'package:axes_client/features/countdowns/presentation/widgets/countdown_card.dart';

/// Displays Countdowns, Birthdays, Anniversaries, and Holidays with category
/// filtering and quick-create type menu.
class CountdownsPage extends ConsumerWidget {
  const CountdownsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilter = ref.watch(countdownTypeFilterProvider);
    final itemsAsync = ref.watch(countdownsProvider);

    return CosmicScaffold(
      pageProgress: 1.65,
      appBar: AppBar(
        leading: AxesShellScope.leadingDrawerButton(context),
        title: const Text('Countdowns'),
      ),
      floatingActionButton: AxesShellScope.showPageFab(context)
          ? FloatingActionButton(
              tooltip: 'Add Countdown',
              onPressed: () => CountdownsPage.showCreateTypePicker(context),
              child: const Icon(Icons.add_rounded),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            _CountdownFilterRow(
              selected: activeFilter,
              onSelect: (t) =>
                  ref.read(countdownTypeFilterProvider.notifier).setFilter(t),
            ),
            Expanded(
              child: itemsAsync.when(
                skipLoadingOnReload: true,
                skipLoadingOnRefresh: true,
                loading: () => const AxesLoadingView(),
                error: (error, _) => AxesErrorView(
                  message: error.toString(),
                  onRetry: () => ref.read(countdownsProvider.notifier).refresh(),
                ),
                data: (items) {
                  if (items.isEmpty) {
                    return AxesEmptyState(
                      icon: Icons.hourglass_bottom_rounded,
                      title: 'No countdowns yet',
                      subtitle:
                          'Track upcoming birthdays, anniversaries, holidays, or days since milestones.',
                      actionLabel: 'Add Countdown',
                      onAction: () =>
                          CountdownsPage.showCreateTypePicker(context),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () =>
                        ref.read(countdownsProvider.notifier).refresh(),
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xxl * 2,
                      ),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => AppSpacing.sm.vBox,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return CountdownCard(
                          countdown: item,
                          onTap: () => context.push(
                            '/countdowns/${item.id}',
                            extra: item,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> showCreateTypePicker(BuildContext context) async {
    final selected = await showAxesBottomSheet<CountdownType>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.hourglass_bottom_rounded),
              title: const Text('Countdown'),
              subtitle: const Text('Track any target date or days since'),
              onTap: () => Navigator.of(ctx).pop(CountdownType.countdown),
            ),
            ListTile(
              leading: const Icon(Icons.cake_outlined),
              title: const Text('Birthday'),
              subtitle: const Text('Yearly recurring with optional age'),
              onTap: () => Navigator.of(ctx).pop(CountdownType.birthday),
            ),
            ListTile(
              leading: const Icon(Icons.favorite_outline_rounded),
              title: const Text('Anniversary'),
              subtitle: const Text('Celebrate annual milestones'),
              onTap: () => Navigator.of(ctx).pop(CountdownType.anniversary),
            ),
            ListTile(
              leading: const Icon(Icons.celebration_outlined),
              title: const Text('Holiday'),
              subtitle: const Text('Vacations, trips, and special days'),
              onTap: () => Navigator.of(ctx).pop(CountdownType.holiday),
            ),
          ],
        ),
      ),
    );
    if (selected != null && context.mounted) {
      context.push('/countdowns/new?type=${selected.name}');
    }
  }
}

class _CountdownFilterRow extends StatelessWidget {
  const _CountdownFilterRow({required this.selected, required this.onSelect});

  final CountdownType? selected;
  final ValueChanged<CountdownType?> onSelect;

  @override
  Widget build(BuildContext context) {
    final options = <(CountdownType?, String)>[
      (null, 'All'),
      (CountdownType.countdown, 'Countdown'),
      (CountdownType.birthday, 'Birthday'),
      (CountdownType.anniversary, 'Anniversary'),
      (CountdownType.holiday, 'Holiday'),
    ];

    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
        itemCount: options.length,
        separatorBuilder: (_, _) => AppSpacing.xs.hBox,
        itemBuilder: (context, index) {
          final (type, label) = options[index];
          return ChoiceChip(
            label: Text(label),
            selected: selected == type,
            onSelected: (_) => onSelect(type),
          );
        },
      ),
    );
  }
}
