class AppConstants {
  AppConstants._();
  static const String appName = 'BuahCeria';
  static const String appTagline = 'Belajar Buah Sambil Bermain';
  static const String packageId = 'com.buahceria.app';
  static const String version = '1.0.0';

  // Public-facing URLs (replace before release).
  static const String privacyPolicyUrl = 'https://buahceria.app/privacy';
  static const String termsUrl = 'https://buahceria.app/terms';
  static const String supportEmail = 'support@buahceria.app';
  static const String websiteUrl = 'https://buahceria.app';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=com.buahceria.app';

  // Store keys.
  static const String prefsKeyOnboarded = 'onboarded_v1';
  static const String prefsKeyLastProfileId = 'last_profile_id';
  static const String prefsKeyMusicVolume = 'music_volume';
  static const String prefsKeySfxVolume = 'sfx_volume';
  static const String prefsKeyNarrationVolume = 'narration_volume';
  static const String prefsKeyHaptics = 'haptics_enabled';
  static const String prefsKeyAnimations = 'animations_full';
  static const String prefsKeyTheme = 'theme_mode';
  static const String prefsKeyLocale = 'locale_code';
  static const String prefsKeyScreenTimeMinutes = 'screen_time_minutes';
  static const String prefsKeyConsentRequested = 'consent_requested';
  static const String prefsKeyPremium = 'premium_unlocked';
  static const String prefsKeyDifficulty = 'default_difficulty';
  static const String prefsKeyTimerEnabled = 'timer_enabled';
  static const String prefsKeyNarrator = 'narrator_voice';

  // Profiles
  static const int maxProfiles = 4;
  static const int maxProfilesPremium = 6;

  // Difficulty
  static const String diffEasy = 'easy';
  static const String diffMedium = 'medium';
  static const String diffHard = 'hard';

  // Game IDs
  static const String gameGuess = 'guess_fruit';
  static const String gameColor = 'color_match';
  static const String gameSounds = 'fruit_sounds';
  static const String gamePuzzle = 'puzzle';
  static const String gameBenefits = 'benefits';
  static const String gameCatch = 'catch_fruit';
  static const String gameMemory = 'memory';
}
