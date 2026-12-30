import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/theme/app_colors.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/glass_surface.dart';

/// Shared frosted brand header displayed on Login and Register screens.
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
        GlassCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          borderRadius: AppRadius.large,
          child: const Icon(
            Icons.event_available_rounded,
            size: 34,
            color: CosmicColors.headlineStart,
          ),
        ),
        AppSpacing.lg.vBox,
        CosmicGradientText(
          title,
          textAlign: TextAlign.center,
          style: context.text.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
        AppSpacing.xs.vBox,
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: CosmicColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
