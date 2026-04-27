import 'package:flutter/material.dart';

class SettingsModel {
  const SettingsModel({
    required this.musicVolume,
    required this.sfxVolume,
    required this.narrationVolume,
    required this.hapticsEnabled,
    required this.fullAnimations,
    required this.themeMode,
    required this.localeCode,
    required this.screenTimeMinutes,
    required this.timerEnabled,
    required this.defaultDifficulty,
    required this.narratorVoice,
  });

  final double musicVolume;
  final double sfxVolume;
  final double narrationVolume;
  final bool hapticsEnabled;
  final bool fullAnimations;
  final ThemeMode themeMode;
  final String localeCode;
  final int screenTimeMinutes; // 0 = unlimited
  final bool timerEnabled;
  final String defaultDifficulty;
  final String narratorVoice; // 'female' | 'child'

  static const SettingsModel defaults = SettingsModel(
    musicVolume: 0.6,
    sfxVolume: 0.9,
    narrationVolume: 1.0,
    hapticsEnabled: true,
    fullAnimations: true,
    themeMode: ThemeMode.light,
    localeCode: 'id',
    screenTimeMinutes: 30,
    timerEnabled: false,
    defaultDifficulty: 'easy',
    narratorVoice: 'female',
  );

  SettingsModel copyWith({
    double? musicVolume,
    double? sfxVolume,
    double? narrationVolume,
    bool? hapticsEnabled,
    bool? fullAnimations,
    ThemeMode? themeMode,
    String? localeCode,
    int? screenTimeMinutes,
    bool? timerEnabled,
    String? defaultDifficulty,
    String? narratorVoice,
  }) =>
      SettingsModel(
        musicVolume: musicVolume ?? this.musicVolume,
        sfxVolume: sfxVolume ?? this.sfxVolume,
        narrationVolume: narrationVolume ?? this.narrationVolume,
        hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
        fullAnimations: fullAnimations ?? this.fullAnimations,
        themeMode: themeMode ?? this.themeMode,
        localeCode: localeCode ?? this.localeCode,
        screenTimeMinutes: screenTimeMinutes ?? this.screenTimeMinutes,
        timerEnabled: timerEnabled ?? this.timerEnabled,
        defaultDifficulty: defaultDifficulty ?? this.defaultDifficulty,
        narratorVoice: narratorVoice ?? this.narratorVoice,
      );
}
