import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_badges.dart';
import 'package:axes_client/core/widgets/axes_card.dart';
import 'package:axes_client/features/countdowns/domain/entities/countdown_entity.dart';

/// Presentational card for a Countdown, Anniversary, Birthday, or Holiday.
class CountdownCard extends StatelessWidget {
  const CountdownCard({
    super.key,
    required this.countdown,
    required this.onTap,
  });

  final CountdownEntity countdown;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = AppPaletteSwatches.parseHex(
      countdown.color,
      fallback: context.color.primary,
    );
    final displayDate = countdown.effectiveDate ?? countdown.targetDate;
    final ageSuffix = countdown.showAge && countdown.ageYears != null
        ? ' (${countdown.ageYears} yrs)'
        : '';

    return AxesCard(
      onTap: onTap,
      child: Row(
        children: [
          EntityIconBadge(
            iconKey: countdown.icon,
            colorHex: countdown.color,
            size: AppSizes.iconBadgeMd,
          ),
          AppSpacing.md.hBox,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${countdown.name}$ageSuffix',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                AppSpacing.xxs.vBox,
                Text(
                  '${DateFormat('MMM d, yyyy').format(displayDate)} • ${_typeLabel(countdown.type)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.md.hBox,
          _DeltaBadge(
            daysDelta: countdown.daysDelta,
            label: countdown.label,
            accent: accent,
          ),
        ],
      ),
    );
  }

  String _typeLabel(CountdownType type) {
    return switch (type) {
      CountdownType.countdown => 'Countdown',
      CountdownType.anniversary => 'Anniversary',
      CountdownType.birthday => 'Birthday',
      CountdownType.holiday => 'Holiday',
    };
  }
}

class _DeltaBadge extends StatelessWidget {
  const _DeltaBadge({
    required this.daysDelta,
    required this.label,
    required this.accent,
  });

  final int daysDelta;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final isToday = daysDelta == 0;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isToday ? 'Today' : '$daysDelta',
            style: context.text.titleMedium?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (!isToday)
            Text(
              label,
              style: context.text.labelSmall?.copyWith(
                color: accent,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}
