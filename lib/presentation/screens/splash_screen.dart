import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import '../widgets/background_orbs.dart';
import '../widgets/mascot_apo.dart';
import 'onboarding_screen.dart';
import 'profile_select_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer(const Duration(milliseconds: 2500), _next);
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  void _next() {
    if (!mounted) return;
    final bool onboarded =
        ref.read(storageProvider).getBool(AppConstants.prefsKeyOnboarded) ??
            false;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (BuildContext _) =>
            onboarded ? const ProfileSelectScreen() : const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Scaffold(
      body: Stack(
        children: <Widget>[
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    AppColors.skyTop,
                    AppColors.background,
                    AppColors.grassBottom,
                  ],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: BackgroundOrbs()),
          const Positioned.fill(child: _LazyFruits()),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const MascotApo(size: 200, state: MascotState.wave),
                const SizedBox(height: 24),
                Text(
                  AppConstants.appName,
                  style: AppTypography.displayLarge.copyWith(
                    color: AppColors.primaryDark,
                    fontSize: 56,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l.t('app.tagline'),
                  style: AppTypography.bodyLg.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 30),
                const _BouncingDots(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BouncingDots extends StatefulWidget {
  const _BouncingDots();

  @override
  State<_BouncingDots> createState() => _BouncingDotsState();
}

class _BouncingDotsState extends State<_BouncingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (BuildContext _, Widget? __) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List<Widget>.generate(3, (int i) {
            final double phase = (_ctrl.value + i * 0.18) % 1.0;
            final double y = -10 * (1 - (2 * phase - 1).abs());
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Transform.translate(
                offset: Offset(0, y),
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: AppColors.confetti[i % AppColors.confetti.length],
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

class _LazyFruits extends StatefulWidget {
  const _LazyFruits();

  @override
  State<_LazyFruits> createState() => _LazyFruitsState();
}

class _LazyFruitsState extends State<_LazyFruits>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat();

  static const List<String> _emojis = <String>[
    '🍎', '🍌', '🍊', '🥝', '🍇', '🍉', '🍓', '🥑', '🍍', '🥭'
  ];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (BuildContext _, Widget? __) {
        return CustomPaint(
          painter: _LazyFruitsPainter(t: _ctrl.value, emojis: _emojis),
          size: Size.infinite,
        );
      },
    );
  }
}

class _LazyFruitsPainter extends CustomPainter {
  _LazyFruitsPainter({required this.t, required this.emojis});
  final double t;
  final List<String> emojis;

  @override
  void paint(Canvas canvas, Size size) {
    final Random rng = Random(11);
    for (int i = 0; i < emojis.length; i++) {
      final double phase = (t + i / emojis.length) % 1.0;
      final double x = size.width * rng.nextDouble();
      final double y = size.height * phase;
      final double rotation = sin(phase * 2 * pi) * 0.5;

      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: emojis[i],
          style: const TextStyle(fontSize: 36),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      canvas.save();
      canvas.translate(x, y - tp.height / 2);
      canvas.rotate(rotation);
      tp.paint(canvas, Offset.zero);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _LazyFruitsPainter old) => old.t != t;
}
