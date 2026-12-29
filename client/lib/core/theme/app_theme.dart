import 'package:flutter/material.dart';

import 'package:axes_client/core/theme/app_colors.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Color series options shown in Appearance Settings.
enum ColorSeriesPreset {
  defaultSeries('default', 'Default', Color(0xFF4F6EF7)),
  teal('teal', 'Teal', Color(0xFF38BDF8)),
  turquoise('turquoise', 'Turquoise', Color(0xFF2DD4BF)),
  matcha('matcha', 'Matcha', Color(0xFF84CC16)),
  sunshine('sunshine', 'Sunshine', Color(0xFFF59E0B)),
  peach('peach', 'Peach', Color(0xFFF472B6)),
  lilac('lilac', 'Lilac', Color(0xFFA78BFA)),
  pearl('pearl', 'Pearl', Color(0xFF94A3B8)),
  pebble('pebble', 'Pebble', Color(0xFF64748B)),
  dark('dark', 'Dark', Color(0xFF3B82F6)),
  spring('spring', 'Spring', Color(0xFF4D7C0F)),
  summer('summer', 'Summer', Color(0xFF0284C7)),
  autumn('autumn', 'Autumn', Color(0xFFEA580C)),
  winter('winter', 'Winter', Color(0xFF6366F1));

  const ColorSeriesPreset(this.key, this.label, this.seedColor);

  final String key;
  final String label;
  final Color seedColor;

  static ColorSeriesPreset fromKey(String key) {
    return ColorSeriesPreset.values.firstWhere(
      (preset) => preset.key == key,
      orElse: () => ColorSeriesPreset.defaultSeries,
    );
  }
}

/// Centralized Material 3 theme builder.
abstract final class AppTheme {
  static const Color _lightScaffold = Color(0xFFF6F7FB);
  static const Color _darkScaffold = Color(0xFF0D0E11);

  /// Resolves a persisted [themeModeKey] into Flutter's [ThemeMode].
  static ThemeMode parseThemeMode(String key) {
    return switch (key) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  /// Resolves text scale factor for Display font-size settings.
  static double textScaleForKey(String fontSizeKey) {
    return switch (fontSizeKey) {
      'small' => 0.92,
      'large' => 1.12,
      _ => 1.0,
    };
  }

  /// Builds a light or dark Material 3 [ThemeData] for [colorSeriesKey].
  static ThemeData buildTheme({
    required Brightness brightness,
    required String colorSeriesKey,
  }) {
    final preset = ColorSeriesPreset.fromKey(colorSeriesKey);
    final isDark = brightness == Brightness.dark;
    final appColors = isDark ? AppColors.dark : AppColors.light;

    final baseScheme = ColorScheme.fromSeed(
      seedColor: preset.seedColor,
      brightness: brightness,
    );

    final colorScheme = baseScheme.copyWith(
      primary: preset.seedColor,
      surface: isDark ? appColors.cardSurface : Colors.white,
      surfaceContainerHighest: appColors.subtleSurface,
      outline: appColors.cardBorder,
    );

    final scaffoldColor = isDark ? _darkScaffold : _lightScaffold;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldColor,
      extensions: [appColors],
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldColor,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: appColors.cardSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: appColors.cardBorder),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: appColors.cardSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.large),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: appColors.cardSurface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.large),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: appColors.subtleSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: appColors.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, AppSizes.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.small),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, AppSizes.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.small),
          ),
          side: BorderSide(color: appColors.cardBorder),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: appColors.cardSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.16),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: appColors.cardSurface,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.16),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape: const CircleBorder(),
      ),
      dividerTheme: DividerThemeData(
        color: appColors.cardBorder,
        thickness: 1,
        space: AppSpacing.lg,
      ),
      listTileTheme: ListTileThemeData(
        tileColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
        ),
      ),
    );
  }
}
