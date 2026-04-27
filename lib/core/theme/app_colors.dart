import 'package:flutter/material.dart';

/// Brand and semantic colors for BuahCeria.
/// All colors are organized so a designer can re-skin without touching code.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------
  // Primary brand
  // ---------------------------------------------------------------
  static const Color primary = Color(0xFFFF6B9D); // Strawberry pink
  static const Color primaryLight = Color(0xFFFFB3CC);
  static const Color primaryDark = Color(0xFFE84B7E);
  static const Color secondary = Color(0xFFFFC93C); // Banana yellow
  static const Color accent = Color(0xFF6BCB77); // Apple green
  static const Color gradientStart = Color(0xFFFF6B9D);
  static const Color gradientMid = Color(0xFFFFC93C);
  static const Color gradientEnd = Color(0xFF6BCB77);

  // ---------------------------------------------------------------
  // Fruit signature colors
  // ---------------------------------------------------------------
  static const Color apple = Color(0xFFE63946);
  static const Color banana = Color(0xFFFFC93C);
  static const Color orange = Color(0xFFFF9F1C);
  static const Color grape = Color(0xFF8338EC);
  static const Color watermelon = Color(0xFF06D6A0);
  static const Color strawberry = Color(0xFFFF4D6D);
  static const Color mango = Color(0xFFFFB627);
  static const Color pineapple = Color(0xFFF4D35E);
  static const Color blueberry = Color(0xFF4361EE);
  static const Color kiwi = Color(0xFF80B918);
  static const Color avocado = Color(0xFF6A994E);
  static const Color papaya = Color(0xFFFF6B35);
  static const Color dragon = Color(0xFFFF1493);
  static const Color coconut = Color(0xFF8B5A2B);

  // ---------------------------------------------------------------
  // Game mode colors
  // ---------------------------------------------------------------
  static const Color modeGuess = Color(0xFFFF6B9D);
  static const Color modeColor = Color(0xFFFFC93C);
  static const Color modeSound = Color(0xFF6BCB77);
  static const Color modePuzzle = Color(0xFF4D96FF);
  static const Color modeBenefits = Color(0xFFFF9F1C);
  static const Color modeCatch = Color(0xFFC780FA);
  static const Color modeMemory = Color(0xFF06D6A0);

  // ---------------------------------------------------------------
  // Surfaces (light)
  // ---------------------------------------------------------------
  static const Color background = Color(0xFFFFF9F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFFFF4E6);
  static const Color border = Color(0xFFFFE4CC);
  static const Color divider = Color(0xFFFFEFD9);
  static const Color skyTop = Color(0xFFBEE3F8);
  static const Color grassBottom = Color(0xFFC6F6D5);

  // ---------------------------------------------------------------
  // Surfaces (dark / bedtime)
  // ---------------------------------------------------------------
  static const Color backgroundDark = Color(0xFF1A1A2E);
  static const Color surfaceDark = Color(0xFF252540);
  static const Color surfaceVariantDark = Color(0xFF2D2D4D);
  static const Color borderDark = Color(0xFF3D3D5C);
  static const Color dividerDark = Color(0xFF2A2A45);

  // ---------------------------------------------------------------
  // Text
  // ---------------------------------------------------------------
  static const Color textPrimary = Color(0xFF2D1B4E);
  static const Color textSecondary = Color(0xFF6B5B7B);
  static const Color textTertiary = Color(0xFF9B8AAB);
  static const Color textInverse = Color(0xFFFFFFFF);

  static const Color textPrimaryDark = Color(0xFFFFF9F5);
  static const Color textSecondaryDark = Color(0xFFC8B8D8);
  static const Color textTertiaryDark = Color(0xFF8A7C9C);

  // ---------------------------------------------------------------
  // Semantic
  // ---------------------------------------------------------------
  static const Color success = Color(0xFF6BCB77);
  static const Color correct = Color(0xFF06D6A0);
  static const Color warning = Color(0xFFFFB627);
  static const Color error = Color(0xFFFF6B9D);
  static const Color info = Color(0xFF4D96FF);

  // ---------------------------------------------------------------
  // Special
  // ---------------------------------------------------------------
  static const Color gold = Color(0xFFFFD700);
  static const Color starShine = Color(0xFFFFF59D);
  static const Color shimmer = Color(0x60FFFFFF);

  static const List<Color> confetti = <Color>[
    primary,
    secondary,
    accent,
    Color(0xFF4D96FF),
    Color(0xFFC780FA),
    Color(0xFFFF9F1C),
  ];

  // ---------------------------------------------------------------
  // Gradients
  // ---------------------------------------------------------------
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[gradientStart, gradientMid, gradientEnd],
  );

  static const LinearGradient skyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[skyTop, background, grassBottom],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[Color(0xFFFFE082), gold, Color(0xFFFFB300)],
  );

  static LinearGradient gradientFor(Color base) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[
        Color.lerp(base, Colors.white, 0.35) ?? base,
        base,
        Color.lerp(base, Colors.black, 0.18) ?? base,
      ],
    );
  }
}
