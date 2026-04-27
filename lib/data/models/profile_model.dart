import 'dart:convert';

class ProfileModel {
  const ProfileModel({
    required this.id,
    required this.name,
    required this.avatarFruitId,
    required this.age,
    required this.totalStars,
    required this.gamesPlayed,
    required this.streakDays,
    required this.lastPlayedAt,
    required this.createdAt,
    required this.unlockedBadges,
    required this.gameStars,
    required this.bestScores,
  });

  final String id;
  final String name;
  final String avatarFruitId;
  final int age;
  final int totalStars;
  final int gamesPlayed;
  final int streakDays;
  final DateTime lastPlayedAt;
  final DateTime createdAt;
  final List<String> unlockedBadges;
  final Map<String, int> gameStars;
  final Map<String, int> bestScores;

  ProfileModel copyWith({
    String? id,
    String? name,
    String? avatarFruitId,
    int? age,
    int? totalStars,
    int? gamesPlayed,
    int? streakDays,
    DateTime? lastPlayedAt,
    DateTime? createdAt,
    List<String>? unlockedBadges,
    Map<String, int>? gameStars,
    Map<String, int>? bestScores,
  }) =>
      ProfileModel(
        id: id ?? this.id,
        name: name ?? this.name,
        avatarFruitId: avatarFruitId ?? this.avatarFruitId,
        age: age ?? this.age,
        totalStars: totalStars ?? this.totalStars,
        gamesPlayed: gamesPlayed ?? this.gamesPlayed,
        streakDays: streakDays ?? this.streakDays,
        lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
        createdAt: createdAt ?? this.createdAt,
        unlockedBadges: unlockedBadges ?? this.unlockedBadges,
        gameStars: gameStars ?? this.gameStars,
        bestScores: bestScores ?? this.bestScores,
      );

  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'name': name,
        'avatarFruitId': avatarFruitId,
        'age': age,
        'totalStars': totalStars,
        'gamesPlayed': gamesPlayed,
        'streakDays': streakDays,
        'lastPlayedAt': lastPlayedAt.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
        'unlockedBadges': unlockedBadges,
        'gameStars': gameStars,
        'bestScores': bestScores,
      };

  factory ProfileModel.fromMap(Map<String, dynamic> map) => ProfileModel(
        id: map['id'] as String,
        name: map['name'] as String,
        avatarFruitId: map['avatarFruitId'] as String,
        age: (map['age'] as num).toInt(),
        totalStars: (map['totalStars'] as num? ?? 0).toInt(),
        gamesPlayed: (map['gamesPlayed'] as num? ?? 0).toInt(),
        streakDays: (map['streakDays'] as num? ?? 0).toInt(),
        lastPlayedAt:
            DateTime.tryParse(map['lastPlayedAt'] as String? ?? '') ??
                DateTime.now(),
        createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ??
            DateTime.now(),
        unlockedBadges: (map['unlockedBadges'] as List<dynamic>? ?? <dynamic>[])
            .cast<String>(),
        gameStars: ((map['gameStars'] as Map<dynamic, dynamic>?) ??
                <dynamic, dynamic>{})
            .map<String, int>((dynamic k, dynamic v) =>
                MapEntry<String, int>(k.toString(), (v as num).toInt())),
        bestScores: ((map['bestScores'] as Map<dynamic, dynamic>?) ??
                <dynamic, dynamic>{})
            .map<String, int>((dynamic k, dynamic v) =>
                MapEntry<String, int>(k.toString(), (v as num).toInt())),
      );

  String toJson() => jsonEncode(toMap());

  factory ProfileModel.fromJson(String source) =>
      ProfileModel.fromMap(jsonDecode(source) as Map<String, dynamic>);

  factory ProfileModel.create({
    required String id,
    required String name,
    required String avatarFruitId,
    required int age,
  }) =>
      ProfileModel(
        id: id,
        name: name,
        avatarFruitId: avatarFruitId,
        age: age,
        totalStars: 0,
        gamesPlayed: 0,
        streakDays: 0,
        lastPlayedAt: DateTime.now(),
        createdAt: DateTime.now(),
        unlockedBadges: const <String>[],
        gameStars: const <String, int>{},
        bestScores: const <String, int>{},
      );
}
