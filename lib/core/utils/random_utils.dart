import 'dart:math';

class RandomUtils {
  RandomUtils._();
  static final Random _r = Random();

  static T choice<T>(List<T> items) => items[_r.nextInt(items.length)];

  static List<T> sampleN<T>(List<T> items, int n) {
    final List<T> copy = List<T>.of(items);
    copy.shuffle(_r);
    return copy.take(n.clamp(0, copy.length)).toList();
  }

  static double doubleInRange(double min, double max) =>
      min + _r.nextDouble() * (max - min);

  static int intInRange(int min, int max) =>
      min + _r.nextInt(max - min + 1);

  static bool chance(double probability) =>
      _r.nextDouble() < probability.clamp(0.0, 1.0);

  /// Picks N distinct items different from `exclude`.
  static List<T> distinctExcluding<T>(List<T> items, T exclude, int n) {
    final List<T> filtered = items.where((T t) => t != exclude).toList();
    filtered.shuffle(_r);
    return filtered.take(n).toList();
  }
}
