import 'package:flutter/material.dart';

/// Exposes drawer-opening capabilities from [AppShellPage] to root pages
/// that define their own nested [Scaffold] and [AppBar].
class AxesShellScope extends InheritedWidget {
  const AxesShellScope({
    super.key,
    required this.hasDrawer,
    required this.openDrawer,
    required super.child,
  });

  final bool hasDrawer;
  final VoidCallback openDrawer;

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

  @override
  bool updateShouldNotify(covariant AxesShellScope oldWidget) =>
      hasDrawer != oldWidget.hasDrawer;
}
