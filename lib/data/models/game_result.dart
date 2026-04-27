class GameResult {
  const GameResult({
    required this.gameId,
    required this.stars,
    required this.score,
    required this.correct,
    required this.total,
    required this.durationSeconds,
    required this.completedAt,
  });

  final String gameId;
  final int stars; // 0-3
  final int score;
  final int correct;
  final int total;
  final int durationSeconds;
  final DateTime completedAt;

  bool get isPerfect => total > 0 && correct == total;
}
