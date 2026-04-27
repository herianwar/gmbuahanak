import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/fruit_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/utils/random_utils.dart';
import '../../../data/models/game_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/app_providers.dart';
import '../../widgets/end_game_dialog.dart';
import '../../widgets/game_scaffold.dart';
import '../../widgets/score_counter.dart';

class CatchFruitGameScreen extends ConsumerStatefulWidget {
  const CatchFruitGameScreen({super.key});

  @override
  ConsumerState<CatchFruitGameScreen> createState() =>
      _CatchFruitGameScreenState();
}

class _FallingFruit {
  _FallingFruit({
    required this.fruit,
    required this.x,
    required this.y,
    required this.speed,
    required this.golden,
  });
  FruitData fruit;
  double x; // 0..1 normalized
  double y; // 0..1 normalized
  double speed; // y units per second
  bool golden;
}

class _CatchFruitGameScreenState
    extends ConsumerState<CatchFruitGameScreen>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  Duration _lastTick = Duration.zero;

  double _basketX = 0.5;
  int _score = 0;
  int _lives = 3;
  bool _running = true;
  bool _paused = false;

  FruitData _target = FruitConstants.byId('apple');
  Timer? _commandTimer;
  final List<_FallingFruit> _falling = <_FallingFruit>[];
  double _spawnAccum = 0;
  double _level = 1;
  late final DateTime _startedAt = DateTime.now();

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
    _scheduleCommand();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _commandTimer?.cancel();
    super.dispose();
  }

  void _scheduleCommand() {
    _changeTarget();
    _commandTimer = Timer.periodic(const Duration(seconds: 9), (_) {
      _changeTarget();
    });
  }

  void _changeTarget() {
    if (!mounted) return;
    setState(() {
      _target =
          RandomUtils.choice<FruitData>(FruitConstants.all.take(8).toList());
    });
    ref
        .read(soundProvider)
        .speak('Tangkap ${_target.nameId}!');
  }

  void _onTick(Duration elapsed) {
    if (!_running || _paused) {
      _lastTick = elapsed;
      return;
    }
    final double dt =
        ((elapsed - _lastTick).inMilliseconds.clamp(0, 100)) / 1000.0;
    _lastTick = elapsed;

    _spawnAccum += dt;
    final double spawnInterval = max(0.55, 1.4 - _level * 0.06);
    while (_spawnAccum >= spawnInterval) {
      _spawnAccum -= spawnInterval;
      _spawn();
    }

    for (int i = _falling.length - 1; i >= 0; i--) {
      final _FallingFruit f = _falling[i];
      f.y += f.speed * dt;

      if (f.y > 1.0) {
        // missed: a target fruit falling past costs nothing extra
        _falling.removeAt(i);
        continue;
      }

      // catch detection: y close to 0.92, |x - basketX| small
      if (f.y > 0.85 && (f.x - _basketX).abs() < 0.10) {
        _falling.removeAt(i);
        if (f.golden) {
          _score += 5;
          Haptics.success();
          ref.read(soundProvider).ting();
        } else if (f.fruit.id == _target.id) {
          _score += 1;
          Haptics.light();
          ref.read(soundProvider).pop();
        } else {
          _lives -= 1;
          Haptics.medium();
          ref.read(soundProvider).wrong();
          if (_lives <= 0) {
            _gameOver();
            return;
          }
        }
      }
    }

    _level = 1 + _score / 12;
    if (mounted) setState(() {});
  }

  void _spawn() {
    final FruitData fruit = RandomUtils.chance(0.55)
        ? _target
        : RandomUtils.choice<FruitData>(
            FruitConstants.all.take(8).toList());
    _falling.add(_FallingFruit(
      fruit: fruit,
      x: 0.08 + Random().nextDouble() * 0.84,
      y: -0.05,
      speed: 0.30 + _level * 0.05,
      golden: RandomUtils.chance(0.05),
    ));
  }

  Future<void> _gameOver() async {
    _running = false;
    final int stars = _score >= 30
        ? 3
        : _score >= 18
            ? 2
            : _score >= 8
                ? 1
                : 0;
    final GameResult r = GameResult(
      gameId: AppConstants.gameCatch,
      stars: stars,
      score: _score,
      correct: _score,
      total: _score,
      durationSeconds:
          DateTime.now().difference(_startedAt).inSeconds,
      completedAt: DateTime.now(),
    );
    await ref.read(progressServiceProvider).recordResult(r);
    ref.read(adServiceProvider).notifyGameCompleted();
    await ref.read(profilesProvider.notifier).reload();
    if (!mounted) return;
    final AppLocalizations l = AppLocalizations.of(context);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext _) => EndGameDialog(
        title: l.t('fb.complete'),
        stars: stars,
        scoreLabel: '${l.t('common.score')}: $_score',
        color: AppColors.modeCatch,
        onPlayAgain: () {
          Navigator.of(context).pop();
          setState(() {
            _score = 0;
            _lives = 3;
            _running = true;
            _falling.clear();
            _level = 1;
            _changeTarget();
          });
        },
        onHome: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _onTap(double localX, double width) {
    setState(() {
      _basketX = (localX / width).clamp(0.05, 0.95);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return GameScaffold(
      title: l.t('game.catch.title'),
      color: AppColors.modeCatch,
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: 6),
          child: LivesIndicator(lives: _lives),
        ),
        CircleIconButton(
          icon: _paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
          onPressed: () => setState(() => _paused = !_paused),
        ),
      ],
      child: LayoutBuilder(
        builder: (BuildContext _, BoxConstraints c) {
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onPanUpdate: (DragUpdateDetails d) =>
                _onTap(d.localPosition.dx, c.maxWidth),
            onTapDown: (TapDownDetails d) =>
                _onTap(d.localPosition.dx, c.maxWidth),
            child: Stack(
              children: <Widget>[
                Positioned.fill(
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
                Positioned(
                  top: 12,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: AppRadius.all(AppRadius.full),
                        boxShadow: AppShadows.soft,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(_target.emoji,
                              style: const TextStyle(fontSize: 26)),
                          const SizedBox(width: 8),
                          Text(
                            l
                                .t('game.catch.command')
                                .replaceFirst('{fruit}', _target.nameId),
                            style: AppTypography.labelLg,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 70,
                  left: 16,
                  child: ScoreCounter(value: _score),
                ),
                ..._falling.map((_FallingFruit f) => Positioned(
                      left: f.x * c.maxWidth - 28,
                      top: f.y * c.maxHeight,
                      child: AnimatedScale(
                        duration: const Duration(milliseconds: 160),
                        scale: 1,
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: <Color>[
                                Color.lerp(
                                  f.golden
                                      ? AppColors.gold
                                      : f.fruit.color,
                                  Colors.white,
                                  0.4,
                                )!,
                                f.golden
                                    ? AppColors.gold
                                    : f.fruit.color,
                              ],
                            ),
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color:
                                    (f.golden ? AppColors.gold : f.fruit.color)
                                        .withValues(alpha: 0.5),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(f.fruit.emoji,
                              style: const TextStyle(fontSize: 30)),
                        ),
                      ),
                    )),
                Positioned(
                  bottom: 12,
                  left: _basketX * c.maxWidth - 50,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 80),
                    width: 100,
                    height: 76,
                    decoration: BoxDecoration(
                      color: AppColors.coconut,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(48),
                        bottomRight: Radius.circular(48),
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                      boxShadow: AppShadows.medium,
                    ),
                    alignment: Alignment.center,
                    child: const Text('🧺', style: TextStyle(fontSize: 44)),
                  ),
                ),
                if (_paused)
                  Positioned.fill(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                      child: Container(
                        color: Colors.black.withValues(alpha: 0.30),
                        alignment: Alignment.center,
                        child: Text(
                          l.t('common.pause'),
                          style: AppTypography.displayLarge
                              .copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
