import 'package:flutter/material.dart';

import 'package:axes_client/core/theme/app_colors.dart';

/// Ergonomic theme accessors on [BuildContext].
extension BuildContextThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get color => theme.colorScheme;
  TextTheme get text => theme.textTheme;
  AppColors get appColors =>
      theme.extension<AppColors>() ??
      (theme.brightness == Brightness.dark ? AppColors.dark : AppColors.light);
}

/// Ergonomic responsive breakpoint & media accessors on [BuildContext].
extension BuildContextMediaX on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  double get width => screenSize.width;
  double get height => screenSize.height;
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;
}
