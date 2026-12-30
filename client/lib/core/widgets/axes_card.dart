import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

class _NestedGlassScope extends InheritedWidget {
  const _NestedGlassScope({required super.child});

  static bool isNested(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_NestedGlassScope>() != null;

  @override
  bool updateShouldNotify(covariant _NestedGlassScope oldWidget) => false;
}

/// Design-system frosted glass card container using centralized Cosmo tokens.
class AxesCard extends StatelessWidget {
  const AxesCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.backgroundColor,
    this.enableBlur,
    this.borderRadius = AppRadius.card,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final bool? enableBlur;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final radius = BorderRadius.circular(borderRadius);
    final shouldBlur = enableBlur ?? !_NestedGlassScope.isNested(context);
    final surfaceTop = backgroundColor ?? colors.cardSurface;
    final surfaceBottom = backgroundColor != null
        ? backgroundColor!.withValues(alpha: (backgroundColor!.a * 0.86).clamp(0.0, 1.0))
        : colors.subtleSurface;

    Widget cardBody = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [surfaceTop, surfaceBottom],
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );

    if (shouldBlur) {
      cardBody = BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppSizes.cardBlurSigma,
          sigmaY: AppSizes.cardBlurSigma,
        ),
        child: cardBody,
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: colors.glassShadow,
            blurRadius: shouldBlur ? 22 : 10,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: CustomPaint(
          foregroundPainter: _AxesGlassBorderPainter(
            borderRadius: borderRadius,
            highlight: colors.glassHighlight,
            softEdge: colors.cardBorder,
          ),
          child: cardBody,
        ),
      ),
    );
  }
}

class _AxesGlassBorderPainter extends CustomPainter {
  const _AxesGlassBorderPainter({
    required this.borderRadius,
    required this.highlight,
    required this.softEdge,
  });

  final double borderRadius;
  final Color highlight;
  final Color softEdge;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(0.5),
      Radius.circular(borderRadius),
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [highlight, softEdge.withValues(alpha: 0.25)],
      ).createShader(rect);
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant _AxesGlassBorderPainter oldDelegate) {
    return oldDelegate.borderRadius != borderRadius ||
        oldDelegate.highlight != highlight ||
        oldDelegate.softEdge != softEdge;
  }
}

/// Reusable frosted glass collapsible section card matching Today and Habits groupings.
class AxesCollapsibleSection extends StatefulWidget {
  const AxesCollapsibleSection({
    super.key,
    required this.title,
    required this.count,
    required this.children,
    this.trailingAction,
    this.initiallyExpanded = true,
  });

  final String title;
  final int count;
  final List<Widget> children;
  final Widget? trailingAction;
  final bool initiallyExpanded;

  @override
  State<AxesCollapsibleSection> createState() => _AxesCollapsibleSectionState();
}

class _AxesCollapsibleSectionState extends State<AxesCollapsibleSection> {
  late bool _expanded = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card);
    return AxesCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: _expanded && widget.children.isNotEmpty
                ? const BorderRadius.vertical(
                    top: Radius.circular(AppRadius.card),
                  )
                : radius,
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (widget.trailingAction != null) widget.trailingAction!,
                Text(
                  '${widget.count}',
                  style: context.text.bodyMedium?.copyWith(
                    color: context.color.onSurfaceVariant,
                  ),
                ).paddingSymmetric(h: AppSpacing.sm),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_down_rounded
                      : Icons.keyboard_arrow_right_rounded,
                  color: context.color.onSurfaceVariant,
                ),
              ],
            ).paddingSymmetric(h: AppSpacing.lg, v: AppSpacing.md),
          ),
          AnimatedSize(
            duration: AppDurations.normal,
            curve: Curves.easeOutCubic,
            child: _expanded && widget.children.isNotEmpty
                ? _NestedGlassScope(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (var i = 0; i < widget.children.length; i++) ...[
                                widget.children[i],
                                if (i < widget.children.length - 1)
                                  AppSpacing.sm.vBox,
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
