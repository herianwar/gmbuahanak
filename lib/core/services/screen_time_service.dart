import 'dart:async';

/// Tracks active play time per session and notifies when limit is reached.
class ScreenTimeService {
  ScreenTimeService();

  Timer? _timer;
  int _elapsedSeconds = 0;
  int _limitMinutes = 0; // 0 = unlimited
  void Function()? _onLimitReached;
  bool _paused = false;

  void start({
    required int limitMinutes,
    required void Function() onLimitReached,
  }) {
    _elapsedSeconds = 0;
    _limitMinutes = limitMinutes;
    _onLimitReached = onLimitReached;
    if (limitMinutes <= 0) return;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (_paused) return;
      _elapsedSeconds += 1;
      if (_elapsedSeconds >= _limitMinutes * 60) {
        t.cancel();
        _onLimitReached?.call();
      }
    });
  }

  int get elapsedSeconds => _elapsedSeconds;
  int get limitMinutes => _limitMinutes;
  int get remainingSeconds =>
      _limitMinutes <= 0 ? -1 : (_limitMinutes * 60 - _elapsedSeconds);

  void pause() => _paused = true;
  void resume() => _paused = false;

  void stop() {
    _timer?.cancel();
    _timer = null;
  }
}
