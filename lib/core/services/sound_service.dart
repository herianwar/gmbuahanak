import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../constants/sound_constants.dart';
import '../utils/logger.dart';

/// Single point for SFX, BGM and TTS. Failures are swallowed so missing
/// audio assets cannot crash the app — instead audio just becomes silent.
class SoundService {
  SoundService();

  final AudioPlayer _sfxPlayer = AudioPlayer(playerId: 'sfx');
  final AudioPlayer _bgmPlayer = AudioPlayer(playerId: 'bgm');
  final AudioPlayer _narrationPlayer = AudioPlayer(playerId: 'narration');
  final FlutterTts _tts = FlutterTts();

  bool _ttsReady = false;
  double _sfxVolume = 0.9;
  double _bgmVolume = 0.6;
  double _narrationVolume = 1.0;
  String _localeCode = 'id-ID';

  Future<void> init({
    double sfxVolume = 0.9,
    double bgmVolume = 0.6,
    double narrationVolume = 1.0,
    String localeCode = 'id',
  }) async {
    _sfxVolume = sfxVolume;
    _bgmVolume = bgmVolume;
    _narrationVolume = narrationVolume;
    _localeCode = localeCode == 'en' ? 'en-US' : 'id-ID';

    try {
      await _sfxPlayer.setReleaseMode(ReleaseMode.stop);
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      await _narrationPlayer.setReleaseMode(ReleaseMode.stop);
      await _sfxPlayer.setVolume(_sfxVolume);
      await _bgmPlayer.setVolume(_bgmVolume);
      await _narrationPlayer.setVolume(_narrationVolume);
    } catch (e) {
      AppLogger.error(e, null, 'SoundService.init');
    }

    try {
      await _tts.setLanguage(_localeCode);
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.1);
      await _tts.setVolume(_narrationVolume);
      _ttsReady = true;
    } catch (e) {
      AppLogger.error(e, null, 'SoundService.tts');
      _ttsReady = false;
    }
  }

  Future<void> setSfxVolume(double v) async {
    _sfxVolume = v.clamp(0, 1);
    try {
      await _sfxPlayer.setVolume(_sfxVolume);
    } catch (_) {}
  }

  Future<void> setBgmVolume(double v) async {
    _bgmVolume = v.clamp(0, 1);
    try {
      await _bgmPlayer.setVolume(_bgmVolume);
    } catch (_) {}
  }

  Future<void> setNarrationVolume(double v) async {
    _narrationVolume = v.clamp(0, 1);
    try {
      await _narrationPlayer.setVolume(_narrationVolume);
      if (_ttsReady) {
        await _tts.setVolume(_narrationVolume);
      }
    } catch (_) {}
  }

  Future<void> setLocale(String code) async {
    _localeCode = code == 'en' ? 'en-US' : 'id-ID';
    if (_ttsReady) {
      try {
        await _tts.setLanguage(_localeCode);
      } catch (_) {}
    }
  }

  // ---------------- SFX ----------------
  Future<void> playSfx(String assetPath) async {
    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.play(AssetSource(assetPath), volume: _sfxVolume);
    } catch (e) {
      AppLogger.error(e, null, 'sfx:$assetPath');
    }
  }

  Future<void> pop() => playSfx(SoundPaths.pop);
  Future<void> ting() => playSfx(SoundPaths.ting);
  Future<void> boing() => playSfx(SoundPaths.boing);
  Future<void> correct() => playSfx(SoundPaths.correct);
  Future<void> wrong() => playSfx(SoundPaths.wrongSoft);
  Future<void> cardFlip() => playSfx(SoundPaths.cardFlip);
  Future<void> confettiFx() => playSfx(SoundPaths.confettiFx);

  // ---------------- BGM ----------------
  Future<void> playBgm(String assetPath) async {
    try {
      await _bgmPlayer.stop();
      await _bgmPlayer.play(AssetSource(assetPath), volume: _bgmVolume);
    } catch (e) {
      AppLogger.error(e, null, 'bgm:$assetPath');
    }
  }

  Future<void> stopBgm() async {
    try {
      await _bgmPlayer.stop();
    } catch (_) {}
  }

  Future<void> pauseBgm() async {
    try {
      await _bgmPlayer.pause();
    } catch (_) {}
  }

  Future<void> resumeBgm() async {
    try {
      await _bgmPlayer.resume();
    } catch (_) {}
  }

  // ---------------- Narration ----------------
  /// Plays a pre-recorded narration if it exists, otherwise falls back to TTS.
  Future<void> speakOrPlay({
    required String fallbackText,
    String? assetPath,
  }) async {
    if (assetPath != null) {
      try {
        await _narrationPlayer.stop();
        await _narrationPlayer.play(
          AssetSource(assetPath),
          volume: _narrationVolume,
        );
        return;
      } catch (_) {
        // fall through to TTS
      }
    }
    await speak(fallbackText);
  }

  Future<void> speak(String text) async {
    if (!_ttsReady) return;
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (e) {
      AppLogger.error(e, null, 'tts');
    }
  }

  Future<void> stopSpeak() async {
    try {
      await _tts.stop();
      await _narrationPlayer.stop();
    } catch (_) {}
  }

  Future<void> dispose() async {
    await _sfxPlayer.dispose();
    await _bgmPlayer.dispose();
    await _narrationPlayer.dispose();
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
