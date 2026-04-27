import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Pop-in 1-3 star rating. Animates each star one by one for satisfying
/// reveal at end of a level.
class StarRating extends StatefulWidget {
  const StarRating({
    super.key,
    required this.stars,
    this.size = 56,
    this.animate = true,
  });

  final int stars;
  final double size;
  final bool animate;

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating>
    with TickerProviderStateMixin {
  late final List<AnimationController> _ctrls = List<AnimationController>.generate(
    3,
    (int i) => AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    ),
  );

  @override
  void initState() {
    super.initState();
    if (widget.animate) {
      _runSequence();
    } else {
      for (final AnimationController c in _ctrls) {
        c.value = 1;
      }
    }
  }

  Future<void> _runSequence() async {
    for (int i = 0; i < 3; i++) {
      await Future<void>.delayed(Duration(milliseconds: 250 * i));
      if (!mounted) return;
      _ctrls[i].forward(from: 0);
    }
  }

  @override
  void dispose() {
    for (final AnimationController c in _ctrls) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(3, (int i) {
        final bool earned = i < widget.stars;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0, end: 1).animate(
              CurvedAnimation(
                parent: _ctrls[i],
                curve: Curves.elasticOut,
              ),
            ),
            child: Icon(
              earned ? Icons.star_rounded : Icons.star_outline_rounded,
              size: widget.size,
              color: earned ? AppColors.gold : AppColors.textTertiary,
              shadows: earned
                  ? <Shadow>[
                      const Shadow(
                        color: Color(0x80FFD700),
                        blurRadius: 22,
                        offset: Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
          ),
        );
      }),
    );
  }
}
