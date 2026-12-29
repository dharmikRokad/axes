import 'package:flutter/material.dart';

/// Semantic brand and status colors exposed via `Theme.of(context).extension<AppColors>()`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.cardSurface,
    required this.cardBorder,
    required this.subtleSurface,
    required this.success,
    required this.warning,
    required this.priorityHigh,
    required this.priorityMedium,
    required this.priorityLow,
    required this.streakAccent,
    required this.completedText,
    required this.overdueText,
  });

  final Color cardSurface;
  final Color cardBorder;
  final Color subtleSurface;
  final Color success;
  final Color warning;
  final Color priorityHigh;
  final Color priorityMedium;
  final Color priorityLow;
  final Color streakAccent;
  final Color completedText;
  final Color overdueText;

  static const AppColors light = AppColors(
    cardSurface: Color(0xFFFFFFFF),
    cardBorder: Color(0xFFE2E8F0),
    subtleSurface: Color(0xFFF1F5F9),
    success: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    priorityHigh: Color(0xFFDC2626),
    priorityMedium: Color(0xFFF59E0B),
    priorityLow: Color(0xFF2563EB),
    streakAccent: Color(0xFFF97316),
    completedText: Color(0xFF94A3B8),
    overdueText: Color(0xFFDC2626),
  );

  static const AppColors dark = AppColors(
    cardSurface: Color(0xFF18191D),
    cardBorder: Color(0xFF272930),
    subtleSurface: Color(0xFF22242A),
    success: Color(0xFF4ADE80),
    warning: Color(0xFFFBBF24),
    priorityHigh: Color(0xFFEF4444),
    priorityMedium: Color(0xFFF59E0B),
    priorityLow: Color(0xFF60A5FA),
    streakAccent: Color(0xFFFB923C),
    completedText: Color(0xFF64748B),
    overdueText: Color(0xFFF87171),
  );

  @override
  AppColors copyWith({
    Color? cardSurface,
    Color? cardBorder,
    Color? subtleSurface,
    Color? success,
    Color? warning,
    Color? priorityHigh,
    Color? priorityMedium,
    Color? priorityLow,
    Color? streakAccent,
    Color? completedText,
    Color? overdueText,
  }) {
    return AppColors(
      cardSurface: cardSurface ?? this.cardSurface,
      cardBorder: cardBorder ?? this.cardBorder,
      subtleSurface: subtleSurface ?? this.subtleSurface,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      priorityHigh: priorityHigh ?? this.priorityHigh,
      priorityMedium: priorityMedium ?? this.priorityMedium,
      priorityLow: priorityLow ?? this.priorityLow,
      streakAccent: streakAccent ?? this.streakAccent,
      completedText: completedText ?? this.completedText,
      overdueText: overdueText ?? this.overdueText,
    );
  }

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      subtleSurface: Color.lerp(subtleSurface, other.subtleSurface, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      priorityHigh: Color.lerp(priorityHigh, other.priorityHigh, t)!,
      priorityMedium: Color.lerp(priorityMedium, other.priorityMedium, t)!,
      priorityLow: Color.lerp(priorityLow, other.priorityLow, t)!,
      streakAccent: Color.lerp(streakAccent, other.streakAccent, t)!,
      completedText: Color.lerp(completedText, other.completedText, t)!,
      overdueText: Color.lerp(overdueText, other.overdueText, t)!,
    );
  }
}
