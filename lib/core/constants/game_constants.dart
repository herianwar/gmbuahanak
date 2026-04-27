import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_constants.dart';

class GameDescriptor {
  const GameDescriptor({
    required this.id,
    required this.titleId,
    required this.titleEn,
    required this.subtitleId,
    required this.subtitleEn,
    required this.color,
    required this.emoji,
  });

  final String id;
  final String titleId;
  final String titleEn;
  final String subtitleId;
  final String subtitleEn;
  final Color color;
  final String emoji;
}

class GameConstants {
  GameConstants._();

  static const List<GameDescriptor> games = <GameDescriptor>[
    GameDescriptor(
      id: AppConstants.gameGuess,
      titleId: 'Tebak Buah',
      titleEn: 'Guess the Fruit',
      subtitleId: 'Cari nama buahnya',
      subtitleEn: 'Find the fruit name',
      color: AppColors.modeGuess,
      emoji: '🍎',
    ),
    GameDescriptor(
      id: AppConstants.gameColor,
      titleId: 'Cocok Warna',
      titleEn: 'Color Match',
      subtitleId: 'Pasangkan warnanya',
      subtitleEn: 'Match the colors',
      color: AppColors.modeColor,
      emoji: '🎨',
    ),
    GameDescriptor(
      id: AppConstants.gameSounds,
      titleId: 'Suara Buah',
      titleEn: 'Fruit Sounds',
      subtitleId: 'Sentuh untuk dengar',
      subtitleEn: 'Tap to hear',
      color: AppColors.modeSound,
      emoji: '🔊',
    ),
    GameDescriptor(
      id: AppConstants.gamePuzzle,
      titleId: 'Puzzle Buah',
      titleEn: 'Fruit Puzzle',
      subtitleId: 'Susun buahnya',
      subtitleEn: 'Build the fruit',
      color: AppColors.modePuzzle,
      emoji: '🧩',
    ),
    GameDescriptor(
      id: AppConstants.gameBenefits,
      titleId: 'Manfaat Buah',
      titleEn: 'Fruit Benefits',
      subtitleId: 'Pasangkan manfaatnya',
      subtitleEn: 'Match the benefit',
      color: AppColors.modeBenefits,
      emoji: '💚',
    ),
    GameDescriptor(
      id: AppConstants.gameCatch,
      titleId: 'Tangkap Buah',
      titleEn: 'Catch the Fruit',
      subtitleId: 'Tangkap yang benar',
      subtitleEn: 'Catch the right one',
      color: AppColors.modeCatch,
      emoji: '🧺',
    ),
    GameDescriptor(
      id: AppConstants.gameMemory,
      titleId: 'Memory Card',
      titleEn: 'Memory Cards',
      subtitleId: 'Cocokkan kartunya',
      subtitleEn: 'Match the cards',
      color: AppColors.modeMemory,
      emoji: '🃏',
    ),
  ];

  static GameDescriptor byId(String id) => games.firstWhere(
        (GameDescriptor g) => g.id == id,
        orElse: () => games.first,
      );
}
