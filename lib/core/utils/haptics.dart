import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

import 'logger.dart';

/// Lightweight haptic helper — fails silently on unsupported devices.
class Haptics {
  Haptics._();
  static bool _enabled = true;
  static bool? _hasVibrator;

  static void setEnabled(bool value) => _enabled = value;
  static bool get isEnabled => _enabled;

  static Future<void> _ensureVibratorChecked() async {
    if (_hasVibrator != null) return;
    try {
      _hasVibrator = await Vibration.hasVibrator() ?? false;
    } catch (_) {
      _hasVibrator = false;
    }
  }

  static Future<void> light() async {
    if (!_enabled) return;
    try {
      await HapticFeedback.lightImpact();
    } catch (e) {
      AppLogger.error(e);
    }
  }

  static Future<void> medium() async {
    if (!_enabled) return;
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {}
  }

  static Future<void> success() async {
    if (!_enabled) return;
    try {
      await HapticFeedback.lightImpact();
      await Future<void>.delayed(const Duration(milliseconds: 80));
      await HapticFeedback.lightImpact();
    } catch (_) {}
  }

  static Future<void> selection() async {
    if (!_enabled) return;
    try {
      await HapticFeedback.selectionClick();
    } catch (_) {}
  }

  static Future<void> pattern(List<int> pattern) async {
    if (!_enabled) return;
    await _ensureVibratorChecked();
    if (_hasVibrator != true) return;
    try {
      await Vibration.vibrate(pattern: pattern);
    } catch (_) {}
  }
}
