import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Accessible 48dp touch-target swatch selector for hex colors.
class ColorSwatchGrid extends StatelessWidget {
  const ColorSwatchGrid({
    super.key,
    required this.selectedHex,
    required this.onSelected,
  });

  final String selectedHex;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: AppPaletteSwatches.hexColors.map((hex) {
        final swatch = AppPaletteSwatches.parseHex(
          hex,
          fallback: context.color.primary,
        );
        final isSelected = selectedHex.toUpperCase() == hex.toUpperCase();
        return Semantics(
          label: 'Select color $hex',
          selected: isSelected,
          button: true,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => onSelected(hex),
            child: SizedBox(
              width: AppSizes.minTouchTarget,
              height: AppSizes.minTouchTarget,
              child: Center(
                child: AnimatedContainer(
                  duration: AppDurations.fast,
                  width: AppSizes.iconBadgeSm,
                  height: AppSizes.iconBadgeSm,
                  decoration: BoxDecoration(
                    color: swatch,
                    shape: BoxShape.circle,
                    border: isSelected
                        ? Border.all(color: context.color.onSurface, width: 2.5)
                        : null,
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: ColorScheme.fromSeed(
                            seedColor: swatch,
                            brightness:
                                ThemeData.estimateBrightnessForColor(swatch),
                          ).onPrimary,
                        )
                      : null,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Accessible 48dp touch-target icon selector grid.
class IconPickerGrid extends StatelessWidget {
  const IconPickerGrid({
    super.key,
    required this.iconKeys,
    required this.selectedKey,
    required this.accentHex,
    required this.onSelected,
  });

  final List<String> iconKeys;
  final String selectedKey;
  final String accentHex;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final accent = AppPaletteSwatches.parseHex(
      accentHex,
      fallback: context.color.primary,
    );
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: iconKeys.map((key) {
        final isSelected = selectedKey == key;
        return Semantics(
          label: 'Select $key icon',
          selected: isSelected,
          button: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.small),
            onTap: () => onSelected(key),
            child: AnimatedContainer(
              duration: AppDurations.fast,
              width: AppSizes.minTouchTarget,
              height: AppSizes.minTouchTarget,
              decoration: BoxDecoration(
                color: isSelected
                    ? accent.withValues(alpha: 0.2)
                    : context.appColors.subtleSurface,
                borderRadius: BorderRadius.circular(AppRadius.small),
                border: Border.all(
                  color: isSelected ? accent : context.appColors.cardBorder,
                ),
              ),
              child: Icon(
                AppIconCatalog.resolve(key),
                color: isSelected ? accent : context.color.onSurfaceVariant,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Accessible rounded date-picker row used inside editor cards.
class AxesDateRow extends StatelessWidget {
  const AxesDateRow({
    super.key,
    required this.label,
    required this.date,
    required this.onTap,
  });

  final String label;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final formatted = DateFormat('MMM d, yyyy').format(date);
    return Semantics(
      label: '$label: $formatted',
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.small),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(
                Icons.event_outlined,
                size: 20,
                color: context.color.onSurfaceVariant,
              ),
              AppSpacing.md.hBox,
              Expanded(
                child: Text(label, style: context.text.bodyLarge),
              ),
              Text(
                formatted,
                style: context.text.bodyMedium?.copyWith(
                  color: context.color.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              AppSpacing.xs.hBox,
              Icon(
                Icons.chevron_right_rounded,
                color: context.color.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens a Material time picker forced into 24-hour (`00:00`–`23:59`) mode.
Future<TimeOfDay?> showAxesTimePicker(
  BuildContext context, {
  required TimeOfDay initialTime,
}) {
  return showTimePicker(
    context: context,
    initialTime: initialTime,
    builder: (pickerContext, child) => MediaQuery(
      data: MediaQuery.of(pickerContext).copyWith(
        alwaysUse24HourFormat: true,
      ),
      child: child ?? const SizedBox.shrink(),
    ),
  );
}

/// Formats a [TimeOfDay] in strict 24-hour `HH:mm` notation.
String formatTime24Hour(TimeOfDay time) {
  final h = time.hour.toString().padLeft(2, '0');
  final m = time.minute.toString().padLeft(2, '0');
  return '$h:$m';
}
