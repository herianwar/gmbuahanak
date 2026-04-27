import 'package:flutter/material.dart';

import '../../data/models/settings_model.dart';
import '../constants/app_constants.dart';
import 'storage_service.dart';

class SettingsService {
  SettingsService(this._storage);
  final StorageService _storage;

  SettingsModel load() {
    final SettingsModel d = SettingsModel.defaults;
    return d.copyWith(
      musicVolume:
          _storage.getDouble(AppConstants.prefsKeyMusicVolume) ?? d.musicVolume,
      sfxVolume:
          _storage.getDouble(AppConstants.prefsKeySfxVolume) ?? d.sfxVolume,
      narrationVolume: _storage.getDouble(AppConstants.prefsKeyNarrationVolume) ??
          d.narrationVolume,
      hapticsEnabled:
          _storage.getBool(AppConstants.prefsKeyHaptics) ?? d.hapticsEnabled,
      fullAnimations:
          _storage.getBool(AppConstants.prefsKeyAnimations) ?? d.fullAnimations,
      themeMode: _decodeTheme(_storage.getString(AppConstants.prefsKeyTheme)),
      localeCode: _storage.getString(AppConstants.prefsKeyLocale) ?? d.localeCode,
      screenTimeMinutes:
          _storage.getInt(AppConstants.prefsKeyScreenTimeMinutes) ??
              d.screenTimeMinutes,
      timerEnabled:
          _storage.getBool(AppConstants.prefsKeyTimerEnabled) ?? d.timerEnabled,
      defaultDifficulty: _storage.getString(AppConstants.prefsKeyDifficulty) ??
          d.defaultDifficulty,
      narratorVoice:
          _storage.getString(AppConstants.prefsKeyNarrator) ?? d.narratorVoice,
    );
  }

  Future<void> save(SettingsModel s) async {
    await _storage.setDouble(AppConstants.prefsKeyMusicVolume, s.musicVolume);
    await _storage.setDouble(AppConstants.prefsKeySfxVolume, s.sfxVolume);
    await _storage.setDouble(
        AppConstants.prefsKeyNarrationVolume, s.narrationVolume);
    await _storage.setBool(AppConstants.prefsKeyHaptics, s.hapticsEnabled);
    await _storage.setBool(AppConstants.prefsKeyAnimations, s.fullAnimations);
    await _storage.setString(
        AppConstants.prefsKeyTheme, _encodeTheme(s.themeMode));
    await _storage.setString(AppConstants.prefsKeyLocale, s.localeCode);
    await _storage.setInt(
        AppConstants.prefsKeyScreenTimeMinutes, s.screenTimeMinutes);
    await _storage.setBool(AppConstants.prefsKeyTimerEnabled, s.timerEnabled);
    await _storage.setString(
        AppConstants.prefsKeyDifficulty, s.defaultDifficulty);
    await _storage.setString(AppConstants.prefsKeyNarrator, s.narratorVoice);
  }

  ThemeMode _decodeTheme(String? s) {
    switch (s) {
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      case 'light':
      default:
        return ThemeMode.light;
    }
  }

  String _encodeTheme(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
      case ThemeMode.light:
        return 'light';
    }
  }
}
