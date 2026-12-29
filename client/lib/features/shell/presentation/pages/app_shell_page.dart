import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/features/lists/presentation/widgets/lists_drawer_panel.dart';

/// Adaptive navigation shell rendering Drawer + Bottom NavigationBar on mobile
/// and NavigationRail + collapsible Lists sidebar on tablet/desktop.
class AppShellPage extends StatefulWidget {
  const AppShellPage({super.key, required this.child});

  final Widget child;

  @override
  State<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends State<AppShellPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _desktopSidebarOpen = true;

  static const _destinations = [
    (
      path: '/today',
      label: 'Today',
      icon: Icons.today_outlined,
      selectedIcon: Icons.today_rounded,
    ),
    (
      path: '/calendar',
      label: 'Calendar',
      icon: Icons.calendar_month_outlined,
      selectedIcon: Icons.calendar_month_rounded,
    ),
    (
      path: '/habits',
      label: 'Habits',
      icon: Icons.repeat_rounded,
      selectedIcon: Icons.repeat_on_rounded,
    ),
    (
      path: '/countdowns',
      label: 'Countdowns',
      icon: Icons.hourglass_bottom_outlined,
      selectedIcon: Icons.hourglass_bottom_rounded,
    ),
    (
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

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final selectedIndex = _selectedIndexForPath(path);
    final isMobile = context.isMobile;

    return AxesShellScope(
      hasDrawer: isMobile,
      openDrawer: () {
        if (isMobile) {
          _scaffoldKey.currentState?.openDrawer();
        } else {
          setState(() => _desktopSidebarOpen = !_desktopSidebarOpen);
        }
      },
      child: isMobile
          ? _buildMobileShell(selectedIndex)
          : _buildWideShell(context, selectedIndex),
    );
  }

  Widget _buildMobileShell(int selectedIndex) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: ListsDrawerPanel(
          onCloseDrawer: () => _scaffoldKey.currentState?.closeDrawer(),
        ),
      ),
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: _navigateToIndex,
        destinations: [
          for (final dest in _destinations)
            NavigationDestination(
              icon: Icon(dest.icon),
              selectedIcon: Icon(dest.selectedIcon),
              label: dest.label,
            ),
        ],
      ),
    );
  }

  Widget _buildWideShell(BuildContext context, int selectedIndex) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: _navigateToIndex,
            labelType: NavigationRailLabelType.all,
            leading: IconButton(
              tooltip:
                  _desktopSidebarOpen ? 'Collapse Lists' : 'Expand Lists',
              onPressed: () =>
                  setState(() => _desktopSidebarOpen = !_desktopSidebarOpen),
              icon: Icon(
                _desktopSidebarOpen
                    ? Icons.menu_open_rounded
                    : Icons.menu_rounded,
              ),
            ),
            destinations: [
              for (final dest in _destinations)
                NavigationRailDestination(
                  icon: Icon(dest.icon),
                  selectedIcon: Icon(dest.selectedIcon),
                  label: Text(dest.label),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          AnimatedSize(
            duration: AppDurations.normal,
            curve: Curves.easeOutCubic,
            child: _desktopSidebarOpen
                ? Container(
                    width: AppSizes.sidebarWidth,
                    decoration: BoxDecoration(
                      color: context.appColors.cardSurface,
                      border: Border(
                        right: BorderSide(color: context.appColors.cardBorder),
                      ),
                    ),
                    child: const ListsDrawerPanel(),
                  )
                : const SizedBox.shrink(),
          ),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}
