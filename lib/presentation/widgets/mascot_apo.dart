import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

enum MascotState { idle, wave, jump, cheer, sleep }

/// Custom-painted "Apo si Apel" mascot. Drawn entirely on the canvas so the
/// app needs no PNG/Lottie to ship.
class MascotApo extends StatefulWidget {
  const MascotApo({
    super.key,
    this.size = 160,
    this.state = MascotState.idle,
  });

  final double size;
  final MascotState state;

  @override
  State<MascotApo> createState() => _MascotApoState();
}

class _MascotApoState extends State<MascotApo>
    with TickerProviderStateMixin {
  late final AnimationController _idle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat(reverse: true);
  late final AnimationController _action = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _idle.dispose();
    _action.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[_idle, _action]),
      builder: (BuildContext _, Widget? __) {
        return CustomPaint(
          size: Size.square(widget.size),
          painter: _MascotPainter(
            idle: _idle.value,
            action: _action.value,
            state: widget.state,
          ),
        );
      },
    );
  }
}

class _MascotPainter extends CustomPainter {
  _MascotPainter({
    required this.idle,
    required this.action,
    required this.state,
  });

  final double idle;
  final double action;
  final MascotState state;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final Offset c = Offset(w / 2, h * 0.55);
    final double r = w * 0.40;

    final double yOffset =
        state == MascotState.jump ? -h * 0.10 * (sin(action * pi)).abs() : 0;
    final double bob = sin(idle * 2 * pi) * h * 0.012;

    canvas.translate(0, yOffset + bob);

    // Shadow
    final Paint shadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.18)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(c.dx, h * 0.92 - yOffset),
        width: r * 1.6,
        height: r * 0.35,
      ),
      shadow,
    );

    // Body (apple)
    final Paint body = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.4),
        radius: 0.9,
        colors: <Color>[
          Color.lerp(AppColors.apple, Colors.white, 0.25)!,
          AppColors.apple,
          Color.lerp(AppColors.apple, Colors.black, 0.18)!,
        ],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    canvas.drawCircle(c, r, body);

    // Stem
    final Paint stem = Paint()..color = AppColors.coconut;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(c.dx + r * 0.05, c.dy - r - r * 0.18),
          width: r * 0.18,
          height: r * 0.42,
        ),
        const Radius.circular(6),
      ),
      stem,
    );

    // Leaf
    final Path leaf = Path()
      ..moveTo(c.dx + r * 0.10, c.dy - r - r * 0.14)
      ..quadraticBezierTo(
        c.dx + r * 0.55,
        c.dy - r - r * 0.55,
        c.dx + r * 0.65,
        c.dy - r - r * 0.18,
      )
      ..quadraticBezierTo(
        c.dx + r * 0.40,
        c.dy - r * 1.05,
        c.dx + r * 0.10,
        c.dy - r - r * 0.14,
      );
    canvas.drawPath(leaf, Paint()..color = AppColors.kiwi);

    // Cheeks
    final Paint cheek = Paint()
      ..color = AppColors.primaryLight.withValues(alpha: 0.6);
    canvas.drawCircle(Offset(c.dx - r * 0.45, c.dy + r * 0.15), r * 0.13, cheek);
    canvas.drawCircle(Offset(c.dx + r * 0.45, c.dy + r * 0.15), r * 0.13, cheek);

    // Eyes (with blink)
    final bool blink = idle > 0.92 && idle < 0.98;
    final double eyeR = r * 0.10;
    final Paint eyeWhite = Paint()..color = Colors.white;
    final Paint pupil = Paint()..color = AppColors.textPrimary;
    final Offset eyeL = Offset(c.dx - r * 0.25, c.dy - r * 0.10);
    final Offset eyeR2 = Offset(c.dx + r * 0.25, c.dy - r * 0.10);

    if (blink || state == MascotState.sleep) {
      final Paint line = Paint()
        ..color = AppColors.textPrimary
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke;
      canvas.drawLine(eyeL.translate(-eyeR, 0), eyeL.translate(eyeR, 0), line);
      canvas.drawLine(
          eyeR2.translate(-eyeR, 0), eyeR2.translate(eyeR, 0), line);
    } else {
      canvas.drawCircle(eyeL, eyeR, eyeWhite);
      canvas.drawCircle(eyeR2, eyeR, eyeWhite);
      canvas.drawCircle(
          eyeL.translate(eyeR * 0.20, eyeR * 0.20), eyeR * 0.55, pupil);
      canvas.drawCircle(
          eyeR2.translate(eyeR * 0.20, eyeR * 0.20), eyeR * 0.55, pupil);
      // Sparkle
      final Paint shine = Paint()..color = Colors.white;
      canvas.drawCircle(
          eyeL.translate(eyeR * 0.45, -eyeR * 0.15), eyeR * 0.18, shine);
      canvas.drawCircle(
          eyeR2.translate(eyeR * 0.45, -eyeR * 0.15), eyeR * 0.18, shine);
    }

    // Smile
    final Paint smile = Paint()
      ..color = AppColors.textPrimary
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Rect smileRect = Rect.fromCenter(
      center: Offset(c.dx, c.dy + r * 0.20),
      width: r * 0.55,
      height: state == MascotState.cheer ? r * 0.55 : r * 0.35,
    );
    canvas.drawArc(smileRect, 0.10, pi - 0.20, false, smile);

    // Wave arm if needed
    if (state == MascotState.wave) {
      final double angle = sin(action * 2 * pi) * 0.6;
      final Paint arm = Paint()
        ..color = Color.lerp(AppColors.apple, Colors.black, 0.25)!
        ..strokeWidth = r * 0.16
        ..strokeCap = StrokeCap.round;

      final Offset shoulder = Offset(c.dx + r * 0.92, c.dy - r * 0.10);
      final Offset hand = shoulder +
          Offset(cos(-pi / 4 + angle) * r * 0.55,
              sin(-pi / 4 + angle) * r * 0.55);
      canvas.drawLine(shoulder, hand, arm);
      canvas.drawCircle(hand, r * 0.13, Paint()..color = AppColors.primaryLight);
    }
  }

  @override
  bool shouldRepaint(covariant _MascotPainter old) =>
      old.idle != idle || old.action != action || old.state != state;
}
