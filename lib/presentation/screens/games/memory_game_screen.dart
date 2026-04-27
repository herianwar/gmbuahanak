import 'dart:async';
import 'dart:math';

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
import '../../widgets/game_scaffold.dart';

class _MemoryCard {
  _MemoryCard({required this.id, required this.fruit});
  final int id;
  final FruitData fruit;
  bool revealed = false;
  bool matched = false;
}

class MemoryGameScreen extends ConsumerStatefulWidget {
  const MemoryGameScreen({super.key});

  @override
  ConsumerState<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends ConsumerState<MemoryGameScreen> {
  int _rows = 3;
  int _cols = 4; // 12 cards = 6 pairs
  int _moves = 0;
  late List<_MemoryCard> _cards;
  _MemoryCard? _flipped;
  bool _busy = false;
  late final DateTime _startedAt = DateTime.now();

  @override
  void initState() {
    super.initState();
    _setup();
  }

  void _setup() {
    _moves = 0;
    _flipped = null;
    final int pairs = (_rows * _cols) ~/ 2;
    final List<FruitData> chosen =
        RandomUtils.sampleN<FruitData>(FruitConstants.all, pairs);
    final List<_MemoryCard> deck = <_MemoryCard>[];
    int id = 0;
    for (final FruitData f in chosen) {
      deck.add(_MemoryCard(id: id++, fruit: f));
      deck.add(_MemoryCard(id: id++, fruit: f));
    }
    deck.shuffle(Random());
    _cards = deck;
  }

  Future<void> _flip(_MemoryCard c) async {
    if (_busy || c.revealed || c.matched) return;
    Haptics.selection();
    ref.read(soundProvider).cardFlip();
    setState(() => c.revealed = true);

    if (_flipped == null) {
      _flipped = c;
      return;
    }

    _moves += 1;

    if (_flipped!.fruit.id == c.fruit.id && _flipped!.id != c.id) {
      Haptics.success();
      ref.read(soundProvider).pop();
      ref.read(soundProvider).speak('Cocok! ${c.fruit.nameId}');
      setState(() {
        _flipped!.matched = true;
        c.matched = true;
        _flipped = null;
      });
      if (_cards.every((_MemoryCard m) => m.matched)) _showEnd();
    } else {
      _busy = true;
      ref.read(soundProvider).wrong();
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      setState(() {
        _flipped!.revealed = false;
        c.revealed = false;
        _flipped = null;
        _busy = false;
      });
    }
  }

  Future<void> _showEnd() async {
    final int totalPairs = (_rows * _cols) ~/ 2;
    final int stars = _moves <= totalPairs + 2
        ? 3
        : _moves <= totalPairs * 2
            ? 2
            : 1;
    final GameResult r = GameResult(
      gameId: AppConstants.gameMemory,
      stars: stars,
      score: max(0, 100 - _moves),
      correct: totalPairs,
      total: totalPairs,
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
        scoreLabel: 'Selesai dalam $_moves langkah!',
        color: AppColors.modeMemory,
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

  void _setDifficulty(int rows, int cols) {
    setState(() {
      _rows = rows;
      _cols = cols;
      _setup();
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return GameScaffold(
      title: l.t('game.memory.title'),
      color: AppColors.modeMemory,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            Wrap(
              spacing: 8,
              children: <Widget>[
                DifficultyPill(
                    label: '3x4',
                    selected: _rows == 3 && _cols == 4,
                    color: AppColors.modeMemory,
                    onTap: () => _setDifficulty(3, 4)),
                DifficultyPill(
                    label: '4x4',
                    selected: _rows == 4 && _cols == 4,
                    color: AppColors.modeMemory,
                    onTap: () => _setDifficulty(4, 4)),
                DifficultyPill(
                    label: '4x6',
                    selected: _rows == 4 && _cols == 6,
                    color: AppColors.modeMemory,
                    onTap: () => _setDifficulty(4, 6)),
              ],
            ),
            const SizedBox(height: 8),
            Text('Coba: $_moves',
                style: AppTypography.bodyMd.copyWith(
                    color: AppColors.textSecondary)),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: _cols,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: _cards
                    .map((_MemoryCard c) => _CardTile(
                          card: c,
                          onTap: () => _flip(c),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  const _CardTile({required this.card, required this.onTap});
  final _MemoryCard card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool show = card.revealed || card.matched;
    return GestureDetector(
      onTap: card.matched ? null : onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        transitionBuilder: (Widget child, Animation<double> anim) {
          final Animation<double> rotate =
              Tween<double>(begin: pi, end: 0).animate(anim);
          return AnimatedBuilder(
            animation: rotate,
            child: child,
            builder: (BuildContext _, Widget? c) {
              final bool flipped = anim.value < 0.5;
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(rotate.value),
                child: flipped ? const SizedBox.shrink() : c,
              );
            },
          );
        },
        child: show
            ? _CardFace(
                key: ValueKey<String>('face-${card.id}'),
                card: card,
              )
            : _CardBack(key: ValueKey<String>('back-${card.id}')),
      ),
    );
  }
}

class _CardBack extends StatelessWidget {
  const _CardBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[AppColors.accent, AppColors.kiwi],
        ),
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: AppShadows.soft,
      ),
      alignment: Alignment.center,
      child: const Text('🍃', style: TextStyle(fontSize: 36)),
    );
  }
}

class _CardFace extends StatelessWidget {
  const _CardFace({super.key, required this.card});
  final _MemoryCard card;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: card.matched
            ? AppShadows.fruitGlow(card.fruit.color)
            : AppShadows.soft,
        border: Border.all(
          color: card.matched
              ? AppColors.success
              : card.fruit.color.withValues(alpha: 0.4),
          width: 3,
        ),
      ),
      alignment: Alignment.center,
      child: Text(card.fruit.emoji, style: const TextStyle(fontSize: 38)),
    );
  }
}
