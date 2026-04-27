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

/// Tile-style puzzle. The fruit is split into N×N square tiles. Tiles start
/// shuffled in a tray below; the player drags each tile into the correct
/// outlined slot. A magnetic snap helps younger kids land tiles.
class PuzzleGameScreen extends ConsumerStatefulWidget {
  const PuzzleGameScreen({super.key});

  @override
  ConsumerState<PuzzleGameScreen> createState() => _PuzzleGameScreenState();
}

class _PuzzleGameScreenState extends ConsumerState<PuzzleGameScreen> {
  int _pieces = 4; // 2 / 4 / 6
  late FruitData _fruit;
  late List<int> _trayOrder;
  final Set<int> _placed = <int>{};
  late final DateTime _startedAt = DateTime.now();
  int _moves = 0;

  @override
  void initState() {
    super.initState();
    _newPuzzle();
  }

  void _newPuzzle() {
    _fruit = RandomUtils.choice(FruitConstants.all);
    _trayOrder = List<int>.generate(_pieces, (int i) => i)..shuffle();
    _placed.clear();
    _moves = 0;
  }

  Future<void> _showEnd() async {
    final int stars = _moves <= _pieces + 1
        ? 3
        : _moves <= _pieces * 2
            ? 2
            : 1;
    final GameResult r = GameResult(
      gameId: AppConstants.gamePuzzle,
      stars: stars,
      score: _pieces,
      correct: _pieces,
      total: _pieces,
      durationSeconds:
          DateTime.now().difference(_startedAt).inSeconds,
      completedAt: DateTime.now(),
    );
    await ref.read(progressServiceProvider).recordResult(r);
    ref.read(adServiceProvider).notifyGameCompleted();
    await ref.read(profilesProvider.notifier).reload();
    if (!mounted) return;
    final AppLocalizations l = AppLocalizations.of(context);
    ref.read(soundProvider).speak(
          'Wow! Kamu berhasil menyusun ${_fruit.nameId}!',
        );
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext _) => EndGameDialog(
        title: l.t('fb.complete'),
        subtitle: '${_fruit.nameId}!',
        stars: stars,
        scoreLabel:
            '${l.t('common.score')}: ${_pieces} / ${_pieces} (${_moves} langkah)',
        color: AppColors.modePuzzle,
        onPlayAgain: () {
          Navigator.of(context).pop();
          setState(_newPuzzle);
        },
        onHome: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _onAccept(int slot, int piece) {
    _moves += 1;
    if (slot == piece) {
      Haptics.success();
      ref.read(soundProvider).pop();
      setState(() {
        _placed.add(piece);
        _trayOrder.remove(piece);
      });
      if (_placed.length == _pieces) _showEnd();
    } else {
      Haptics.medium();
      ref.read(soundProvider).wrong();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return GameScaffold(
      title: '${l.t('game.puzzle.title')}: ${_fruit.nameId}',
      color: AppColors.modePuzzle,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            _DifficultyRow(
              selected: _pieces,
              onSelect: (int n) => setState(() {
                _pieces = n;
                _newPuzzle();
              }),
            ),
            const SizedBox(height: 12),
            Expanded(
              flex: 4,
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: _PuzzleBoard(
                    fruit: _fruit,
                    pieces: _pieces,
                    placed: _placed,
                    onAccept: _onAccept,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              flex: 2,
              child: _PieceTray(
                fruit: _fruit,
                pieces: _pieces,
                tray: _trayOrder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DifficultyRow extends StatelessWidget {
  const _DifficultyRow({required this.selected, required this.onSelect});
  final int selected;
  final void Function(int) onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (final int n in <int>[2, 4, 6])
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: GestureDetector(
              onTap: () => onSelect(n),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: n == selected
                      ? AppColors.modePuzzle
                      : AppColors.surface,
                  borderRadius: AppRadius.all(AppRadius.full),
                  border: Border.all(color: AppColors.modePuzzle, width: 2),
                ),
                child: Text(
                  '$n',
                  style: AppTypography.labelLg.copyWith(
                    color: n == selected
                        ? Colors.white
                        : AppColors.modePuzzle,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PuzzleBoard extends StatelessWidget {
  const _PuzzleBoard({
    required this.fruit,
    required this.pieces,
    required this.placed,
    required this.onAccept,
  });

  final FruitData fruit;
  final int pieces;
  final Set<int> placed;
  final void Function(int slot, int piece) onAccept;

  /// Maps `pieces` to (rows, cols).
  (int, int) _layout() {
    switch (pieces) {
      case 2:
        return (1, 2);
      case 4:
        return (2, 2);
      case 6:
        return (2, 3);
      default:
        return (2, 2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (int rows, int cols) = _layout();
    final bool complete = placed.length >= pieces;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.xl),
        boxShadow: AppShadows.medium,
        border: Border.all(
          color: AppColors.modePuzzle.withValues(alpha: 0.4),
          width: 3,
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: complete
          ? _CompletedFruit(fruit: fruit)
          : LayoutBuilder(
              builder: (BuildContext _, BoxConstraints c) {
                final double w = c.maxWidth;
                final double h = c.maxHeight;
                final double cellW = w / cols;
                final double cellH = h / rows;
                return Stack(
                  children: <Widget>[
                    Positioned.fill(
                      child: GridView.count(
                        crossAxisCount: cols,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        children: List<Widget>.generate(rows * cols, (int i) {
                          return Container(
                            margin: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.modePuzzle
                                    .withValues(alpha: 0.4),
                                width: 2,
                                style: BorderStyle.solid,
                              ),
                              borderRadius: AppRadius.all(AppRadius.sm),
                              color: AppColors.surfaceVariant,
                            ),
                          );
                        }),
                      ),
                    ),
                    ...List<Widget>.generate(rows * cols, (int i) {
                      final int row = i ~/ cols;
                      final int col = i % cols;
                      final bool filled = placed.contains(i);
                      return Positioned(
                        left: col * cellW,
                        top: row * cellH,
                        width: cellW,
                        height: cellH,
                        child: DragTarget<int>(
                          onAcceptWithDetails:
                              (DragTargetDetails<int> d) =>
                                  onAccept(i, d.data),
                          builder: (BuildContext _, List<int?> __,
                              List<dynamic> ___) {
                            if (filled) {
                              return _PieceTile(
                                fruit: fruit,
                                pieceIndex: i,
                                rows: rows,
                                cols: cols,
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
    );
  }
}

class _PieceTray extends StatelessWidget {
  const _PieceTray({
    required this.fruit,
    required this.pieces,
    required this.tray,
  });

  final FruitData fruit;
  final int pieces;
  final List<int> tray;

  @override
  Widget build(BuildContext context) {
    int rows = 1, cols = pieces;
    if (pieces == 4) {
      rows = 1;
      cols = 4;
    } else if (pieces == 6) {
      rows = 1;
      cols = 6;
    }
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.all(AppRadius.lg),
        boxShadow: AppShadows.soft,
      ),
      padding: const EdgeInsets.all(10),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 10,
        children: tray
            .map((int i) => Draggable<int>(
                  data: i,
                  feedback: Material(
                    color: Colors.transparent,
                    child: SizedBox(
                      width: 88,
                      height: 88,
                      child: _PieceTile(
                          fruit: fruit,
                          pieceIndex: i,
                          rows: _rowsFor(pieces),
                          cols: _colsFor(pieces)),
                    ),
                  ),
                  childWhenDragging:
                      Opacity(opacity: 0.3, child: _smallPiece(i)),
                  child: _smallPiece(i),
                ))
            .toList(),
      ),
    );
  }

  Widget _smallPiece(int i) => SizedBox(
        width: 80,
        height: 80,
        child: _PieceTile(
          fruit: fruit,
          pieceIndex: i,
          rows: _rowsFor(pieces),
          cols: _colsFor(pieces),
        ),
      );

  int _rowsFor(int p) {
    switch (p) {
      case 2:
        return 1;
      case 6:
        return 2;
      default:
        return 2;
    }
  }

  int _colsFor(int p) {
    switch (p) {
      case 2:
        return 2;
      case 6:
        return 3;
      default:
        return 2;
    }
  }
}

/// Renders one piece of the fruit using a clipped emoji visual. Displays a
/// rotated tile when the piece is in the tray.
class _PieceTile extends StatelessWidget {
  const _PieceTile({
    required this.fruit,
    required this.pieceIndex,
    required this.rows,
    required this.cols,
  });

  final FruitData fruit;
  final int pieceIndex;
  final int rows;
  final int cols;

  @override
  Widget build(BuildContext context) {
    final int row = pieceIndex ~/ cols;
    final int col = pieceIndex % cols;
    return ClipRRect(
      borderRadius: AppRadius.all(AppRadius.sm),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(
            color: fruit.color.withValues(alpha: 0.6),
            width: 2,
          ),
          borderRadius: AppRadius.all(AppRadius.sm),
        ),
        child: LayoutBuilder(
          builder: (BuildContext _, BoxConstraints c) {
            final double size = max(c.maxWidth, c.maxHeight) * cols;
            return ClipRect(
              child: OverflowBox(
                alignment: Alignment(
                  cols > 1 ? -1 + 2 * col / (cols - 1) : 0,
                  rows > 1 ? -1 + 2 * row / (rows - 1) : 0,
                ),
                maxWidth: size,
                maxHeight: size,
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: <Color>[
                        Color.lerp(fruit.color, Colors.white, 0.5)!,
                        fruit.color,
                      ],
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    fruit.emoji,
                    style: TextStyle(fontSize: size * 0.6),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CompletedFruit extends StatefulWidget {
  const _CompletedFruit({required this.fruit});
  final FruitData fruit;

  @override
  State<_CompletedFruit> createState() => _CompletedFruitState();
}

class _CompletedFruitState extends State<_CompletedFruit>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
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
        return Transform.rotate(
          angle: _ctrl.value * 2 * pi,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: <Color>[
                  Color.lerp(widget.fruit.color, Colors.white, 0.3)!,
                  widget.fruit.color,
                ],
              ),
              boxShadow: AppShadows.fruitGlow(widget.fruit.color),
            ),
            alignment: Alignment.center,
            child: Text(widget.fruit.emoji,
                style: const TextStyle(fontSize: 140)),
          ),
        );
      },
    );
  }
}
