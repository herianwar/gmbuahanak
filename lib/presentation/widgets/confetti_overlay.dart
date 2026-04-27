import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({super.key, required this.controller});
  final ConfettiController controller;

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay> {
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConfettiWidget(
          confettiController: widget.controller,
          blastDirectionality: BlastDirectionality.explosive,
          numberOfParticles: 35,
          gravity: 0.18,
          minBlastForce: 8,
          maxBlastForce: 22,
          emissionFrequency: 0.05,
          shouldLoop: false,
          colors: AppColors.confetti,
        ),
      ),
    );
  }
}
