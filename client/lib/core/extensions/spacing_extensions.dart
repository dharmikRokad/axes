import 'package:flutter/widgets.dart';

/// Numeric spacing box helpers (`AppSpacing.md.vBox`, `AppSpacing.sm.hBox`).
extension SpacingX on num {
  SizedBox get hBox => SizedBox(width: toDouble());
  SizedBox get vBox => SizedBox(height: toDouble());
}
