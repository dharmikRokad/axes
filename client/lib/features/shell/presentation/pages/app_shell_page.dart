import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/core/widgets/cosmic_backdrop.dart';
import 'package:axes_client/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:axes_client/features/countdowns/presentation/pages/countdowns_page.dart';
import 'package:axes_client/features/events/domain/entities/event_entity.dart';
import 'package:axes_client/features/events/presentation/widgets/quick_create_event_sheet.dart';
import 'package:axes_client/features/lists/presentation/widgets/lists_drawer_panel.dart';
import 'package:axes_client/features/today/presentation/pages/today_page.dart';
import 'package:axes_client/features/today/presentation/providers/today_provider.dart';

/// Adaptive navigation shell rendering a floating pill bar + circular quick-add
/// CTA at the bottom on mobile, and a matching vertical floating pill rail +
/// CTA alongside the collapsible Lists sidebar on tablet/web/desktop.
class AppShellPage extends ConsumerStatefulWidget {
  const AppShellPage({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends ConsumerState<AppShellPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _desktopSidebarOpen = true;

  static const _destinations = <_NavDestination>[
    _NavDestination(
      path: '/today',
      label: 'Today',
      icon: Icons.today_outlined,
      selectedIcon: Icons.today_rounded,
    ),
    _NavDestination(
      path: '/calendar',
      label: 'Calendar',
      icon: Icons.calendar_month_outlined,
      selectedIcon: Icons.calendar_month_rounded,
    ),
    _NavDestination(
      path: '/habits',
      label: 'Habits',
      icon: Icons.repeat_rounded,
      selectedIcon: Icons.repeat_on_rounded,
    ),
    _NavDestination(
      path: '/countdowns',
      label: 'Countdowns',
      icon: Icons.hourglass_bottom_outlined,
      selectedIcon: Icons.hourglass_bottom_rounded,
    ),
    _NavDestination(
      path: '/settings',
      label: 'Settings',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  int _selectedIndexForPath(String path) {
    for (var i = 0; i < _destinations.length; i++) {
      if (path.startsWith(_destinations[i].path)) return i;
    }
    return 0;
  }

  void _navigateToIndex(int index) {
    context.go(_destinations[index].path);
  }

  Future<void> _handleQuickAdd(String path) async {
    if (path.startsWith('/today')) {
      final date = ref.read(todaySelectedDateProvider);
      await TodayPage.showQuickAddSheet(context, date);
      return;
    }
    if (path.startsWith('/calendar')) {
      final focusDate = ref.read(calendarFocusDateProvider);
      await QuickCreateEventSheet.show(
        context,
        initialType: EventType.event,
        initialDate: focusDate,
      );
      return;
    }
    if (path.startsWith('/habits')) {
      await context.push('/habits/new');
      return;
    }
    if (path.startsWith('/countdowns')) {
      await CountdownsPage.showCreateTypePicker(context);
      return;
    }
    if (path.startsWith('/lists/')) {
      final listId = path.substring('/lists/'.length);
      await QuickCreateEventSheet.show(
        context,
        initialListId: listId.isEmpty ? null : listId,
      );
      return;
    }
    await QuickCreateEventSheet.show(context);
  }

  String _quickAddTooltip(String path) {
    if (path.startsWith('/habits')) return 'New Habit';
    if (path.startsWith('/countdowns')) return 'Add Countdown';
    if (path.startsWith('/calendar')) return 'Schedule Event';
    return 'Quick Add';
  }

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final selectedIndex = _selectedIndexForPath(path);
    final isMobile = context.isMobile;

    return AxesShellScope(
      hasDrawer: isMobile,
      hasFloatingNavCta: true,
      hasOuterBackdrop: !isMobile,
      openDrawer: () {
        if (isMobile) {
          _scaffoldKey.currentState?.openDrawer();
        } else {
          setState(() => _desktopSidebarOpen = !_desktopSidebarOpen);
        }
      },
      child: isMobile
          ? _buildMobileShell(context, selectedIndex, path)
          : _buildWideShell(context, selectedIndex, path),
    );
  }

  Widget _buildMobileShell(
    BuildContext context,
    int selectedIndex,
    String path,
  ) {
    final appColors = context.appColors;
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.transparent,
      extendBody: true,
      drawer: Drawer(
        backgroundColor: Colors.transparent,
        child: ClipRRect(
          borderRadius: const BorderRadius.horizontal(
            right: Radius.circular(AppRadius.glass),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: AppSizes.glassBlurSigma,
              sigmaY: AppSizes.glassBlurSigma,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: appColors.glassOverlaySurface,
                border: Border(
                  right: BorderSide(color: appColors.glassHighlight),
                ),
              ),
              child: ListsDrawerPanel(
                onCloseDrawer: () => _scaffoldKey.currentState?.closeDrawer(),
              ),
            ),
          ),
        ),
      ),
      body: widget.child,
      bottomNavigationBar: _FloatingBottomDock(
        destinations: _destinations,
        selectedIndex: selectedIndex,
        quickAddTooltip: _quickAddTooltip(path),
        onSelectDestination: _navigateToIndex,
        onQuickAdd: () => _handleQuickAdd(path),
      ),
    );
  }

  Widget _buildWideShell(
    BuildContext context,
    int selectedIndex,
    String path,
  ) {
    final appColors = context.appColors;
    return CosmicBackdrop(
      ambient: true,
      showOrbitals: true,
      pageProgress: 0.45,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Row(
            children: [
              _FloatingSideDock(
                destinations: _destinations,
                selectedIndex: selectedIndex,
                sidebarOpen: _desktopSidebarOpen,
                quickAddTooltip: _quickAddTooltip(path),
                onToggleSidebar: () =>
                    setState(() => _desktopSidebarOpen = !_desktopSidebarOpen),
                onSelectDestination: _navigateToIndex,
                onQuickAdd: () => _handleQuickAdd(path),
              ),
              AnimatedSize(
                duration: AppDurations.normal,
                curve: Curves.easeOutCubic,
                child: _desktopSidebarOpen
                    ? Padding(
                        padding: const EdgeInsets.only(
                          top: AppSpacing.md,
                          bottom: AppSpacing.md,
                          right: AppSpacing.md,
                        ),
                        child: SizedBox(
                          width: AppSizes.sidebarWidth,
                          child: _WideGlassPane(
                            color: appColors.cardSurface,
                            borderColor: appColors.glassHighlight,
                            child: const ListsDrawerPanel(),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    0,
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.md,
                  ),
                  child: _WideGlassPane(
                    color: appColors.subtleSurface,
                    borderColor: appColors.cardBorder,
                    child: widget.child,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WideGlassPane extends StatelessWidget {
  const _WideGlassPane({
    required this.color,
    required this.borderColor,
    required this.child,
  });

  final Color color;
  final Color borderColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.large);
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppSizes.cardBlurSigma,
          sigmaY: AppSizes.cardBlurSigma,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            borderRadius: radius,
            border: Border.all(color: borderColor),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: child,
          ),
        ),
      ),
    );
  }
}

class _FloatingDockSurface extends StatelessWidget {
  const _FloatingDockSurface({
    required this.child,
    this.height,
  });

  final Widget child;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final radius = BorderRadius.circular(AppRadius.pill);
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: appColors.glassShadow,
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: AppSizes.glassBlurSigma,
            sigmaY: AppSizes.glassBlurSigma,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  appColors.glassOverlaySurface,
                  appColors.cardSurface,
                ],
              ),
              border: Border.all(color: appColors.glassHighlight),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _FloatingBottomDock extends StatelessWidget {
  const _FloatingBottomDock({
    required this.destinations,
    required this.selectedIndex,
    required this.quickAddTooltip,
    required this.onSelectDestination,
    required this.onQuickAdd,
  });

  final List<_NavDestination> destinations;
  final int selectedIndex;
  final String quickAddTooltip;
  final ValueChanged<int> onSelectDestination;
  final VoidCallback onQuickAdd;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.xs,
          AppSpacing.lg,
          AppSpacing.md,
        ),
        child: Row(
          children: [
            Expanded(
              child: _FloatingNavPillBar(
                destinations: destinations,
                selectedIndex: selectedIndex,
                onSelect: onSelectDestination,
              ),
            ),
            AppSpacing.md.hBox,
            _FloatingQuickAddButton(
              tooltip: quickAddTooltip,
              onPressed: onQuickAdd,
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingSideDock extends StatelessWidget {
  const _FloatingSideDock({
    required this.destinations,
    required this.selectedIndex,
    required this.sidebarOpen,
    required this.quickAddTooltip,
    required this.onToggleSidebar,
    required this.onSelectDestination,
    required this.onQuickAdd,
  });

  final List<_NavDestination> destinations;
  final int selectedIndex;
  final bool sidebarOpen;
  final String quickAddTooltip;
  final VoidCallback onToggleSidebar;
  final ValueChanged<int> onSelectDestination;
  final VoidCallback onQuickAdd;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SideCircleButton(
              icon: sidebarOpen
                  ? Icons.menu_open_rounded
                  : Icons.menu_rounded,
              tooltip: sidebarOpen ? 'Collapse Lists' : 'Expand Lists',
              onTap: onToggleSidebar,
            ),
            AppSpacing.sm.vBox,
            _SideCircleButton(
              icon: Icons.add_rounded,
              tooltip: quickAddTooltip,
              backgroundColor: context.color.primary,
              foregroundColor: context.color.onPrimary,
              elevation: 4,
              onTap: onQuickAdd,
            ),
            AppSpacing.lg.vBox,
            for (var i = 0; i < destinations.length; i++) ...[
              _SideCircleButton(
                icon: i == selectedIndex
                    ? destinations[i].selectedIcon
                    : destinations[i].icon,
                tooltip: destinations[i].label,
                isSelected: i == selectedIndex,
                onTap: () => onSelectDestination(i),
              ),
              if (i < destinations.length - 1) AppSpacing.sm.vBox,
            ],
          ],
        ),
      ),
    );
  }
}

class _SideCircleButton extends StatelessWidget {
  const _SideCircleButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.isSelected = false,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool isSelected;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final bg = backgroundColor ??
        (isSelected ? context.color.onSurface : appColors.cardSurface);
    final fg = foregroundColor ??
        (isSelected ? context.color.surface : context.color.onSurfaceVariant);

    return Semantics(
      label: tooltip,
      selected: isSelected,
      button: true,
      child: Tooltip(
        message: tooltip,
        child: ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: AppSizes.cardBlurSigma,
              sigmaY: AppSizes.cardBlurSigma,
            ),
            child: Material(
              color: bg,
              elevation: elevation,
              shadowColor: appColors.glassShadow,
              clipBehavior: Clip.antiAlias,
              shape: CircleBorder(
                side: backgroundColor != null || isSelected
                    ? BorderSide.none
                    : BorderSide(color: appColors.glassHighlight),
              ),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onTap,
                child: SizedBox(
                  width: AppSizes.minTouchTarget,
                  height: AppSizes.minTouchTarget,
                  child: Icon(icon, size: 20, color: fg),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FloatingNavPillBar extends StatelessWidget {
  const _FloatingNavPillBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<_NavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return _FloatingDockSurface(
      height: 60,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxActiveWidth =
              (constraints.maxWidth - (destinations.length - 1) * 38)
                  .clamp(92.0, 148.0);
          return Row(
            children: [
              for (var i = 0; i < destinations.length; i++)
                _NavPillItem(
                  destination: destinations[i],
                  isSelected: i == selectedIndex,
                  maxActiveWidth: maxActiveWidth,
                  onTap: () => onSelect(i),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _NavPillItem extends StatelessWidget {
  const _NavPillItem({
    required this.destination,
    required this.isSelected,
    required this.maxActiveWidth,
    required this.onTap,
  });

  final _NavDestination destination;
  final bool isSelected;
  final double maxActiveWidth;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final child = Semantics(
      label: destination.label,
      selected: isSelected,
      button: true,
      child: Tooltip(
        message: destination.label,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          onTap: onTap,
          child: AnimatedContainer(
            duration: AppDurations.normal,
            curve: Curves.easeOutCubic,
            constraints: BoxConstraints(
              minHeight: AppSizes.minTouchTarget,
              maxWidth: isSelected ? maxActiveWidth : double.infinity,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isSelected ? AppSpacing.md : AppSpacing.xs,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? context.color.primary.withValues(alpha: 0.14)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isSelected ? destination.selectedIcon : destination.icon,
                  size: 20,
                  color: isSelected
                      ? context.color.primary
                      : context.color.onSurfaceVariant,
                ),
                if (isSelected) ...[
                  AppSpacing.xs.hBox,
                  Flexible(
                    child: Text(
                      destination.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.labelLarge?.copyWith(
                        color: context.color.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    return isSelected ? child : Expanded(child: child);
  }
}

class _FloatingQuickAddButton extends StatelessWidget {
  const _FloatingQuickAddButton({
    required this.tooltip,
    required this.onPressed,
  });

  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: tooltip,
      button: true,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: context.color.primary,
          shape: const CircleBorder(),
          elevation: 6,
          shadowColor: context.color.primary.withValues(alpha: 0.36),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              width: 58,
              height: 58,
              child: Icon(
                Icons.add_rounded,
                size: 28,
                color: context.color.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavDestination {
  const _NavDestination({
    required this.path,
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String path;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
