import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Compact themed circular spinner shown inside Event, Task, and Habit check
/// controls while a completion update is syncing with the backend.
class AxesCompletionSpinner extends StatelessWidget {
  const AxesCompletionSpinner({
    super.key,
    this.size = AppSizes.spinnerSm,
    this.color,
    this.strokeWidth = 2,
  });

  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? context.color.primary,
        ),
      ),
    );
  }
}
