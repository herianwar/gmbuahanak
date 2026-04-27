import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/fruit_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/utils/random_utils.dart';
import '../../../core/widgets/bouncy_button.dart';
import '../../../data/models/game_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/app_providers.dart';
import '../../widgets/confetti_overlay.dart';
import '../../widgets/end_game_dialog.dart';
import '../../widgets/fruit_widget.dart';
import '../../widgets/game_scaffold.dart';
import '../../widgets/score_counter.dart';

class GuessFruitGameScreen extends ConsumerStatefulWidget {
  const GuessFruitGameScreen({super.key});

  @override
  ConsumerState<GuessFruitGameScreen> createState() =>
      _GuessFruitGameScreenState();
}

class _GuessFruitGameScreenState
    extends ConsumerState<GuessFruitGameScreen> {
  static const int _totalQuestions = 10;
  String _difficulty = AppConstants.diffEasy;
  int _index = 0;
  int _correct = 0;
  late List<FruitData> _allFruits;
  late FruitData _current;
  late List<FruitData> _options;
  bool _locked = false;
  FruitData? _feedbackPick;

  final ConfettiController _confetti =
      ConfettiController(duration: const Duration(seconds: 1));
  late final DateTime _startedAt = DateTime.now();

  @override
  void initState() {
    super.initState();
    _difficulty = ref.read(settingsProvider).defaultDifficulty;
    _allFruits = List<FruitData>.of(FruitConstants.all);
    _next();
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  int _optionsForDifficulty() {
    switch (_difficulty) {
      case AppConstants.diffMedium:
        return 4;
      case AppConstants.diffHard:
        return 6;
      case AppConstants.diffEasy:
      default:
        return 3;
    }
  }

  void _next() {
    setState(() {
      _locked = false;
      _feedbackPick = null;
      _current = RandomUtils.choice(_allFruits);
      final List<FruitData> distractors = RandomUtils.distinctExcluding(
        _allFruits,
        _current,
        _optionsForDifficulty() - 1,
      );
      _options = <FruitData>[_current, ...distractors]..shuffle();
    });
    _speakQuestion();
  }

  void _speakQuestion() {
    final AppLocalizations l = AppLocalizations.of(context);
    ref.read(soundProvider).speak(l.t('game.guess.q'));
  }

  Future<void> _onPick(FruitData picked) async {
    if (_locked) return;
    setState(() {
      _locked = true;
      _feedbackPick = picked;
    });
    final AppLocalizations l = AppLocalizations.of(context);

    if (picked.id == _current.id) {
      _correct += 1;
      Haptics.success();
      _confetti.play();
      ref.read(soundProvider).correct();
      await ref.read(soundProvider).speak(
            '${l.t('fb.correct')} ${l.t('app.name') == 'BuahCeria' ? 'Ini' : 'This is'} ${picked.nameId}.',
          );
    } else {
      Haptics.medium();
      ref.read(soundProvider).wrong();
      await ref.read(soundProvider).speak(l.t('fb.wrong'));
    }
    await Future<void>.delayed(const Duration(milliseconds: 1300));
    if (!mounted) return;
    if (_index + 1 >= _totalQuestions) {
      _showEnd();
    } else {
      setState(() => _index += 1);
      _next();
    }
  }

  Future<void> _showEnd() async {
    final int stars = _correct >= 9
        ? 3
        : _correct >= 6
            ? 2
            : _correct >= 3
                ? 1
                : 0;
    final GameResult result = GameResult(
      gameId: AppConstants.gameGuess,
      stars: stars,
      score: _correct,
      correct: _correct,
      total: _totalQuestions,
      durationSeconds:
          DateTime.now().difference(_startedAt).inSeconds,
      completedAt: DateTime.now(),
    );
    await ref.read(progressServiceProvider).recordResult(result);
    ref.read(adServiceProvider).notifyGameCompleted();
    await ref.read(profilesProvider.notifier).reload();
    if (!mounted) return;

    final AppLocalizations l = AppLocalizations.of(context);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext _) => EndGameDialog(
        title: l.t('fb.complete'),
        subtitle: l.t('fb.good'),
        stars: stars,
        scoreLabel: '${l.t('common.score')}: $_correct / $_totalQuestions',
        color: AppColors.modeGuess,
        onPlayAgain: () {
          Navigator.of(context).pop();
          setState(() {
            _index = 0;
            _correct = 0;
            _next();
          });
        },
        onHome: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Stack(
      children: <Widget>[
        GameScaffold(
          title: l.t('game.guess.title'),
          color: AppColors.modeGuess,
          actions: <Widget>[
            CircleIconButton(
              icon: Icons.volume_up_rounded,
              onPressed: _speakQuestion,
            ),
          ],
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: <Widget>[
                ProgressDots(current: _index, total: _totalQuestions),
                const SizedBox(height: 18),
                _DifficultyRow(
                  selected: _difficulty,
                  onSelect: (String d) {
                    setState(() {
                      _difficulty = d;
                      _index = 0;
                      _correct = 0;
                      _next();
                    });
                  },
                ),
                const SizedBox(height: 24),
                Text(l.t('game.guess.q'), style: AppTypography.headlineMd),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: AppRadius.all(AppRadius.xl2),
                    boxShadow: AppShadows.medium,
                  ),
                  child: FruitWidget(fruit: _current, size: 180),
                ),
                const SizedBox(height: 28),
                ..._options.map((FruitData o) {
                  Color? feedback;
                  if (_locked) {
                    if (o.id == _current.id) feedback = AppColors.success;
                    if (_feedbackPick?.id == o.id && o.id != _current.id) {
                      feedback = AppColors.error;
                    }
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: BouncyButton(
                      label: o.nameId,
                      expand: true,
                      height: 70,
                      color: feedback ?? AppColors.surface,
                      outlined: feedback == null,
                      textColor: feedback == null
                          ? AppColors.textPrimary
                          : Colors.white,
                      onPressed: _locked ? null : () => _onPick(o),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        Positioned.fill(child: ConfettiOverlay(controller: _confetti)),
      ],
    );
  }
}

class _DifficultyRow extends StatelessWidget {
  const _DifficultyRow({required this.selected, required this.onSelect});
  final String selected;
  final void Function(String) onSelect;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        DifficultyPill(
          label: l.t('diff.easy'),
          selected: selected == AppConstants.diffEasy,
          color: AppColors.modeGuess,
          onTap: () => onSelect(AppConstants.diffEasy),
        ),
        const SizedBox(width: 8),
        DifficultyPill(
          label: l.t('diff.medium'),
          selected: selected == AppConstants.diffMedium,
          color: AppColors.modeGuess,
          onTap: () => onSelect(AppConstants.diffMedium),
        ),
        const SizedBox(width: 8),
        DifficultyPill(
          label: l.t('diff.hard'),
          selected: selected == AppConstants.diffHard,
          color: AppColors.modeGuess,
          onTap: () => onSelect(AppConstants.diffHard),
        ),
      ],
    );
  }
}
