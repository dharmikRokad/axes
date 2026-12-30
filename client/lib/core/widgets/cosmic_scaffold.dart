import 'package:flutter/material.dart';

import 'package:axes_client/core/widgets/axes_shell_scope.dart';
import 'package:axes_client/core/widgets/cosmic_backdrop.dart';

/// Wraps a [Scaffold] inside an ambient [CosmicBackdrop] unless an outer shell
/// already provides the cosmic canvas (e.g., wide/desktop [AppShellPage]).
class CosmicScaffold extends StatelessWidget {
  const CosmicScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.pageProgress = 0.35,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final double pageProgress;

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      backgroundColor: Colors.transparent,
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      body: body,
    );

    if (!AxesShellScope.showPageBackdrop(context)) {
      return scaffold;
    }

    return CosmicBackdrop(
      ambient: true,
      showOrbitals: true,
      pageProgress: pageProgress,
      child: scaffold,
    );
  }
}
