import 'package:flutter/material.dart';

/// Displays an app-wide modal bottom sheet mounted on the root [Navigator].
///
/// Using the root navigator ensures sheets always appear above nested shell
/// overlays such as the floating bottom navigation dock on mobile.
Future<T?> showAxesBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool isDismissible = true,
  bool enableDrag = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: isScrollControlled,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    builder: (sheetContext) => SafeArea(
      top: false,
      child: builder(sheetContext),
    ),
  );
}
