import 'package:flutter/foundation.dart';

/// Lightweight logger that no-ops in release builds.
class AppLogger {
  AppLogger._();

  static void log(Object? message, {String? tag}) {
    if (kReleaseMode) return;
    debugPrint('[${tag ?? 'BuahCeria'}] $message');
  }

  static void error(Object error, [StackTrace? stack, String? tag]) {
    if (kReleaseMode) return;
    debugPrint('[${tag ?? 'BuahCeria'}] ERROR: $error');
    if (stack != null) debugPrint(stack.toString());
  }
}
