import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants/fruit_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_durations.dart';

/// Vector-feel fruit illustration using emoji as a visual fallback when
/// real SVG/PNG assets aren't bundled. Shows a soft glow halo + idle
/// wiggle animation for "alive" feel.
class FruitWidget extends StatefulWidget {
  const FruitWidget({
    super.key,
    required this.fruit,
    this.size = 120,
    this.glow = true,
    this.wiggle = true,
    this.label = false,
    this.assetPath,
  });

  final FruitData fruit;
  final double size;
  final bool glow;
  final bool wiggle;
  final bool label;
  final String? assetPath;

  @override
  State<FruitWidget> createState() => _FruitWidgetState();
}

class _FruitWidgetState extends State<FruitWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AnimatedBuilder(
          animation: _ctrl,
          builder: (BuildContext _, Widget? child) {
            final double t = _ctrl.value; // 0..1
            final double angle = widget.wiggle ? sin(t * 2 * pi) * 0.06 : 0;
            final double scale = widget.wiggle ? 1 + sin(t * 2 * pi) * 0.03 : 1;
            return Transform.rotate(
              angle: angle,
              child: Transform.scale(scale: scale, child: child),
            );
          },
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: widget.glow
                ? BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: <Color>[
                        widget.fruit.color.withValues(alpha: 0.30),
                        Colors.transparent,
                      ],
                    ),
                  )
                : null,
            alignment: Alignment.center,
            child: _buildVisual(),
          ),
        ),
        if (widget.label)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              widget.fruit.nameId,
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontWeight: FontWeight.w600,
                fontSize: widget.size * 0.16,
                color: AppColors.textPrimary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildVisual() {
    if (widget.assetPath != null) {
      return Image.asset(
        widget.assetPath!,
        width: widget.size * 0.85,
        height: widget.size * 0.85,
        errorBuilder: (BuildContext _, Object __, StackTrace? ___) =>
            _emojiVisual(),
      );
    }
    return _emojiVisual();
  }

  Widget _emojiVisual() {
    // The emoji acts as a friendly placeholder. The container behind it
    // gets a soft fruit-color glow so the illustration feels integrated
    // even without a custom SVG.
    return AnimatedContainer(
      duration: AppDurations.fast,
      width: widget.size * 0.78,
      height: widget.size * 0.78,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: <Color>[
            Color.lerp(widget.fruit.color, Colors.white, 0.45)!,
            widget.fruit.color,
          ],
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: widget.fruit.color.withValues(alpha: 0.45),
            blurRadius: widget.size * 0.25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        widget.fruit.emoji,
        style: TextStyle(fontSize: widget.size * 0.55),
      ),
    );
  }
}
