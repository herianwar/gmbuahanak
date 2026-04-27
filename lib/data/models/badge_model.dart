class BadgeModel {
  const BadgeModel({
    required this.id,
    required this.titleId,
    required this.titleEn,
    required this.descriptionId,
    required this.descriptionEn,
    required this.emoji,
    required this.threshold,
  });

  final String id;
  final String titleId;
  final String titleEn;
  final String descriptionId;
  final String descriptionEn;
  final String emoji;
  final int threshold;
}

class Badges {
  Badges._();

  static const List<BadgeModel> all = <BadgeModel>[
    BadgeModel(
      id: 'rookie',
      titleId: 'Pemula',
      titleEn: 'Rookie',
      descriptionId: 'Main game pertama kali!',
      descriptionEn: 'Played your first game!',
      emoji: '🌱',
      threshold: 1,
    ),
    BadgeModel(
      id: 'guess_master',
      titleId: 'Tebak Master',
      titleEn: 'Guess Master',
      descriptionId: '100 tebakan benar.',
      descriptionEn: '100 correct guesses.',
      emoji: '🎯',
      threshold: 100,
    ),
    BadgeModel(
      id: 'color_master',
      titleId: 'Pencocok Warna',
      titleEn: 'Color Master',
      descriptionId: '50 cocok warna.',
      descriptionEn: '50 color matches.',
      emoji: '🎨',
      threshold: 50,
    ),
    BadgeModel(
      id: 'puzzle_master',
      titleId: 'Tukang Puzzle',
      titleEn: 'Puzzle Master',
      descriptionId: 'Selesaikan 20 puzzle.',
      descriptionEn: 'Complete 20 puzzles.',
      emoji: '🧩',
      threshold: 20,
    ),
    BadgeModel(
      id: 'fruit_hero',
      titleId: 'Pahlawan Buah',
      titleEn: 'Fruit Hero',
      descriptionId: 'Tangkap 100 buah.',
      descriptionEn: 'Catch 100 fruits.',
      emoji: '🦸',
      threshold: 100,
    ),
    BadgeModel(
      id: 'memory_champ',
      titleId: 'Memory Champion',
      titleEn: 'Memory Champion',
      descriptionId: 'Selesaikan 4x4 dalam 16 langkah.',
      descriptionEn: 'Finish a 4x4 in under 16 moves.',
      emoji: '🏆',
      threshold: 16,
    ),
    BadgeModel(
      id: 'streak_3',
      titleId: 'Streak 3 Hari',
      titleEn: '3-Day Streak',
      descriptionId: 'Main 3 hari berturut.',
      descriptionEn: 'Played 3 days in a row.',
      emoji: '🔥',
      threshold: 3,
    ),
    BadgeModel(
      id: 'streak_7',
      titleId: 'Streak 7 Hari',
      titleEn: '7-Day Streak',
      descriptionId: 'Main 7 hari berturut.',
      descriptionEn: 'Played 7 days in a row.',
      emoji: '⚡',
      threshold: 7,
    ),
    BadgeModel(
      id: 'star_collector',
      titleId: 'Kolektor Bintang',
      titleEn: 'Star Collector',
      descriptionId: 'Kumpulkan 50 bintang.',
      descriptionEn: 'Earn 50 stars.',
      emoji: '⭐',
      threshold: 50,
    ),
    BadgeModel(
      id: 'fruit_hunter',
      titleId: 'Buah Hunter',
      titleEn: 'Fruit Hunter',
      descriptionId: 'Coba semua 7 game.',
      descriptionEn: 'Try all 7 games.',
      emoji: '🌟',
      threshold: 7,
    ),
    BadgeModel(
      id: 'sweet_sound',
      titleId: 'Pendengar Setia',
      titleEn: 'Sweet Listener',
      descriptionId: 'Dengar 30 suara buah.',
      descriptionEn: 'Listened to 30 fruit sounds.',
      emoji: '🎵',
      threshold: 30,
    ),
    BadgeModel(
      id: 'benefit_buddy',
      titleId: 'Sahabat Sehat',
      titleEn: 'Health Buddy',
      descriptionId: '20 manfaat dipasangkan.',
      descriptionEn: '20 benefits matched.',
      emoji: '💚',
      threshold: 20,
    ),
    BadgeModel(
      id: 'perfectionist',
      titleId: 'Perfeksionis',
      titleEn: 'Perfectionist',
      descriptionId: '10 game sempurna.',
      descriptionEn: '10 perfect runs.',
      emoji: '💎',
      threshold: 10,
    ),
    BadgeModel(
      id: 'centurion',
      titleId: 'Pemain Setia',
      titleEn: 'Centurion',
      descriptionId: 'Main 100 game total.',
      descriptionEn: 'Played 100 games total.',
      emoji: '👑',
      threshold: 100,
    ),
    BadgeModel(
      id: 'apple_master',
      titleId: 'Master Apel',
      titleEn: 'Apple Master',
      descriptionId: '5 tebakan apel benar.',
      descriptionEn: '5 correct apple guesses.',
      emoji: '🍎',
      threshold: 5,
    ),
  ];
}
