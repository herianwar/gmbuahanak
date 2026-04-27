import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppShadows {
  AppShadows._();

  static const List<BoxShadow> xs = <BoxShadow>[
    BoxShadow(
      offset: Offset(0, 3),
      blurRadius: 12,
      color: Color(0x0F2D1B4E),
    ),
  ];

  static const List<BoxShadow> soft = <BoxShadow>[
    BoxShadow(
      offset: Offset(0, 8),
      blurRadius: 24,
      color: Color(0x1A2D1B4E),
    ),
  ];

  static const List<BoxShadow> medium = <BoxShadow>[
    BoxShadow(
      offset: Offset(0, 14),
      blurRadius: 36,
      color: Color(0x242D1B4E),
    ),
  ];

  static const List<BoxShadow> strong = <BoxShadow>[
    BoxShadow(
      offset: Offset(0, 22),
      blurRadius: 52,
      color: Color(0x332D1B4E),
    ),
  ];

  static const List<BoxShadow> glowPink = <BoxShadow>[
    BoxShadow(
      offset: Offset(0, 14),
      blurRadius: 44,
      color: Color(0x66FF6B9D),
    ),
  ];

  static const List<BoxShadow> glowGold = <BoxShadow>[
    BoxShadow(
      offset: Offset(0, 12),
      blurRadius: 40,
      color: Color(0x80FFD700),
    ),
  ];

  static List<BoxShadow> fruitGlow(Color c) => <BoxShadow>[
        BoxShadow(
          offset: const Offset(0, 16),
          blurRadius: 32,
          color: c.withValues(alpha: 0.35),
        ),
      ];

  /// Neo-brutalist soft chunky shadow (offset only, no blur).
  static List<BoxShadow> chunky(Color c) => <BoxShadow>[
        BoxShadow(
          offset: const Offset(0, 8),
          color: Color.lerp(c, AppColors.textPrimary, 0.30) ?? c,
        ),
      ];
}
