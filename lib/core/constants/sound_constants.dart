/// Asset paths for SFX, narrations and BGM.
/// Files are referenced by audioplayers / TTS service. The audio service
/// gracefully falls back to silence if a file is missing so the app still
/// runs without bundled audio (CI / preview builds).
class SoundPaths {
  SoundPaths._();

  // SFX
  static const String pop = 'sounds/sfx/pop.mp3';
  static const String ting = 'sounds/sfx/ting.mp3';
  static const String boing = 'sounds/sfx/boing.mp3';
  static const String confettiFx = 'sounds/sfx/confetti.mp3';
  static const String cardFlip = 'sounds/sfx/card_flip.mp3';
  static const String correct = 'sounds/sfx/correct.mp3';
  static const String wrongSoft = 'sounds/sfx/wrong_soft.mp3';

  // BGM
  static const String homeLoop = 'sounds/bgm/home_loop.mp3';
  static const String gameLoop = 'sounds/bgm/game_loop.mp3';
  static const String celebration = 'sounds/bgm/celebration.mp3';

  // Narrations (id) — keyed by category
  static String fruitName(String fruitId) =>
      'sounds/narrations/fruit_names/$fruitId.mp3';
  static String praise(String key) =>
      'sounds/narrations/praises/$key.mp3';
  static String instruction(String key) =>
      'sounds/narrations/instructions/$key.mp3';
  static String encouragement(String key) =>
      'sounds/narrations/encouragements/$key.mp3';
}

class PraiseKeys {
  PraiseKeys._();
  static const String hebat = 'hebat';
  static const String bagus = 'bagus';
  static const String wow = 'wow';
  static const String yay = 'yay';
}

class EncouragementKeys {
  EncouragementKeys._();
  static const String cobaLagi = 'coba_lagi';
  static const String upsCobaLagi = 'ups_coba_lagi';
  static const String aduh = 'aduh';
}
