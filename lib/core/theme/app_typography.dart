import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static TextStyle _fredoka({
    required double size,
    FontWeight weight = FontWeight.w600,
    double letterSpacing = 0,
    Color color = AppColors.textPrimary,
    double height = 1.2,
  }) =>
      GoogleFonts.fredoka(
        fontSize: size,
        fontWeight: weight,
        letterSpacing: letterSpacing,
        color: color,
        height: height,
      );

  static TextStyle _nunito({
    required double size,
    FontWeight weight = FontWeight.w600,
    double letterSpacing = 0,
    Color color = AppColors.textPrimary,
    double height = 1.5,
  }) =>
      GoogleFonts.nunito(
        fontSize: size,
        fontWeight: weight,
        letterSpacing: letterSpacing,
        color: color,
        height: height,
      );

  // Display
  static TextStyle get displayLarge =>
      _fredoka(size: 44, weight: FontWeight.w700, letterSpacing: -1.0);
  static TextStyle get displayMedium =>
      _fredoka(size: 36, weight: FontWeight.w700, letterSpacing: -0.5);

  // Headlines
  static TextStyle get headlineLg =>
      _fredoka(size: 30, weight: FontWeight.w600);
  static TextStyle get headlineMd =>
      _fredoka(size: 24, weight: FontWeight.w600);

  // Titles
  static TextStyle get titleLg => _fredoka(size: 20, weight: FontWeight.w600);
  static TextStyle get titleMd => _nunito(size: 18, weight: FontWeight.w800);

  // Body
  static TextStyle get bodyLg =>
      _nunito(size: 18, weight: FontWeight.w600, height: 1.5);
  static TextStyle get bodyMd =>
      _nunito(size: 16, weight: FontWeight.w500, height: 1.5);
  static TextStyle get bodySm => _nunito(size: 14, weight: FontWeight.w500);

  // Labels
  static TextStyle get labelLg =>
      _fredoka(size: 16, weight: FontWeight.w600, letterSpacing: 0.3);
  static TextStyle get labelMd =>
      _fredoka(size: 14, weight: FontWeight.w600, letterSpacing: 0.4);

  // Caption / domain
  static TextStyle get caption => _nunito(
        size: 12,
        weight: FontWeight.w700,
        letterSpacing: 0.6,
        color: AppColors.textTertiary,
      );

  static TextStyle get gameTitle =>
      _fredoka(size: 28, weight: FontWeight.w700);
  static TextStyle get fruitName =>
      _fredoka(size: 22, weight: FontWeight.w600);
  static TextStyle get bigReward =>
      _fredoka(size: 48, weight: FontWeight.w700);
  static TextStyle get score => GoogleFonts.fredoka(
        textStyle: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
        ),
      );

  static TextTheme get textTheme => TextTheme(
        displayLarge: displayLarge,
        displayMedium: displayMedium,
        displaySmall: headlineLg,
        headlineLarge: headlineLg,
        headlineMedium: headlineMd,
        headlineSmall: titleLg,
        titleLarge: titleLg,
        titleMedium: titleMd,
        titleSmall: labelLg,
        bodyLarge: bodyLg,
        bodyMedium: bodyMd,
        bodySmall: bodySm,
        labelLarge: labelLg,
        labelMedium: labelMd,
        labelSmall: caption,
      );
}
