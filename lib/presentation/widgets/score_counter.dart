import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

/// Smoothly tweening tabular score number.
class ScoreCounter extends StatelessWidget {
  const ScoreCounter({
    super.key,
    required this.value,
    this.prefix = '⭐ ',
    this.color,
  });

  final int value;
  final String prefix;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value.toDouble()),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutExpo,
      builder: (BuildContext _, double v, Widget? __) {
        return Text(
          '$prefix${v.toInt()}',
          style: AppTypography.score.copyWith(
            color: color ?? AppColors.textPrimary,
          ),
        );
      },
    );
  }
}

class LivesIndicator extends StatelessWidget {
  const LivesIndicator({super.key, required this.lives, this.maxLives = 3});
  final int lives;
  final int maxLives;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(maxLives, (int i) {
        final bool active = i < lives;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: AnimatedScale(
            duration: const Duration(milliseconds: 300),
            scale: active ? 1 : 0.7,
            child: Icon(
              Icons.favorite_rounded,
              size: 28,
              color: active
                  ? AppColors.error
                  : AppColors.textTertiary.withValues(alpha: 0.4),
            ),
          ),
        );
      }),
    );
  }
}

class ProgressDots extends StatelessWidget {
  const ProgressDots({
    super.key,
    required this.current,
    required this.total,
  });

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(total, (int i) {
        final bool active = i == current;
        final bool past = i < current;
        final Color c = past
            ? AppColors.success
            : active
                ? AppColors.primary
                : AppColors.textTertiary.withValues(alpha: 0.3);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 28 : 12,
          height: 12,
          decoration: BoxDecoration(
            color: c,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}
