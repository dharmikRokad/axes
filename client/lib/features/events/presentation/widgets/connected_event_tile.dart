import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:axes_client/core/state/completion_guard_provider.dart';
import 'package:axes_client/core/widgets/axes_snackbar.dart';
import 'package:axes_client/features/auth/domain/entities/user_entity.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/providers/events_provider.dart';
import 'package:axes_client/features/events/presentation/widgets/event_detail_sheet.dart';
import 'package:axes_client/features/events/presentation/widgets/event_tile.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';

/// Connects a dumb [EventTile] to [completionGuardProvider] and
/// [eventActionsProvider] for scoped spinner updates, debouncing, and errors.
class ConnectedEventTile extends StatelessWidget {
  const ConnectedEventTile({
    super.key,
    required this.event,
    required this.prefs,
    this.list,
    this.isOverdue = false,
  });

  final EventEntity event;
  final CalendarListEntity? list;
  final UserPreferencesEntity prefs;
  final bool isOverdue;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final effectiveEvent = ref.watch(
          calendarOptimisticPatchesProvider.select((s) => s.resolveEvent(event)),
        );
        final lockKey = CompletionKeys.event(effectiveEvent);
        final isToggling = ref.watch(
          completionGuardProvider.select((g) => g.isBusy(lockKey)),
        );
        return EventTile(
          event: effectiveEvent,
          list: list,
          showListColor: prefs.showListColor,
          hideNote: prefs.hideNote,
          completedTaskStyle: prefs.completedTaskStyle,
          timeFormat: prefs.timeFormat,
          isOverdue: isOverdue,
          isToggling: isToggling,
          onToggleComplete: () async {
            final failure = await ref
                .read(eventActionsProvider.notifier)
                .toggleComplete(effectiveEvent);
            if (failure != null && context.mounted) {
              AxesSnackBar.error(context, failure.message);
            }
          },
          onTap: () => EventDetailSheet.show(context, event: effectiveEvent),
        );
      },
    );
  }
}
