import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Static fruit dataset. 30+ fruits with localized names, signature color,
/// emoji fallback (used as illustration when SVG asset is unavailable),
/// and primary nutrition benefit category.
class FruitData {
  const FruitData({
    required this.id,
    required this.nameId,
    required this.nameEn,
    required this.color,
    required this.emoji,
    required this.benefit,
    required this.descriptionId,
    required this.descriptionEn,
  });

  final String id;
  final String nameId;
  final String nameEn;
  final Color color;
  final String emoji;
  final BenefitTag benefit;
  final String descriptionId;
  final String descriptionEn;
}

enum BenefitTag {
  immunity, // Vitamin C / daya tahan tubuh
  energy, // Tenaga
  brain, // Otak cerdas
  hydration, // Tubuh segar
  vision, // Mata sehat
  teeth, // Gigi kuat
  digestion, // Pencernaan
  vitaminA, // Vitamin A
}

extension BenefitTagX on BenefitTag {
  String get id {
    switch (this) {
      case BenefitTag.immunity:
        return 'immunity';
      case BenefitTag.energy:
        return 'energy';
      case BenefitTag.brain:
        return 'brain';
      case BenefitTag.hydration:
        return 'hydration';
      case BenefitTag.vision:
        return 'vision';
      case BenefitTag.teeth:
        return 'teeth';
      case BenefitTag.digestion:
        return 'digestion';
      case BenefitTag.vitaminA:
        return 'vitamin_a';
    }
  }

  String labelId() {
    switch (this) {
      case BenefitTag.immunity:
        return 'Daya Tahan Tubuh';
      case BenefitTag.energy:
        return 'Tenaga & Energi';
      case BenefitTag.brain:
        return 'Otak Cerdas';
      case BenefitTag.hydration:
        return 'Tubuh Segar';
      case BenefitTag.vision:
        return 'Mata Sehat';
      case BenefitTag.teeth:
        return 'Gigi Kuat';
      case BenefitTag.digestion:
        return 'Lancar Pencernaan';
      case BenefitTag.vitaminA:
        return 'Vitamin A';
    }
  }

  String labelEn() {
    switch (this) {
      case BenefitTag.immunity:
        return 'Strong Immunity';
      case BenefitTag.energy:
        return 'Energy & Power';
      case BenefitTag.brain:
        return 'Smart Brain';
      case BenefitTag.hydration:
        return 'Fresh & Hydrated';
      case BenefitTag.vision:
        return 'Healthy Eyes';
      case BenefitTag.teeth:
        return 'Strong Teeth';
      case BenefitTag.digestion:
        return 'Happy Tummy';
      case BenefitTag.vitaminA:
        return 'Vitamin A';
    }
  }

  String get emoji {
    switch (this) {
      case BenefitTag.immunity:
        return '🛡️';
      case BenefitTag.energy:
        return '⚡';
      case BenefitTag.brain:
        return '🧠';
      case BenefitTag.hydration:
        return '💧';
      case BenefitTag.vision:
        return '👁️';
      case BenefitTag.teeth:
        return '🦷';
      case BenefitTag.digestion:
        return '😊';
      case BenefitTag.vitaminA:
        return '☀️';
    }
  }
}

class FruitConstants {
  FruitConstants._();

  static const List<FruitData> all = <FruitData>[
    FruitData(
      id: 'apple',
      nameId: 'Apel',
      nameEn: 'Apple',
      color: AppColors.apple,
      emoji: '🍎',
      benefit: BenefitTag.teeth,
      descriptionId: 'Apel itu manis dan renyah. Membuat gigi kuat!',
      descriptionEn: 'Apples are sweet and crunchy. Great for strong teeth!',
    ),
    FruitData(
      id: 'banana',
      nameId: 'Pisang',
      nameEn: 'Banana',
      color: AppColors.banana,
      emoji: '🍌',
      benefit: BenefitTag.energy,
      descriptionId: 'Pisang berwarna kuning. Penuh tenaga!',
      descriptionEn: 'Banana is yellow. Full of energy!',
    ),
    FruitData(
      id: 'orange',
      nameId: 'Jeruk',
      nameEn: 'Orange',
      color: AppColors.orange,
      emoji: '🍊',
      benefit: BenefitTag.immunity,
      descriptionId: 'Jeruk kaya vitamin C. Tubuh jadi kuat!',
      descriptionEn: 'Orange is rich in vitamin C. Stay strong!',
    ),
    FruitData(
      id: 'mango',
      nameId: 'Mangga',
      nameEn: 'Mango',
      color: AppColors.mango,
      emoji: '🥭',
      benefit: BenefitTag.vitaminA,
      descriptionId: 'Mangga manis dan segar. Penuh vitamin A!',
      descriptionEn: 'Mango is sweet and fresh. Loaded with vitamin A!',
    ),
    FruitData(
      id: 'watermelon',
      nameId: 'Semangka',
      nameEn: 'Watermelon',
      color: AppColors.watermelon,
      emoji: '🍉',
      benefit: BenefitTag.hydration,
      descriptionId: 'Semangka banyak air. Bikin segar!',
      descriptionEn: 'Watermelon has lots of water. So refreshing!',
    ),
    FruitData(
      id: 'pineapple',
      nameId: 'Nanas',
      nameEn: 'Pineapple',
      color: AppColors.pineapple,
      emoji: '🍍',
      benefit: BenefitTag.immunity,
      descriptionId: 'Nanas asam manis. Menjaga daya tahan tubuh!',
      descriptionEn: 'Pineapple is tangy sweet. Boosts immunity!',
    ),
    FruitData(
      id: 'grape',
      nameId: 'Anggur',
      nameEn: 'Grape',
      color: AppColors.grape,
      emoji: '🍇',
      benefit: BenefitTag.brain,
      descriptionId: 'Anggur berwarna ungu. Bagus untuk otak!',
      descriptionEn: 'Grape is purple. Good for the brain!',
    ),
    FruitData(
      id: 'strawberry',
      nameId: 'Stroberi',
      nameEn: 'Strawberry',
      color: AppColors.strawberry,
      emoji: '🍓',
      benefit: BenefitTag.immunity,
      descriptionId: 'Stroberi merah manis. Vitamin C berlimpah!',
      descriptionEn: 'Strawberry is red and sweet. Lots of vitamin C!',
    ),
    FruitData(
      id: 'durian',
      nameId: 'Durian',
      nameEn: 'Durian',
      color: Color(0xFFB58D3D),
      emoji: '🥥',
      benefit: BenefitTag.energy,
      descriptionId: 'Durian raja buah. Wangi dan beraroma kuat.',
      descriptionEn: 'Durian is the king of fruits. Strong aroma!',
    ),
    FruitData(
      id: 'rambutan',
      nameId: 'Rambutan',
      nameEn: 'Rambutan',
      color: Color(0xFFD7263D),
      emoji: '🍒',
      benefit: BenefitTag.immunity,
      descriptionId: 'Rambutan berbulu lucu. Manis menyegarkan!',
      descriptionEn: 'Rambutan is hairy and cute. Sweet and refreshing!',
    ),
    FruitData(
      id: 'papaya',
      nameId: 'Pepaya',
      nameEn: 'Papaya',
      color: AppColors.papaya,
      emoji: '🥭',
      benefit: BenefitTag.digestion,
      descriptionId: 'Pepaya membantu pencernaan!',
      descriptionEn: 'Papaya helps digestion!',
    ),
    FruitData(
      id: 'melon',
      nameId: 'Melon',
      nameEn: 'Melon',
      color: Color(0xFFA8D672),
      emoji: '🍈',
      benefit: BenefitTag.hydration,
      descriptionId: 'Melon manis dan banyak air.',
      descriptionEn: 'Melon is sweet and watery.',
    ),
    FruitData(
      id: 'coconut',
      nameId: 'Kelapa',
      nameEn: 'Coconut',
      color: AppColors.coconut,
      emoji: '🥥',
      benefit: BenefitTag.hydration,
      descriptionId: 'Kelapa segar di siang hari.',
      descriptionEn: 'Coconut is fresh on a hot day.',
    ),
    FruitData(
      id: 'avocado',
      nameId: 'Alpukat',
      nameEn: 'Avocado',
      color: AppColors.avocado,
      emoji: '🥑',
      benefit: BenefitTag.brain,
      descriptionId: 'Alpukat lembut dan kaya. Cerdaskan otak!',
      descriptionEn: 'Avocado is creamy. Smart for the brain!',
    ),
    FruitData(
      id: 'guava',
      nameId: 'Jambu',
      nameEn: 'Guava',
      color: Color(0xFFEDB9C9),
      emoji: '🍐',
      benefit: BenefitTag.immunity,
      descriptionId: 'Jambu kaya vitamin C.',
      descriptionEn: 'Guava is rich in vitamin C.',
    ),
    FruitData(
      id: 'snakefruit',
      nameId: 'Salak',
      nameEn: 'Snake Fruit',
      color: Color(0xFF8C5A2B),
      emoji: '🌰',
      benefit: BenefitTag.digestion,
      descriptionId: 'Salak unik kulitnya. Manis sepat.',
      descriptionEn: 'Snake fruit has unique skin. Sweet and tangy.',
    ),
    FruitData(
      id: 'mangosteen',
      nameId: 'Manggis',
      nameEn: 'Mangosteen',
      color: Color(0xFF6B2D5C),
      emoji: '🟣',
      benefit: BenefitTag.immunity,
      descriptionId: 'Manggis ratu buah. Putih lembut di dalam.',
      descriptionEn: 'Mangosteen is the queen of fruits. Soft white inside.',
    ),
    FruitData(
      id: 'jackfruit',
      nameId: 'Nangka',
      nameEn: 'Jackfruit',
      color: Color(0xFFE4B324),
      emoji: '🍈',
      benefit: BenefitTag.energy,
      descriptionId: 'Nangka besar dan manis.',
      descriptionEn: 'Jackfruit is big and sweet.',
    ),
    FruitData(
      id: 'soursop',
      nameId: 'Sirsak',
      nameEn: 'Soursop',
      color: Color(0xFF8FB339),
      emoji: '🥑',
      benefit: BenefitTag.immunity,
      descriptionId: 'Sirsak berduri lembut. Asam manis!',
      descriptionEn: 'Soursop is spiky and soft. Sweet & sour!',
    ),
    FruitData(
      id: 'kiwi',
      nameId: 'Kiwi',
      nameEn: 'Kiwi',
      color: AppColors.kiwi,
      emoji: '🥝',
      benefit: BenefitTag.immunity,
      descriptionId: 'Kiwi hijau dan segar.',
      descriptionEn: 'Kiwi is green and fresh.',
    ),
    FruitData(
      id: 'cherry',
      nameId: 'Ceri',
      nameEn: 'Cherry',
      color: Color(0xFFC1121F),
      emoji: '🍒',
      benefit: BenefitTag.brain,
      descriptionId: 'Ceri kecil dan manis!',
      descriptionEn: 'Cherry is small and sweet!',
    ),
    FruitData(
      id: 'blueberry',
      nameId: 'Blueberry',
      nameEn: 'Blueberry',
      color: AppColors.blueberry,
      emoji: '🫐',
      benefit: BenefitTag.brain,
      descriptionId: 'Blueberry biru kecil. Cerdaskan otak!',
      descriptionEn: 'Blueberry is small and blue. Smart brain food!',
    ),
    FruitData(
      id: 'lemon',
      nameId: 'Lemon',
      nameEn: 'Lemon',
      color: Color(0xFFFCEC52),
      emoji: '🍋',
      benefit: BenefitTag.immunity,
      descriptionId: 'Lemon kuning dan asam.',
      descriptionEn: 'Lemon is yellow and sour.',
    ),
    FruitData(
      id: 'lime',
      nameId: 'Jeruk Nipis',
      nameEn: 'Lime',
      color: Color(0xFFAACC00),
      emoji: '🍋',
      benefit: BenefitTag.immunity,
      descriptionId: 'Jeruk nipis hijau dan segar.',
      descriptionEn: 'Lime is green and tangy.',
    ),
    FruitData(
      id: 'pear',
      nameId: 'Pir',
      nameEn: 'Pear',
      color: Color(0xFFD0DB97),
      emoji: '🍐',
      benefit: BenefitTag.digestion,
      descriptionId: 'Pir manis dan berair.',
      descriptionEn: 'Pear is sweet and juicy.',
    ),
    FruitData(
      id: 'peach',
      nameId: 'Persik',
      nameEn: 'Peach',
      color: Color(0xFFFFAFA3),
      emoji: '🍑',
      benefit: BenefitTag.vitaminA,
      descriptionId: 'Persik lembut dan manis.',
      descriptionEn: 'Peach is soft and sweet.',
    ),
    FruitData(
      id: 'plum',
      nameId: 'Plum',
      nameEn: 'Plum',
      color: Color(0xFF8E2A50),
      emoji: '🟣',
      benefit: BenefitTag.digestion,
      descriptionId: 'Plum ungu dan kenyal.',
      descriptionEn: 'Plum is purple and chewy.',
    ),
    FruitData(
      id: 'pomegranate',
      nameId: 'Delima',
      nameEn: 'Pomegranate',
      color: Color(0xFFB1283A),
      emoji: '🍎',
      benefit: BenefitTag.immunity,
      descriptionId: 'Delima berbiji merah cerah.',
      descriptionEn: 'Pomegranate has bright red seeds.',
    ),
    FruitData(
      id: 'dragon',
      nameId: 'Buah Naga',
      nameEn: 'Dragon Fruit',
      color: AppColors.dragon,
      emoji: '🐉',
      benefit: BenefitTag.digestion,
      descriptionId: 'Buah naga merah muda. Berbintik unik!',
      descriptionEn: 'Dragon fruit is pink with unique dots!',
    ),
    FruitData(
      id: 'passion',
      nameId: 'Markisa',
      nameEn: 'Passion Fruit',
      color: Color(0xFFEDA614),
      emoji: '🥭',
      benefit: BenefitTag.immunity,
      descriptionId: 'Markisa harum dan asam manis.',
      descriptionEn: 'Passion fruit is fragrant and tangy sweet.',
    ),
  ];

  static FruitData byId(String id) =>
      all.firstWhere((FruitData f) => f.id == id, orElse: () => all.first);
}
