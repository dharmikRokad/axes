import 'package:flutter/material.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_colors.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/cosmic_backdrop.dart';
import 'package:axes_client/core/widgets/glass_surface.dart';
import 'package:axes_client/features/auth/presentation/widgets/auth_header.dart';

/// Shared glassmorphic auth shell with cosmic twilight backdrop, brand header,
/// frosted card container, and bottom navigation action.
class CosmicAuthShell extends StatelessWidget {
  const CosmicAuthShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.formCard,
    required this.footerLabel,
    required this.onFooterPressed,
    this.pageProgress = 0.25,
  });

  final String title;
  final String subtitle;
  final Widget formCard;
  final String footerLabel;
  final VoidCallback? onFooterPressed;
  final double pageProgress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CosmicColors.skyTop,
      body: CosmicBackdrop(
        pageProgress: pageProgress,
        showOrbitals: true,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl,
                  vertical: AppSpacing.lg,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - AppSpacing.xxl).clamp(
                      0.0,
                      2000.0,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppSizes.authCardMaxWidth,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AuthHeader(title: title, subtitle: subtitle),
                            AppSpacing.xl.vBox,
                            GlassCard(
                              padding: const EdgeInsets.all(AppSpacing.xl),
                              child: formCard,
                            ),
                            AppSpacing.lg.vBox,
                            TextButton(
                              onPressed: onFooterPressed,
                              style: TextButton.styleFrom(
                                foregroundColor: CosmicColors.textSecondary,
                                minimumSize: const Size(
                                  0,
                                  AppSizes.minTouchTarget,
                                ),
                              ),
                              child: Text(footerLabel),
                            ),
                          ],
                        ),
                      ).centered(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
