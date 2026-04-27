import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Soft animated decorative orbs for backgrounds. Cheap and 60fps.
class BackgroundOrbs extends StatefulWidget {
  const BackgroundOrbs({super.key, this.colors, this.opacity = 0.55});
  final List<Color>? colors;
  final double opacity;

  @override
  State<BackgroundOrbs> createState() => _BackgroundOrbsState();
}

class _BackgroundOrbsState extends State<BackgroundOrbs>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Color> palette = widget.colors ??
        <Color>[
          AppColors.primaryLight,
          AppColors.secondary,
          AppColors.accent,
          AppColors.modePuzzle,
        ];
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (BuildContext context, Widget? _) {
        return CustomPaint(
          size: Size.infinite,
          painter: _OrbsPainter(
            t: _ctrl.value,
            colors: palette,
            opacity: widget.opacity,
          ),
        );
      },
    );
  }
}

class _OrbsPainter extends CustomPainter {
  _OrbsPainter({required this.t, required this.colors, required this.opacity});
  final double t;
  final List<Color> colors;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final Random rng = Random(7);
    final int count = colors.length * 2;
    for (int i = 0; i < count; i++) {
      final double phase = (t + i / count) % 1;
      final double cx = size.width * (rng.nextDouble());
      final double cy = size.height * (rng.nextDouble());
      final double drift = sin(phase * 2 * pi) * 30;
      final double r = size.width * (0.18 + rng.nextDouble() * 0.18);
      final Color base = colors[i % colors.length];
      final Paint p = Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            base.withValues(alpha: opacity * 0.5),
            base.withValues(alpha: 0),
          ],
        ).createShader(
          Rect.fromCircle(center: Offset(cx + drift, cy + drift), radius: r),
        );
      canvas.drawCircle(Offset(cx + drift, cy + drift), r, p);
    }
  }

  @override
  bool shouldRepaint(covariant _OrbsPainter old) => old.t != t;
}
