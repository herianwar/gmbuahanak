import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/bouncy_button.dart';
import '../../l10n/app_localizations.dart';
import 'confetti_overlay.dart';
import 'star_rating.dart';

/// Sweet end-of-level reveal: confetti, animated stars, summary, and CTAs.
class EndGameDialog extends StatefulWidget {
  const EndGameDialog({
    super.key,
    required this.title,
    required this.stars,
    required this.scoreLabel,
    required this.onPlayAgain,
    required this.onHome,
    this.color,
    this.subtitle,
  });

  final String title;
  final int stars;
  final String scoreLabel;
  final VoidCallback onPlayAgain;
  final VoidCallback onHome;
  final Color? color;
  final String? subtitle;

  @override
  State<EndGameDialog> createState() => _EndGameDialogState();
}

class _EndGameDialogState extends State<EndGameDialog> {
  late final ConfettiController _confetti =
      ConfettiController(duration: const Duration(seconds: 2));

  @override
  void initState() {
    super.initState();
    _confetti.play();
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Color c = widget.color ?? AppColors.primary;

    return Stack(
      children: <Widget>[
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Material(
              color: AppColors.surface,
              borderRadius: AppRadius.all(AppRadius.xl),
              elevation: 12,
              shadowColor: c.withValues(alpha: 0.4),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: AppTypography.displayMedium.copyWith(color: c),
                    ),
                    if (widget.subtitle != null) ...<Widget>[
                      const SizedBox(height: 8),
                      Text(
                        widget.subtitle!,
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyLg,
                      ),
                    ],
                    const SizedBox(height: 18),
                    StarRating(stars: widget.stars, size: 56),
                    const SizedBox(height: 14),
                    Text(
                      widget.scoreLabel,
                      textAlign: TextAlign.center,
                      style: AppTypography.titleLg,
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: BouncyButton(
                            label: l.t('common.home'),
                            outlined: true,
                            color: c,
                            onPressed: widget.onHome,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: BouncyButton(
                            label: l.t('common.retry'),
                            color: c,
                            onPressed: widget.onPlayAgain,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(child: ConfettiOverlay(controller: _confetti)),
      ],
    );
  }
}
