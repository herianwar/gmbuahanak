import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_durations.dart';
import '../theme/app_radius.dart';
import '../theme/app_typography.dart';
import '../utils/haptics.dart';

/// Kid-friendly button with springy press animation, soft shadow, optional
/// gradient fill and built-in haptic feedback.
class BouncyButton extends StatefulWidget {
  const BouncyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color,
    this.gradient,
    this.textColor,
    this.height = 64,
    this.minWidth = 0,
    this.expand = false,
    this.outlined = false,
    this.borderRadius,
    this.padding,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? color;
  final Gradient? gradient;
  final Color? textColor;
  final double height;
  final double minWidth;
  final bool expand;
  final bool outlined;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final String? semanticLabel;

  @override
  State<BouncyButton> createState() => _BouncyButtonState();
}

class _BouncyButtonState extends State<BouncyButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: AppDurations.micro,
    value: 1,
    lowerBound: 0.92,
    upperBound: 1,
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _down(_) => _ctrl.animateTo(0.92, curve: Curves.easeOut);
  void _up(_) => _ctrl.animateTo(1, curve: Curves.elasticOut);
  void _cancel() => _ctrl.animateTo(1, curve: Curves.elasticOut);

  @override
  Widget build(BuildContext context) {
    final Color base = widget.color ?? AppColors.primary;
    final double radius = widget.borderRadius ?? AppRadius.full;
    final Color tColor = widget.textColor ??
        (widget.outlined ? base : AppColors.textInverse);

    final BoxDecoration deco = widget.outlined
        ? BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: base, width: 4),
          )
        : BoxDecoration(
            gradient: widget.gradient ??
                LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    Color.lerp(base, Colors.white, 0.18) ?? base,
                    base,
                    Color.lerp(base, Colors.black, 0.10) ?? base,
                  ],
                ),
            borderRadius: BorderRadius.circular(radius),
            boxShadow: <BoxShadow>[
              BoxShadow(
                offset: const Offset(0, 8),
                blurRadius: 24,
                color: base.withValues(alpha: 0.45),
              ),
            ],
          );

    return Semantics(
      button: true,
      label: widget.semanticLabel ?? widget.label,
      child: GestureDetector(
        onTapDown: widget.onPressed == null ? null : _down,
        onTapUp: widget.onPressed == null ? null : _up,
        onTapCancel: widget.onPressed == null ? null : _cancel,
        onTap: widget.onPressed == null
            ? null
            : () {
                Haptics.light();
                widget.onPressed!.call();
              },
        child: ScaleTransition(
          scale: _ctrl,
          child: AnimatedOpacity(
            duration: AppDurations.micro,
            opacity: widget.onPressed == null ? 0.5 : 1,
            child: Container(
              height: widget.height,
              constraints: BoxConstraints(
                minWidth: widget.expand ? double.infinity : widget.minWidth,
              ),
              padding: widget.padding ??
                  const EdgeInsets.symmetric(horizontal: 24),
              decoration: deco,
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (widget.icon != null) ...<Widget>[
                    Icon(widget.icon, color: tColor, size: 26),
                    const SizedBox(width: 10),
                  ],
                  Flexible(
                    child: Text(
                      widget.label,
                      style: AppTypography.labelLg.copyWith(
                        color: tColor,
                        fontSize: 18,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
