import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Standard empty-state display with icon, title, subtitle, and optional CTA.
class AxesEmptyState extends StatelessWidget {
  const AxesEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: AppSizes.iconBadgeMd,
            color: context.color.onSurfaceVariant,
          ),
          AppSpacing.md.vBox,
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          if (subtitle != null) ...[
            AppSpacing.xs.vBox,
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.color.onSurfaceVariant,
              ),
            ),
          ],
          if (actionLabel != null && onAction != null) ...[
            AppSpacing.lg.vBox,
            FilledButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    ).centered();
  }
}

/// Standard error state with retry callback.
class AxesErrorView extends StatelessWidget {
  const AxesErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: AppSizes.iconBadgeMd,
            color: context.color.error,
          ),
          AppSpacing.md.vBox,
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.text.bodyLarge,
          ),
          if (onRetry != null) ...[
            AppSpacing.lg.vBox,
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ],
      ),
    ).centered();
  }
}

/// Standard centered loading indicator.
class AxesLoadingView extends StatelessWidget {
  const AxesLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator().centered();
  }
}
