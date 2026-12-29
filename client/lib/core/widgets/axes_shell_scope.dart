import 'package:flutter/material.dart';

/// Exposes drawer-opening and floating-dock state from [AppShellPage] to root
/// pages that define their own nested [Scaffold] and [AppBar].
class AxesShellScope extends InheritedWidget {
  const AxesShellScope({
    super.key,
    required this.hasDrawer,
    required this.openDrawer,
    this.hasFloatingNavCta = false,
    required super.child,
  });

  final bool hasDrawer;
  final VoidCallback openDrawer;
  final bool hasFloatingNavCta;

  static AxesShellScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AxesShellScope>();
  }

  /// Returns an accessible drawer trigger button when rendered inside a mobile
  /// shell with a drawer; returns `null` on wider layouts or detail routes.
  static Widget? leadingDrawerButton(BuildContext context) {
    final scope = maybeOf(context);
    if (scope == null || !scope.hasDrawer) return null;
    return IconButton(
      tooltip: 'Open lists & navigation',
      onPressed: scope.openDrawer,
      icon: const Icon(Icons.menu_rounded),
    );
  }

  /// Returns `false` when the mobile shell already renders a floating quick-add
  /// CTA next to the bottom dock so child pages avoid duplicate FABs.
  static bool showPageFab(BuildContext context) =>
      !(maybeOf(context)?.hasFloatingNavCta ?? false);

  @override
  bool updateShouldNotify(covariant AxesShellScope oldWidget) =>
      hasDrawer != oldWidget.hasDrawer ||
      hasFloatingNavCta != oldWidget.hasFloatingNavCta;
}
