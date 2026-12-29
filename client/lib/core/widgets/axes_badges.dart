import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Circular icon badge used by Habits, Countdowns, and Lists.
class EntityIconBadge extends StatelessWidget {
  const EntityIconBadge({
    super.key,
    required this.iconKey,
    required this.colorHex,
    this.size = AppSizes.iconBadgeSm,
  });

  final String iconKey;
  final String colorHex;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tint = AppPaletteSwatches.parseHex(
      colorHex,
      fallback: context.color.primary,
    );
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.16),
        shape: BoxShape.circle,
      ),
      child: Icon(
        AppIconCatalog.resolve(iconKey),
        color: tint,
        size: size * 0.55,
      ),
    );
  }
}

/// Priority indicator flag mapped to semantic colors.
class PriorityFlag extends StatelessWidget {
  const PriorityFlag({
    super.key,
    required this.priority,
    this.size = 18,
  });

  final String priority;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tint = switch (priority) {
      'high' => colors.priorityHigh,
      'medium' => colors.priorityMedium,
      'low' => colors.priorityLow,
      _ => context.color.onSurfaceVariant,
    };
    return Icon(
      priority == 'none' ? Icons.outlined_flag_rounded : Icons.flag_rounded,
      color: tint,
      size: size,
    );
  }
}
