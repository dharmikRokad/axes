import 'package:flutter/material.dart';

/// Centralized spacing tokens.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Centralized border radius tokens.
abstract final class AppRadius {
  static const double xs = 4;
  static const double small = 8;
  static const double card = 16;
  static const double large = 24;
  static const double glass = 28;
  static const double pill = 999;
}

/// Centralized animation duration tokens.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);
  static const Duration tapDebounce = Duration(milliseconds: 450);
  static const Duration backdropDrift = Duration(seconds: 14);
}

/// Centralized layout dimension tokens.
abstract final class AppSizes {
  static const double minTouchTarget = 48;
  static const double sidebarWidth = 280;
  static const double railWidth = 80;
  static const double authCardMaxWidth = 420;
  static const double onboardingCardMaxWidth = 380;
  static const double dialogMaxWidth = 560;
  static const double iconBadgeSm = 36;
  static const double iconBadgeMd = 44;
  static const double glassBlurSigma = 22;
  static const double cardBlurSigma = 14;
  static const double pillButtonMinWidth = 184;
  static const double weekHourHeight = 64;
  static const double dayHourHeight = 76;
  static const double priorityStripWidth = 4;
  static const double spinnerXs = 12;
  static const double spinnerSm = 16;
  static const double spinnerMd = 20;
}

/// Curated swatch colors used by Lists, Habits, and Countdowns.
abstract final class AppPaletteSwatches {
  static const List<String> hexColors = [
    '#4F6EF7',
    '#EF4444',
    '#F97316',
    '#EAB308',
    '#22C55E',
    '#14B8A6',
    '#06B6D4',
    '#3B82F6',
    '#8B5CF6',
    '#EC4899',
    '#64748B',
  ];

  /// Safely parses a hex color string like `#4F6EF7`, falling back cleanly.
  static Color parseHex(String hex, {required Color fallback}) {
    final cleaned = hex.trim().replaceFirst('#', '');
    if (cleaned.length == 6) {
      final parsed = int.tryParse('FF$cleaned', radix: 16);
      if (parsed != null) return Color(parsed);
    } else if (cleaned.length == 8) {
      final parsed = int.tryParse(cleaned, radix: 16);
      if (parsed != null) return Color(parsed);
    }
    return fallback;
  }

  /// Formats a [Color] to `#RRGGBB`.
  static String toHex(Color color) {
    final rgb = color.toARGB32() & 0x00FFFFFF;
    return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }
}

/// Curated icon keys shared across Lists, Habits, and Countdowns.
abstract final class AppIconCatalog {
  static const Map<String, IconData> icons = {
    'inbox': Icons.inbox_rounded,
    'list': Icons.format_list_bulleted_rounded,
    'work': Icons.work_outline_rounded,
    'personal': Icons.home_outlined,
    'shopping': Icons.shopping_bag_outlined,
    'learning': Icons.menu_book_rounded,
    'wishlist': Icons.auto_awesome_rounded,
    'check': Icons.check_rounded,
    'run': Icons.directions_run_rounded,
    'water': Icons.water_drop_outlined,
    'fitness': Icons.fitness_center_rounded,
    'sleep': Icons.bedtime_outlined,
    'meditate': Icons.self_improvement_rounded,
    'code': Icons.code_rounded,
    'hourglass': Icons.hourglass_bottom_rounded,
    'birthday': Icons.cake_outlined,
    'anniversary': Icons.favorite_outline_rounded,
    'holiday': Icons.celebration_outlined,
    'plane': Icons.flight_takeoff_rounded,
  };

  static const List<String> listIcons = [
    'list',
    'work',
    'personal',
    'shopping',
    'learning',
    'wishlist',
    'code',
    'fitness',
  ];

  static const List<String> habitIcons = [
    'check',
    'water',
    'learning',
    'run',
    'fitness',
    'sleep',
    'meditate',
    'code',
  ];

  static const List<String> countdownIcons = [
    'hourglass',
    'birthday',
    'anniversary',
    'holiday',
    'plane',
    'wishlist',
  ];

  static IconData resolve(String key, {IconData fallback = Icons.circle_outlined}) {
    return icons[key] ?? fallback;
  }
}
