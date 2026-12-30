import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/theme/app_colors.dart';
import 'package:axes_client/core/theme/app_tokens.dart';

/// Frosted glassmorphic surface with backdrop blur, translucent twilight gradient,
/// luminous hairline border, and soft ambient shadow.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
    this.borderRadius = AppRadius.glass,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: CosmicColors.glassShadow,
            blurRadius: 36,
            offset: Offset(0, 18),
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
          child: CustomPaint(
            foregroundPainter: _GlassBorderPainter(borderRadius: borderRadius),
            child: Container(
              padding: padding,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    CosmicColors.glassFillTop,
                    CosmicColors.glassFillBottom,
                  ],
                ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassBorderPainter extends CustomPainter {
  const _GlassBorderPainter({required this.borderRadius});

  final double borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(0.6),
      Radius.circular(borderRadius),
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          CosmicColors.glassBorderLight,
          CosmicColors.glassBorderSoft,
        ],
      ).createShader(rect);
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant _GlassBorderPainter oldDelegate) {
    return oldDelegate.borderRadius != borderRadius;
  }
}

/// Headline text painted with the soft lavender-rose-sky gradient from the cosmic theme.
class CosmicGradientText extends StatelessWidget {
  const CosmicGradientText(
    this.text, {
    super.key,
    required this.style,
    this.textAlign = TextAlign.start,
  });

  final String text;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          CosmicColors.headlineStart,
          CosmicColors.headlineMid,
          CosmicColors.headlineEnd,
        ],
      ).createShader(bounds),
      child: Text(
        text,
        textAlign: textAlign,
        style: style?.copyWith(color: CosmicColors.textPrimary),
      ),
    );
  }
}

/// Luminous frosted pill CTA button matching the glass onboarding and auth design.
class GlassPillButton extends StatelessWidget {
  const GlassPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.uppercase = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool uppercase;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final displayLabel = uppercase ? label.toUpperCase() : label;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        boxShadow: const [
          BoxShadow(
            color: CosmicColors.buttonGlow,
            blurRadius: 20,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Material(
        color: CosmicColors.buttonSurface,
        shape: StadiumBorder(
          side: BorderSide(
            color: CosmicColors.glassBorderLight.withValues(alpha: 0.72),
            width: 1.2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: expand ? double.infinity : AppSizes.pillButtonMinWidth,
              minHeight: AppSizes.minTouchTarget,
            ),
            child: Center(
              widthFactor: expand ? null : 1.0,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl,
                  vertical: AppSpacing.md,
                ),
                child: AnimatedSwitcher(
                  duration: AppDurations.fast,
                  child: isLoading
                      ? const SizedBox(
                          key: ValueKey('loading'),
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: CosmicColors.textPrimary,
                          ),
                        )
                      : Text(
                          displayLabel,
                          key: ValueKey(displayLabel),
                          style: context.text.labelLarge?.copyWith(
                            color: CosmicColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            letterSpacing: uppercase ? 1.1 : 0.3,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Accessible 48x48 frosted circular icon button (e.g. onboarding close/skip).
class GlassIconCircleButton extends StatelessWidget {
  const GlassIconCircleButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      child: Tooltip(
        message: semanticLabel,
        child: Material(
          color: CosmicColors.glassFillBottom,
          shape: const CircleBorder(
            side: BorderSide(color: CosmicColors.glassBorderLight, width: 1.1),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              width: AppSizes.minTouchTarget,
              height: AppSizes.minTouchTarget,
              child: Icon(
                icon,
                size: 20,
                color: CosmicColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Builds a frosted [InputDecoration] designed for dark glass auth cards.
InputDecoration glassInputDecoration({
  required BuildContext context,
  required String labelText,
  required IconData prefixIcon,
  Widget? suffixIcon,
}) {
  final radius = BorderRadius.circular(AppRadius.card);
  return InputDecoration(
    labelText: labelText,
    labelStyle: context.text.bodyMedium?.copyWith(
      color: CosmicColors.textMuted,
    ),
    floatingLabelStyle: context.text.bodySmall?.copyWith(
      color: CosmicColors.headlineStart,
      fontWeight: FontWeight.w600,
    ),
    errorStyle: context.text.bodySmall?.copyWith(
      color: CosmicColors.errorText,
    ),
    prefixIcon: Icon(prefixIcon, color: CosmicColors.headlineStart),
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: CosmicColors.glassInputFill,
    border: OutlineInputBorder(
      borderRadius: radius,
      borderSide: const BorderSide(color: CosmicColors.glassBorderSoft),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: radius,
      borderSide: const BorderSide(color: CosmicColors.glassBorderSoft),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: radius,
      borderSide: const BorderSide(
        color: CosmicColors.headlineStart,
        width: 1.4,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: radius,
      borderSide: const BorderSide(color: CosmicColors.errorText),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: radius,
      borderSide: const BorderSide(
        color: CosmicColors.errorText,
        width: 1.4,
      ),
    ),
  );
}

/// Frosted text form field styled for cosmic glass cards.
class GlassTextFormField extends StatelessWidget {
  const GlassTextFormField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.prefixIcon,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
    this.validator,
  });

  final TextEditingController controller;
  final String labelText;
  final IconData prefixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onFieldSubmitted: onFieldSubmitted,
      style: context.text.bodyLarge?.copyWith(color: CosmicColors.textPrimary),
      cursorColor: CosmicColors.headlineStart,
      decoration: glassInputDecoration(
        context: context,
        labelText: labelText,
        prefixIcon: prefixIcon,
      ),
      validator: validator,
    );
  }
}

/// Frosted password form field with built-in visibility toggle.
class GlassPasswordFormField extends StatefulWidget {
  const GlassPasswordFormField({
    super.key,
    required this.controller,
    required this.labelText,
    this.onFieldSubmitted,
    this.validator,
  });

  final TextEditingController controller;
  final String labelText;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;

  @override
  State<GlassPasswordFormField> createState() => _GlassPasswordFormFieldState();
}

class _GlassPasswordFormFieldState extends State<GlassPasswordFormField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscure,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: widget.onFieldSubmitted,
      style: context.text.bodyLarge?.copyWith(color: CosmicColors.textPrimary),
      cursorColor: CosmicColors.headlineStart,
      decoration: glassInputDecoration(
        context: context,
        labelText: widget.labelText,
        prefixIcon: Icons.lock_outline_rounded,
        suffixIcon: IconButton(
          tooltip: _obscure ? 'Show password' : 'Hide password',
          color: CosmicColors.textMuted,
          onPressed: () => setState(() => _obscure = !_obscure),
          icon: Icon(
            _obscure
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
        ),
      ),
      validator: widget.validator,
    );
  }
}

