import '../../data/models/badge_model.dart';
import '../../data/models/game_result.dart';
import '../../data/models/profile_model.dart';
import '../constants/app_constants.dart';
import 'profile_service.dart';

/// Applies a [GameResult] to the active profile: updates stars, scores,
/// streak, and unlocks new badges.
class ProgressService {
  ProgressService(this._profiles);
  final ProfileService _profiles;

  Future<ProfileModel?> recordResult(GameResult result) async {
    final ProfileModel? active = _profiles.getActive();
    if (active == null) return null;

    final Map<String, int> newGameStars =
        Map<String, int>.from(active.gameStars);
    final int currentBest = newGameStars[result.gameId] ?? 0;
    if (result.stars > currentBest) {
      newGameStars[result.gameId] = result.stars;
    }

    final Map<String, int> newBest = Map<String, int>.from(active.bestScores);
    final int prevScore = newBest[result.gameId] ?? 0;
    if (result.score > prevScore) {
      newBest[result.gameId] = result.score;
    }

    final int starGain = result.stars;

    // streak calc
    final DateTime today = DateTime(
      result.completedAt.year,
      result.completedAt.month,
      result.completedAt.day,
    );
    final DateTime last = DateTime(
      active.lastPlayedAt.year,
      active.lastPlayedAt.month,
      active.lastPlayedAt.day,
    );
    final int diff = today.difference(last).inDays;
    int newStreak = active.streakDays;
    if (diff == 0) {
      // same day → keep streak (or set to 1 if zero)
      if (newStreak == 0) newStreak = 1;
    } else if (diff == 1) {
      newStreak = newStreak + 1;
    } else {
      newStreak = 1;
    }

    final List<String> badges = List<String>.from(active.unlockedBadges);
    final int newGames = active.gamesPlayed + 1;
    final int newStars = active.totalStars + starGain;

    void unlock(String id) {
      if (!badges.contains(id)) badges.add(id);
    }

    if (newGames >= 1) unlock('rookie');
    if (newStars >= 50) unlock('star_collector');
    if (newGames >= 100) unlock('centurion');
    if (newStreak >= 3) unlock('streak_3');
    if (newStreak >= 7) unlock('streak_7');

    if (result.gameId == AppConstants.gameGuess && result.isPerfect) {
      unlock('guess_master');
    }
    if (result.gameId == AppConstants.gameColor && result.isPerfect) {
      unlock('color_master');
    }
    if (result.gameId == AppConstants.gamePuzzle && result.stars == 3) {
      unlock('puzzle_master');
    }
    if (result.gameId == AppConstants.gameCatch && result.score >= 30) {
      unlock('fruit_hero');
    }
    if (result.gameId == AppConstants.gameMemory && result.stars == 3) {
      unlock('memory_champ');
    }
    if (result.gameId == AppConstants.gameSounds) {
      unlock('sweet_sound');
    }
    if (result.gameId == AppConstants.gameBenefits && result.isPerfect) {
      unlock('benefit_buddy');
    }
    if (result.isPerfect) {
      unlock('perfectionist');
    }
    if (newGameStars.length >= 7) {
      unlock('fruit_hunter');
    }

    final ProfileModel updated = active.copyWith(
      totalStars: newStars,
      gamesPlayed: newGames,
      streakDays: newStreak,
      lastPlayedAt: result.completedAt,
      gameStars: newGameStars,
      bestScores: newBest,
      unlockedBadges: badges,
    );
    await _profiles.update(updated);
    return updated;
  }

  static List<BadgeModel> badgesFor(ProfileModel profile) =>
      Badges.all
          .where((BadgeModel b) => profile.unlockedBadges.contains(b.id))
          .toList();
}
