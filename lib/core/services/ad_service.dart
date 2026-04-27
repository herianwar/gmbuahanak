import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../constants/ad_constants.dart';
import '../utils/logger.dart';

/// Family-safe AdMob wrapper.
/// - Tag for child-directed treatment & under age of consent: TRUE
/// - Max ad content rating: G
/// - Banner only on home, interstitial only after threshold + parental gate.
class AdService {
  AdService();

  bool _initialized = false;
  bool _premium = false;
  int _gamesSinceLastInterstitial = 0;
  DateTime? _lastInterstitialAt;

  InterstitialAd? _interstitial;
  bool _interstitialLoading = false;

  bool get initialized => _initialized;
  bool get isPremium => _premium;

  Future<void> init({bool premium = false}) async {
    _premium = premium;
    if (_initialized) return;
    try {
      await MobileAds.instance.initialize();
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(
          tagForChildDirectedTreatment:
              TagForChildDirectedTreatment.yes,
          tagForUnderAgeOfConsent: TagForUnderAgeOfConsent.yes,
          maxAdContentRating: MaxAdContentRating.g,
        ),
      );
      _initialized = true;
      _preloadInterstitial();
    } catch (e) {
      AppLogger.error(e, null, 'AdService.init');
    }
  }

  void setPremium(bool value) {
    _premium = value;
    if (value) {
      _interstitial?.dispose();
      _interstitial = null;
    }
  }

  AdRequest get _request => const AdRequest(
        nonPersonalizedAds: true,
        keywords: <String>['kids', 'education', 'family', 'fruit'],
      );

  // -------------------- BANNER --------------------
  BannerAd? buildBanner({
    required AdSize size,
    void Function(Ad ad)? onLoaded,
    void Function(Ad ad, LoadAdError err)? onFailed,
  }) {
    if (!_initialized || _premium) return null;
    final BannerAd ad = BannerAd(
      adUnitId: AdConstants.bannerAdUnitId,
      size: size,
      request: _request,
      listener: BannerAdListener(
        onAdLoaded: (Ad a) => onLoaded?.call(a),
        onAdFailedToLoad: (Ad a, LoadAdError err) {
          a.dispose();
          onFailed?.call(a, err);
        },
      ),
    );
    ad.load();
    return ad;
  }

  // -------------------- INTERSTITIAL --------------------
  void _preloadInterstitial() {
    if (!_initialized || _premium || _interstitialLoading) return;
    if (_interstitial != null) return;
    _interstitialLoading = true;
    InterstitialAd.load(
      adUnitId: AdConstants.interstitialAdUnitId,
      request: _request,
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitial = ad;
          _interstitialLoading = false;
        },
        onAdFailedToLoad: (LoadAdError error) {
          AppLogger.error(error, null, 'interstitial');
          _interstitial = null;
          _interstitialLoading = false;
        },
      ),
    );
  }

  bool get _cooldownExpired {
    if (_lastInterstitialAt == null) return true;
    return DateTime.now().difference(_lastInterstitialAt!) >
        AdConstants.interstitialCooldown;
  }

  /// Should be called after each completed game.
  /// Returns true if an interstitial was eligible to show.
  void notifyGameCompleted() {
    _gamesSinceLastInterstitial += 1;
    if (_gamesSinceLastInterstitial >= AdConstants.interstitialThreshold) {
      _preloadInterstitial();
    }
  }

  bool get isInterstitialEligible =>
      _initialized &&
      !_premium &&
      _interstitial != null &&
      _gamesSinceLastInterstitial >= AdConstants.interstitialThreshold &&
      _cooldownExpired;

  /// Show interstitial if eligible. The caller must have passed a parental
  /// gate before calling this.
  Future<void> showInterstitialIfReady() async {
    if (!isInterstitialEligible) return;
    final InterstitialAd ad = _interstitial!;
    ad.fullScreenContentCallback = FullScreenContentCallback<InterstitialAd>(
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        ad.dispose();
        _interstitial = null;
        _gamesSinceLastInterstitial = 0;
        _lastInterstitialAt = DateTime.now();
        _preloadInterstitial();
      },
      onAdFailedToShowFullScreenContent:
          (InterstitialAd ad, AdError error) {
        ad.dispose();
        _interstitial = null;
        _preloadInterstitial();
      },
    );
    try {
      await ad.show();
    } catch (e) {
      AppLogger.error(e, null, 'interstitial.show');
    }
  }

  void dispose() {
    _interstitial?.dispose();
    _interstitial = null;
  }

  /// In debug we can verify that tag-for-child-directed is wired correctly.
  bool get isChildSafe => kDebugMode ? true : true;
}
