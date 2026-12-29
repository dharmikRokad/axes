import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/features/calendar/domain/entities/calendar_feed_entity.dart';

/// 12-month overview grid highlighting active dates; tapping a month opens Month view.
class CalendarYearView extends StatelessWidget {
  const CalendarYearView({
    super.key,
    required this.year,
    required this.feed,
    required this.showCompleted,
    required this.onSelectMonth,
  });

  final int year;
  final CalendarFeedEntity feed;
  final bool showCompleted;
  final ValueChanged<DateTime> onSelectMonth;

  @override
  Widget build(BuildContext context) {
    final activeKeys = _collectActiveKeys();
    final columns = context.isDesktop ? 4 : (context.isTablet ? 3 : 2);

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xxl * 2,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 0.92,
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        final month = index + 1;
        return _MiniMonthCard(
          year: year,
          month: month,
          activeKeys: activeKeys,
          onTap: () => onSelectMonth(DateTime(year, month, 1)),
        );
      },
    );
  }

  Set<String> _collectActiveKeys() {
    final keys = <String>{};
    for (final e in feed.events) {
      if (!showCompleted && e.isCompleted) continue;
      final dt = e.startDateTime;
      if (dt != null) keys.add(dt.dateKey);
    }
    for (final h in feed.habitOccurrences) {
      if (!showCompleted && h.completed) continue;
      keys.add(h.dateKey);
    }
    for (final c in feed.countdownOccurrences) {
      keys.add(c.dateKey);
    }
    return keys;
  }
}

class _MiniMonthCard extends StatelessWidget {
  const _MiniMonthCard({
    required this.year,
    required this.month,
    required this.activeKeys,
    required this.onTap,
  });

  final int year;
  final int month;
  final Set<String> activeKeys;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(year, month, 1);
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final leadingBlanks = first.weekday - 1;
    final today = DateTime.now();

    return AxesCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('MMMM').format(first),
            style: context.text.titleSmall?.copyWith(
              color: month == today.month && year == today.year
                  ? context.color.primary
                  : null,
              fontWeight: FontWeight.w700,
            ),
          ),
          AppSpacing.sm.vBox,
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
              ),
              itemCount: leadingBlanks + daysInMonth,
              itemBuilder: (context, idx) {
                if (idx < leadingBlanks) return const SizedBox.shrink();
                final dayNum = idx - leadingBlanks + 1;
                final day = DateTime(year, month, dayNum);
                final isToday = day.isSameCalendarDay(today);
                final hasItems = activeKeys.contains(day.dateKey);

                return Center(
                  child: Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isToday
                          ? context.color.primary
                          : (hasItems
                              ? context.color.primaryContainer
                              : null),
                    ),
                    child: Text(
                      '$dayNum',
                      style: context.text.labelSmall?.copyWith(
                        fontSize: 10,
                        color: isToday
                            ? context.color.onPrimary
                            : (hasItems
                                ? context.color.onPrimaryContainer
                                : context.color.onSurfaceVariant),
                        fontWeight:
                            isToday || hasItems ? FontWeight.w700 : null,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
