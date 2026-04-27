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

class ColorMatchGameScreen extends ConsumerStatefulWidget {
  const ColorMatchGameScreen({super.key});

  @override
  ConsumerState<ColorMatchGameScreen> createState() =>
      _ColorMatchGameScreenState();
}

class _ColorMatchGameScreenState
    extends ConsumerState<ColorMatchGameScreen> {
  static const int _pairs = 5;
  late List<FruitData> _fruits;
  late List<Color> _targets;
  final Set<String> _matched = <String>{};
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
    _fruits =
        RandomUtils.sampleN<FruitData>(FruitConstants.all, _pairs);
    _targets = _fruits.map((FruitData f) => f.color).toList()..shuffle();
  }

  void _onMatch(FruitData fruit, Color target) {
    if (fruit.color == target) {
      Haptics.success();
      ref.read(soundProvider).ting();
      ref.read(soundProvider).speak(
            'Ting! ${fruit.nameId} itu warnanya tepat!',
          );
      setState(() => _matched.add(fruit.id));
      if (_matched.length >= _pairs) _showEnd();
    } else {
      Haptics.medium();
      _wrong += 1;
      ref.read(soundProvider).wrong();
    }
  }

  Future<void> _showEnd() async {
    final int stars = _wrong == 0 ? 3 : _wrong <= 2 ? 2 : 1;
    final GameResult result = GameResult(
      gameId: AppConstants.gameColor,
      stars: stars,
      score: _matched.length,
      correct: _matched.length,
      total: _pairs,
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
        stars: stars,
        scoreLabel:
            '${l.t('common.score')}: ${_matched.length} / $_pairs',
        color: AppColors.modeColor,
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
      title: l.t('game.color.title'),
      color: AppColors.modeColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(l.t('game.color.intro'), style: AppTypography.titleLg),
            const SizedBox(height: 8),
            Text(
              '${_matched.length}/$_pairs ${_matched.length >= _pairs ? '🎉' : ''}',
              style: AppTypography.bodyMd
                  .copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: ListView(
                      children: _fruits
                          .where((FruitData f) => !_matched.contains(f.id))
                          .map((FruitData f) => Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 6),
                                child: _DraggableFruit(fruit: f),
                              ))
                          .toList(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ListView(
                      children: _targets
                          .map((Color c) => Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 6),
                                child: _ColorTarget(
                                  color: c,
                                  onAccept: (FruitData f) =>
                                      _onMatch(f, c),
                                ),
                              ))
                          .toList(),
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

class _DraggableFruit extends StatelessWidget {
  const _DraggableFruit({required this.fruit});
  final FruitData fruit;

  @override
  Widget build(BuildContext context) {
    final Widget child = Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: AppShadows.soft,
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: <Widget>[
          FruitWidget(fruit: fruit, size: 56, glow: false, wiggle: false),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              fruit.nameId,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.titleMd,
            ),
          ),
          const Icon(Icons.drag_indicator_rounded,
              color: AppColors.textTertiary),
        ],
      ),
    );
    return Draggable<FruitData>(
      data: fruit,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(width: 180, child: child),
      ),
      childWhenDragging: Opacity(opacity: 0.4, child: child),
      child: child,
    );
  }
}

class _ColorTarget extends StatefulWidget {
  const _ColorTarget({required this.color, required this.onAccept});
  final Color color;
  final void Function(FruitData) onAccept;

  @override
  State<_ColorTarget> createState() => _ColorTargetState();
}

class _ColorTargetState extends State<_ColorTarget> {
  bool _hover = false;

  String _label() {
    final Color c = widget.color;
    if (c == AppColors.banana) return 'Kuning';
    if (c == AppColors.apple) return 'Merah';
    if (c == AppColors.orange) return 'Oranye';
    if (c == AppColors.grape) return 'Ungu';
    if (c == AppColors.watermelon) return 'Hijau';
    if (c == AppColors.strawberry) return 'Merah';
    if (c == AppColors.blueberry) return 'Biru';
    if (c == AppColors.kiwi) return 'Hijau';
    if (c == AppColors.dragon) return 'Pink';
    return 'Warna';
  }

  @override
  Widget build(BuildContext context) {
    return DragTarget<FruitData>(
      onWillAcceptWithDetails: (_) {
        setState(() => _hover = true);
        return true;
      },
      onLeave: (_) => setState(() => _hover = false),
      onAcceptWithDetails: (DragTargetDetails<FruitData> d) {
        setState(() => _hover = false);
        widget.onAccept(d.data);
      },
      builder: (BuildContext _, List<FruitData?> __, List<dynamic> ___) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 78,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: AppRadius.all(AppRadius.lg),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: widget.color.withValues(alpha: _hover ? 0.7 : 0.4),
                blurRadius: _hover ? 28 : 14,
                offset: const Offset(0, 8),
              ),
            ],
            border: Border.all(
              color: _hover ? Colors.white : Colors.transparent,
              width: 3,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            _label(),
            style: AppTypography.labelLg.copyWith(color: Colors.white),
          ),
        );
      },
    );
  }
}
