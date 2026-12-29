import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Shared brand header displayed on Login and Register screens.
class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: context.color.primary.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(AppRadius.large),
          ),
          child: Icon(
            Icons.event_available_rounded,
            size: 36,
            color: context.color.primary,
          ),
        ),
        AppSpacing.lg.vBox,
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.text.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        AppSpacing.xs.vBox,
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.color.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
