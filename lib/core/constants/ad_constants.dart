import 'dart:io' show Platform;

/// AdMob test IDs. Replace before production release.
/// All ads MUST be configured for child-directed treatment.
class AdConstants {
  AdConstants._();

  static const String appIdAndroidTest =
      'ca-app-pub-3940256099942544~3347511713';

  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-3940256099942544/6300978111';
    }
    return 'ca-app-pub-3940256099942544/2934735716';
  }

  static String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-3940256099942544/1033173712';
    }
    return 'ca-app-pub-3940256099942544/4411468910';
  }

  // No rewarded ads, no native ads, no app open ads — kids policy.

  /// Show interstitial only after this many completed games.
  static const int interstitialThreshold = 5;

  /// Cooldown before another interstitial can show.
  static const Duration interstitialCooldown = Duration(minutes: 5);
}
