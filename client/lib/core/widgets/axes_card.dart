import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Design-system card container using centralized border and radius tokens.
class AxesCard extends StatelessWidget {
  const AxesCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.backgroundColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(AppRadius.card);
    return Material(
      color: backgroundColor ?? context.appColors.cardSurface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: BorderSide(color: context.appColors.cardBorder),
      ),
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

/// Reusable collapsible section card matching Today and Habits groupings.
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
      backgroundColor: context.appColors.subtleSurface,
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
                ? Column(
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
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
