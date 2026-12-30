import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/axes_shell_scope.dart';

/// Semantic tone controlling icon and luminous accent border of [AxesSnackBar].
enum AxesSnackBarTone { info, success, error }

/// Floating frosted-glass toast notification replacing plain Material SnackBars.
abstract final class AxesSnackBar {
  /// Displays a floating glassmorphic snackbar above any mobile bottom dock.
  static void show(
    BuildContext context, {
    required String message,
    String? title,
    AxesSnackBarTone tone = AxesSnackBarTone.info,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 3),
  }) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    final scope = AxesShellScope.maybeOf(context);
    final dockOffset =
        (scope?.hasFloatingNavCta ?? false) && context.isMobile ? 84.0 : 16.0;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: duration,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          margin: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            dockOffset,
          ),
          content: _GlassSnackBarCard(
            title: title,
            message: message,
            tone: tone,
            actionLabel: actionLabel,
            onAction: () {
              messenger.hideCurrentSnackBar();
              onAction?.call();
            },
            onDismiss: messenger.hideCurrentSnackBar,
          ),
        ),
      );
  }

  /// Displays a success-toned floating glass snackbar.
  static void success(
    BuildContext context,
    String message, {
    String? title,
  }) {
    show(
      context,
      message: message,
      title: title,
      tone: AxesSnackBarTone.success,
    );
  }

  /// Displays an error-toned floating glass snackbar.
  static void error(
    BuildContext context,
    String message, {
    String? title,
  }) {
    show(
      context,
      message: message,
      title: title,
      tone: AxesSnackBarTone.error,
      duration: const Duration(seconds: 4),
    );
  }
}

class _GlassSnackBarCard extends StatelessWidget {
  const _GlassSnackBarCard({
    required this.message,
    required this.tone,
    required this.onDismiss,
    this.title,
    this.actionLabel,
    this.onAction,
  });

  final String? title;
  final String message;
  final AxesSnackBarTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final accent = switch (tone) {
      AxesSnackBarTone.success => appColors.success,
      AxesSnackBarTone.error => appColors.overdueText,
      AxesSnackBarTone.info => context.color.primary,
    };
    final icon = switch (tone) {
      AxesSnackBarTone.success => Icons.check_circle_rounded,
      AxesSnackBarTone.error => Icons.error_outline_rounded,
      AxesSnackBarTone.info => Icons.auto_awesome_rounded,
    };

    final radius = BorderRadius.circular(AppRadius.large);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: appColors.glassShadow,
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: accent.withValues(alpha: 0.22),
            blurRadius: 22,
            spreadRadius: -4,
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
              border: Border.all(
                color: accent.withValues(alpha: 0.55),
                width: 1.2,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Container(
                    width: AppSizes.iconBadgeSm,
                    height: AppSizes.iconBadgeSm,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: accent.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Icon(icon, size: 18, color: accent),
                  ),
                  AppSpacing.md.hBox,
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (title != null && title!.isNotEmpty)
                          Text(
                            title!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.labelLarge?.copyWith(
                              color: context.color.onSurface,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        Text(
                          message,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodyMedium?.copyWith(
                            color: context.color.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (actionLabel != null && actionLabel!.isNotEmpty) ...[
                    AppSpacing.sm.hBox,
                    TextButton(
                      onPressed: onAction,
                      style: TextButton.styleFrom(
                        foregroundColor: accent,
                        backgroundColor: accent.withValues(alpha: 0.14),
                        shape: const StadiumBorder(),
                      ),
                      child: Text(actionLabel!),
                    ),
                  ],
                  IconButton(
                    tooltip: 'Dismiss',
                    visualDensity: VisualDensity.compact,
                    onPressed: onDismiss,
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: context.color.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
