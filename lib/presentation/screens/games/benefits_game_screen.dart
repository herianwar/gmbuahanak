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
import '../../../data/models/game_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/app_providers.dart';
import '../../widgets/end_game_dialog.dart';
import '../../widgets/fruit_widget.dart';
import '../../widgets/game_scaffold.dart';

class BenefitsGameScreen extends ConsumerStatefulWidget {
  const BenefitsGameScreen({super.key});

  @override
  ConsumerState<BenefitsGameScreen> createState() =>
      _BenefitsGameScreenState();
}

class _BenefitsGameScreenState
    extends ConsumerState<BenefitsGameScreen> {
  static const int _rounds = 4;
  late List<FruitData> _fruits;
  late List<BenefitTag> _tags;
  String? _selectedFruitId;
  final Map<String, BenefitTag> _matched = <String, BenefitTag>{};
  int _wrong = 0;
  late final DateTime _startedAt = DateTime.now();

  @override
  void initState() {
    super.initState();
    _setup();
  }

  void _setup() {
    _matched.clear();
    _wrong = 0;
    _selectedFruitId = null;

    final List<FruitData> pool = List<FruitData>.of(FruitConstants.all);
    pool.shuffle();
    final List<FruitData> chosen = <FruitData>[];
    final Set<BenefitTag> seen = <BenefitTag>{};
    for (final FruitData f in pool) {
      if (seen.contains(f.benefit)) continue;
      chosen.add(f);
      seen.add(f.benefit);
      if (chosen.length == _rounds) break;
    }
    _fruits = chosen;
    _tags = chosen.map((FruitData f) => f.benefit).toList()..shuffle();
  }

  void _onTapBenefit(BenefitTag t) {
    if (_selectedFruitId == null) return;
    final FruitData fruit =
        _fruits.firstWhere((FruitData f) => f.id == _selectedFruitId);
    if (fruit.benefit == t) {
      Haptics.success();
      ref.read(soundProvider).correct();
      ref.read(soundProvider).speak(
            '${fruit.nameId}: ${t.labelId()}. Bagus untuk tubuh!',
          );
      setState(() {
        _matched[fruit.id] = t;
        _selectedFruitId = null;
      });
      if (_matched.length == _fruits.length) _showEnd();
    } else {
      Haptics.medium();
      ref.read(soundProvider).wrong();
      _wrong += 1;
    }
  }

  Future<void> _showEnd() async {
    final int stars = _wrong == 0 ? 3 : _wrong <= 2 ? 2 : 1;
    final GameResult r = GameResult(
      gameId: AppConstants.gameBenefits,
      stars: stars,
      score: _matched.length,
      correct: _matched.length,
      total: _fruits.length,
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
        scoreLabel:
            '${l.t('common.score')}: ${_matched.length} / ${_fruits.length}',
        color: AppColors.modeBenefits,
        onPlayAgain: () {
          Navigator.of(context).pop();
          setState(_setup);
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
    return GameScaffold(
      title: l.t('game.benefits.title'),
      color: AppColors.modeBenefits,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            Text(l.t('game.benefits.intro'),
                style: AppTypography.titleLg, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            Expanded(
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: ListView(
                      children: _fruits.map((FruitData f) {
                        final bool done = _matched.containsKey(f.id);
                        final bool selected =
                            _selectedFruitId == f.id;
                        return Padding(
                          padding:
                              const EdgeInsets.symmetric(vertical: 6),
                          child: GestureDetector(
                            onTap: done
                                ? null
                                : () => setState(
                                    () => _selectedFruitId = f.id),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius:
                                    AppRadius.all(AppRadius.lg),
                                boxShadow: AppShadows.soft,
                                border: Border.all(
                                  color: done
                                      ? AppColors.success
                                      : selected
                                          ? AppColors.modeBenefits
                                          : Colors.transparent,
                                  width: 3,
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  FruitWidget(
                                      fruit: f, size: 56, glow: false),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      f.nameId,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTypography.titleMd,
                                    ),
                                  ),
                                  if (done)
                                    const Icon(Icons.check_circle_rounded,
                                        color: AppColors.success),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ListView(
                      children: _tags.map((BenefitTag t) {
                        final bool used =
                            _matched.values.contains(t);
                        return Padding(
                          padding:
                              const EdgeInsets.symmetric(vertical: 6),
                          child: GestureDetector(
                            onTap: used ? null : () => _onTapBenefit(t),
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 250),
                              opacity: used ? 0.4 : 1,
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  gradient: AppColors.gradientFor(
                                      AppColors.modeBenefits),
                                  borderRadius:
                                      AppRadius.all(AppRadius.lg),
                                  boxShadow: AppShadows.soft,
                                ),
                                child: Row(
                                  children: <Widget>[
                                    Text(t.emoji,
                                        style:
                                            const TextStyle(fontSize: 32)),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        t.labelId(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTypography.labelMd
                                            .copyWith(
                                                color: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
