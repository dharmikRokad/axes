import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/theme/app_colors.dart';

/// Full-bleed cosmic backdrop featuring layered organic waves, floating 3D
/// gradient spheres, droplet blobs, and subtle orbital rings.
///
/// Set [ambient] to `true` on content screens so dense tasks, calendar cells,
/// and forms stay crisp while preserving the signature cosmic shapes and glass
/// refraction.
class CosmicBackdrop extends StatelessWidget {
  const CosmicBackdrop({
    super.key,
    required this.child,
    this.pageProgress = 0.0,
    this.showOrbitals = false,
    this.ambient = false,
    this.brightnessOverride,
  });

  final Widget child;
  final double pageProgress;
  final bool showOrbitals;
  final bool ambient;
  final Brightness? brightnessOverride;

  @override
  Widget build(BuildContext context) {
    final brightness = brightnessOverride ?? context.theme.brightness;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CustomPaint(
            painter: _CosmicShapesPainter(
              progress: pageProgress,
              showOrbitals: showOrbitals,
              ambient: ambient,
              isDark: brightness == Brightness.dark,
            ),
            child: const SizedBox.expand(),
          ),
        ),
        child,
      ],
    );
  }
}

class _CosmicShapesPainter extends CustomPainter {
  const _CosmicShapesPainter({
    required this.progress,
    required this.showOrbitals,
    required this.ambient,
    required this.isDark,
  });

  final double progress;
  final bool showOrbitals;
  final bool ambient;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final w = size.width;
    final h = size.height;
    final t = progress.clamp(0.0, 2.0);
    final intensity = ambient ? 0.68 : 1.0;

    _paintSkyGradient(canvas, rect, w, h, t, intensity);
    _paintStarsAndOrbitals(canvas, w, h, t, intensity);
    _paintTopHorizonWaves(canvas, w, h, t, intensity);
    _paintFloatingOrbsAndBlobs(canvas, w, h, t, intensity);
    _paintBottomHills(canvas, w, h, t, intensity);
  }

  void _paintSkyGradient(
    Canvas canvas,
    Rect rect,
    double w,
    double h,
    double t,
    double intensity,
  ) {
    final colors = isDark
        ? const [
            CosmicColors.skyTop,
            CosmicColors.skyMid,
            CosmicColors.horizonRose,
            CosmicColors.horizonPeach,
          ]
        : const [
            CosmicColors.lightSkyTop,
            CosmicColors.lightSkyMid,
            CosmicColors.lightHorizonRose,
            CosmicColors.lightHorizonPeach,
          ];

    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment(-0.3 + 0.15 * t, -1.0),
        end: Alignment(0.4 - 0.15 * t, 1.0),
        colors: colors,
        stops: ambient
            ? const [0.0, 0.48, 0.84, 1.0]
            : const [0.0, 0.42, 0.78, 1.0],
      ).createShader(rect);
    canvas.drawRect(rect, bgPaint);

    // Soft central glow so frosted glass refracts warm twilight highlights.
    final centerGlow = Offset(w * (0.62 - 0.12 * t), h * 0.44);
    final glowRadius = math.max(w, h) * 0.52;
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          CosmicColors.orbVioletGlow.withValues(
            alpha: (isDark ? 0.34 : 0.16) * intensity,
          ),
          (isDark ? CosmicColors.horizonRose : CosmicColors.lightWaveMid)
              .withValues(alpha: (isDark ? 0.16 : 0.18) * intensity),
          Colors.transparent,
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(Rect.fromCircle(center: centerGlow, radius: glowRadius));
    canvas.drawCircle(centerGlow, glowRadius, glowPaint);
  }

  void _paintStarsAndOrbitals(
    Canvas canvas,
    double w,
    double h,
    double t,
    double intensity,
  ) {
    final orbitalEmphasis =
        (showOrbitals ? 1.0 : (1.0 - (t - 1.0).abs()).clamp(0.25, 1.0)) *
            intensity;

    final starColor =
        isDark ? CosmicColors.textPrimary : CosmicColors.orbVioletGlow;
    final starPaint = Paint()..style = PaintingStyle.fill;
    const starPositions = <Offset>[
      Offset(0.14, 0.08),
      Offset(0.28, 0.14),
      Offset(0.43, 0.07),
      Offset(0.61, 0.11),
      Offset(0.76, 0.06),
      Offset(0.87, 0.16),
      Offset(0.19, 0.22),
      Offset(0.54, 0.18),
      Offset(0.82, 0.24),
    ];
    for (var i = 0; i < starPositions.length; i++) {
      final p = starPositions[i];
      final alpha = (0.26 + (i % 3) * 0.14) * orbitalEmphasis;
      starPaint.color = starColor.withValues(alpha: alpha);
      canvas.drawCircle(
        Offset(w * p.dx, h * p.dy),
        i.isEven ? 1.4 : 1.0,
        starPaint,
      );
    }

    final ringCenter = Offset(w * (0.58 - 0.08 * t), h * 0.21);
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    final radii = [w * 0.22, w * 0.34, w * 0.46];
    final ringBaseColor =
        isDark ? CosmicColors.glassBorderLight : CosmicColors.orbVioletGlow;
    for (var i = 0; i < radii.length; i++) {
      ringPaint.color = ringBaseColor.withValues(
        alpha: (0.14 - i * 0.03) * orbitalEmphasis,
      );
      canvas.drawCircle(ringCenter, radii[i], ringPaint);
    }
  }

  void _paintTopHorizonWaves(
    Canvas canvas,
    double w,
    double h,
    double t,
    double intensity,
  ) {
    final shift = (t - 1.0) * w * 0.06;

    final backPath = Path()
      ..moveTo(0, h * 0.28)
      ..cubicTo(
        w * 0.24 + shift,
        h * 0.19,
        w * 0.44 - shift,
        h * 0.34,
        w * 0.72 + shift * 0.5,
        h * 0.24,
      )
      ..cubicTo(
        w * 0.88,
        h * 0.18,
        w * 0.96,
        h * 0.23,
        w,
        h * 0.21,
      )
      ..lineTo(w, h * 0.58)
      ..lineTo(0, h * 0.58)
      ..close();

    final backPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          (isDark ? CosmicColors.waveBackTop : CosmicColors.lightWaveBackTop)
              .withValues(alpha: 0.42 * intensity),
          (isDark
                  ? CosmicColors.waveBackBottom
                  : CosmicColors.lightWaveBackBottom)
              .withValues(alpha: 0.22 * intensity),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, h * 0.18, w, h * 0.42));
    canvas.drawPath(backPath, backPaint);

    final crestOpacity = (1.0 - (t * 0.3)).clamp(0.45, 1.0) * intensity;
    final frontPath = Path()
      ..moveTo(0, h * 0.36)
      ..cubicTo(
        w * 0.18 - shift,
        h * 0.26,
        w * 0.38 + shift,
        h * 0.40,
        w * 0.64,
        h * 0.31,
      )
      ..cubicTo(
        w * 0.82 - shift * 0.6,
        h * 0.25,
        w * 0.92,
        h * 0.32,
        w,
        h * 0.28,
      )
      ..lineTo(w, h * 0.66)
      ..lineTo(0, h * 0.66)
      ..close();

    final frontPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          (isDark ? CosmicColors.waveFrontCrest : CosmicColors.lightWaveCrest)
              .withValues(alpha: 0.72 * crestOpacity),
          (isDark ? CosmicColors.waveFrontMid : CosmicColors.lightWaveMid)
              .withValues(alpha: 0.52 * crestOpacity),
          (isDark ? CosmicColors.waveFrontDeep : CosmicColors.lightWaveDeep)
              .withValues(alpha: 0.18 * crestOpacity),
        ],
        stops: const [0.0, 0.42, 1.0],
      ).createShader(Rect.fromLTWH(0, h * 0.24, w, h * 0.42));
    canvas.drawPath(frontPath, frontPaint);
  }

  void _paintFloatingOrbsAndBlobs(
    Canvas canvas,
    double w,
    double h,
    double t,
    double intensity,
  ) {
    final unit = math.min(w, h);

    final petalFactor = (t - 1.0).clamp(0.0, 1.0);
    if (petalFactor > 0.01) {
      _paintTranslucentOrb(
        canvas,
        center: Offset(w * 0.38, h * 0.28),
        radius: unit * 0.25,
        alpha: 0.45 * petalFactor * intensity,
        colors: isDark
            ? const [
                CosmicColors.orbHighlight,
                CosmicColors.orbMid,
                CosmicColors.waveFrontDeep,
              ]
            : const [
                CosmicColors.textPrimary,
                CosmicColors.lightWaveMid,
                CosmicColors.lightWaveDeep,
              ],
      );
      _paintTranslucentOrb(
        canvas,
        center: Offset(w * 0.66, h * 0.32),
        radius: unit * 0.28,
        alpha: 0.52 * petalFactor * intensity,
        colors: isDark
            ? const [
                CosmicColors.headlineStart,
                CosmicColors.horizonRose,
                CosmicColors.skyMid,
              ]
            : const [
                CosmicColors.textPrimary,
                CosmicColors.lightHorizonRose,
                CosmicColors.lightWaveBackTop,
              ],
      );
    }

    final mainOrbCenter = Offset(
      w * (0.76 - 0.14 * t),
      h * (0.21 + 0.07 * math.sin(t * math.pi * 0.5)),
    );
    final mainOrbRadius = unit * (0.14 - 0.02 * (t - 1.0).clamp(0.0, 1.0));
    _paint3dSphere(
      canvas,
      center: mainOrbCenter,
      radius: mainOrbRadius,
      colors: isDark
          ? [
              CosmicColors.orbHighlight.withValues(alpha: intensity),
              CosmicColors.orbGold.withValues(alpha: intensity),
              CosmicColors.orbMid.withValues(alpha: intensity),
              CosmicColors.orbShadow.withValues(alpha: intensity),
            ]
          : [
              CosmicColors.textPrimary.withValues(alpha: 0.95 * intensity),
              CosmicColors.lightWaveCrest.withValues(alpha: 0.92 * intensity),
              CosmicColors.lightWaveMid.withValues(alpha: 0.85 * intensity),
              CosmicColors.lightWaveDeep.withValues(alpha: 0.75 * intensity),
            ],
      glowColor: (isDark
              ? CosmicColors.orbHighlight
              : CosmicColors.lightWaveMid)
          .withValues(alpha: 0.35 * intensity),
    );

    final leftOrbCenter = Offset(
      w * (0.15 + 0.06 * t),
      h * (0.56 - 0.04 * t),
    );
    _paint3dSphere(
      canvas,
      center: leftOrbCenter,
      radius: unit * 0.075,
      colors: isDark
          ? [
              CosmicColors.headlineEnd.withValues(alpha: intensity),
              CosmicColors.orbVioletGlow.withValues(alpha: intensity),
              CosmicColors.skyTop.withValues(alpha: intensity),
            ]
          : [
              CosmicColors.textPrimary.withValues(alpha: 0.9 * intensity),
              CosmicColors.headlineEnd.withValues(alpha: 0.78 * intensity),
              CosmicColors.lightWaveDeep.withValues(alpha: 0.72 * intensity),
            ],
      glowColor: CosmicColors.orbVioletGlow.withValues(
        alpha: (isDark ? 0.30 : 0.16) * intensity,
      ),
    );

    final blobAlpha = (1.0 - t * 0.45).clamp(0.35, 1.0) * intensity;
    _paintOrganicBlob(
      canvas,
      center: Offset(w * (0.24 + 0.04 * t), h * 0.19),
      radius: unit * 0.055,
      rotation: -0.4 + 0.2 * t,
      alpha: blobAlpha,
    );
    _paintOrganicBlob(
      canvas,
      center: Offset(w * (0.87 - 0.03 * t), h * 0.34),
      radius: unit * 0.065,
      rotation: 0.55 - 0.25 * t,
      alpha: blobAlpha,
    );
  }

  void _paint3dSphere(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required List<Color> colors,
    required Color glowColor,
  }) {
    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: [glowColor, Colors.transparent],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.9));
    canvas.drawCircle(center, radius * 1.9, haloPaint);

    final spherePaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.38, -0.42),
        radius: 1.05,
        colors: colors,
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, spherePaint);
  }

  void _paintTranslucentOrb(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required double alpha,
    required List<Color> colors,
  }) {
    final paint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.35),
        radius: 1.0,
        colors: colors.map((c) => c.withValues(alpha: alpha)).toList(),
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  void _paintOrganicBlob(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required double rotation,
    required double alpha,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);

    final path = Path()
      ..moveTo(0, -radius)
      ..cubicTo(
        radius * 0.95,
        -radius * 0.85,
        radius * 1.15,
        radius * 0.4,
        radius * 0.2,
        radius * 0.95,
      )
      ..cubicTo(
        -radius * 0.65,
        radius * 1.15,
        -radius * 1.1,
        0.15 * radius,
        -radius * 0.55,
        -radius * 0.65,
      )
      ..cubicTo(
        -radius * 0.3,
        -radius * 0.95,
        -radius * 0.1,
        -radius,
        0,
        -radius,
      )
      ..close();

    final blobPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? [
                CosmicColors.orbHighlight.withValues(alpha: 0.92 * alpha),
                CosmicColors.orbMid.withValues(alpha: 0.85 * alpha),
                CosmicColors.orbShadow.withValues(alpha: 0.78 * alpha),
              ]
            : [
                CosmicColors.textPrimary.withValues(alpha: 0.9 * alpha),
                CosmicColors.lightWaveMid.withValues(alpha: 0.82 * alpha),
                CosmicColors.lightWaveDeep.withValues(alpha: 0.72 * alpha),
              ],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: radius));

    canvas.drawPath(path, blobPaint);
    canvas.restore();
  }

  void _paintBottomHills(
    Canvas canvas,
    double w,
    double h,
    double t,
    double intensity,
  ) {
    final shift = (t - 1.0) * w * 0.05;

    final hillBack = Path()
      ..moveTo(0, h * 0.82)
      ..cubicTo(
        w * 0.25 + shift,
        h * 0.74,
        w * 0.55 - shift,
        h * 0.87,
        w,
        h * 0.77,
      )
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final hillBackPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? [
                CosmicColors.horizonPeach.withValues(alpha: 0.38 * intensity),
                CosmicColors.horizonRose.withValues(alpha: 0.55 * intensity),
                CosmicColors.skyMid.withValues(alpha: 0.72 * intensity),
              ]
            : [
                CosmicColors.lightWaveCrest.withValues(alpha: 0.65 * intensity),
                CosmicColors.lightWaveMid.withValues(alpha: 0.42 * intensity),
                CosmicColors.lightSkyMid.withValues(alpha: 0.6 * intensity),
              ],
      ).createShader(Rect.fromLTWH(0, h * 0.74, w, h * 0.26));
    canvas.drawPath(hillBack, hillBackPaint);

    final hillFront = Path()
      ..moveTo(0, h * 0.89)
      ..cubicTo(
        w * 0.32 - shift,
        h * 0.83,
        w * 0.68 + shift,
        h * 0.93,
        w,
        h * 0.85,
      )
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final hillFrontPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? [
                CosmicColors.waveFrontMid.withValues(alpha: 0.42 * intensity),
                CosmicColors.skyMid.withValues(alpha: 0.82 * intensity),
                CosmicColors.skyTop.withValues(alpha: 0.92 * intensity),
              ]
            : [
                CosmicColors.lightWaveMid.withValues(alpha: 0.38 * intensity),
                CosmicColors.lightWaveBackTop.withValues(
                  alpha: 0.45 * intensity,
                ),
                CosmicColors.lightSkyTop.withValues(alpha: 0.85 * intensity),
              ],
      ).createShader(Rect.fromLTWH(0, h * 0.83, w, h * 0.17));
    canvas.drawPath(hillFront, hillFrontPaint);
  }

  @override
  bool shouldRepaint(covariant _CosmicShapesPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.showOrbitals != showOrbitals ||
        oldDelegate.ambient != ambient ||
        oldDelegate.isDark != isDark;
  }
}
