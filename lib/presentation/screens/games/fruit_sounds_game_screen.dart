import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/fruit_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/haptics.dart';
import '../../../data/models/game_result.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/app_providers.dart';
import '../../widgets/fruit_widget.dart';
import '../../widgets/game_scaffold.dart';

class FruitSoundsGameScreen extends ConsumerStatefulWidget {
  const FruitSoundsGameScreen({super.key});

  @override
  ConsumerState<FruitSoundsGameScreen> createState() =>
      _FruitSoundsGameScreenState();
}

class _FruitSoundsGameScreenState
    extends ConsumerState<FruitSoundsGameScreen> {
  bool _autoStory = false;
  Timer? _autoTimer;
  int _autoIndex = 0;
  String? _activeId;
  int _tapCount = 0;
  late final DateTime _startedAt = DateTime.now();
  static const int _exitTapMilestone = 12;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        ref.read(soundProvider).speak(
              AppLocalizations.of(context).t('game.sounds.intro'),
            );
      }
    });
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    ref.read(soundProvider).stopSpeak();
    _maybeRecord(force: true);
    super.dispose();
  }

  void _onTap(FruitData f) {
    Haptics.light();
    setState(() {
      _activeId = f.id;
      _tapCount += 1;
    });
    ref.read(soundProvider).pop();
    ref.read(soundProvider).speak(
          'Ini ${f.nameId}. ${f.descriptionId}',
        );
  }

  void _toggleAuto() {
    setState(() => _autoStory = !_autoStory);
    if (_autoStory) {
      _autoIndex = 0;
      _autoTimer = Timer.periodic(const Duration(seconds: 4), (Timer t) {
        final List<FruitData> all = FruitConstants.all;
        final FruitData f = all[_autoIndex % all.length];
        _onTap(f);
        _autoIndex += 1;
      });
    } else {
      _autoTimer?.cancel();
    }
  }

  Future<void> _maybeRecord({bool force = false}) async {
    if (!force && _tapCount < _exitTapMilestone) return;
    if (_tapCount == 0) return;
    final int stars = _tapCount >= 12
        ? 3
        : _tapCount >= 8
            ? 2
            : _tapCount >= 4
                ? 1
                : 0;
    final GameResult result = GameResult(
      gameId: AppConstants.gameSounds,
      stars: stars,
      score: _tapCount,
      correct: _tapCount,
      total: _tapCount,
      durationSeconds:
          DateTime.now().difference(_startedAt).inSeconds,
      completedAt: DateTime.now(),
    );
    await ref.read(progressServiceProvider).recordResult(result);
    ref.read(adServiceProvider).notifyGameCompleted();
    await ref.read(profilesProvider.notifier).reload();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return GameScaffold(
      title: l.t('game.sounds.title'),
      color: AppColors.modeSound,
      actions: <Widget>[
        GestureDetector(
          onTap: _toggleAuto,
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: _autoStory
                  ? AppColors.modeSound
                  : AppColors.surface,
              borderRadius: AppRadius.all(AppRadius.full),
              border: Border.all(color: AppColors.modeSound, width: 2),
            ),
            child: Text(
              l.t('game.sounds.auto'),
              style: AppTypography.labelMd.copyWith(
                color: _autoStory ? Colors.white : AppColors.modeSound,
              ),
            ),
          ),
        ),
      ],
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.85,
        ),
        itemCount: FruitConstants.all.length,
        itemBuilder: (BuildContext _, int i) {
          final FruitData f = FruitConstants.all[i];
          final bool active = _activeId == f.id;
          return GestureDetector(
            onTap: () => _onTap(f),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: AppRadius.all(AppRadius.xl),
                boxShadow: active
                    ? AppShadows.fruitGlow(f.color)
                    : AppShadows.soft,
                border: Border.all(
                  color: active ? f.color : Colors.transparent,
                  width: 3,
                ),
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  FruitWidget(
                    fruit: f,
                    size: 76,
                    glow: false,
                    wiggle: active,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    f.nameId,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyMd.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
