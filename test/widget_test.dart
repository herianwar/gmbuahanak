import 'package:buahceria/core/constants/app_constants.dart';
import 'package:buahceria/core/constants/fruit_constants.dart';
import 'package:buahceria/core/constants/game_constants.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Static datasets', () {
    test('30+ fruits are defined', () {
      expect(FruitConstants.all.length, greaterThanOrEqualTo(30));
    });

    test('All fruits have unique ids', () {
      final Set<String> ids =
          FruitConstants.all.map((dynamic f) => f.id).toSet();
      expect(ids.length, equals(FruitConstants.all.length));
    });

    test('Seven game modes', () {
      expect(GameConstants.games.length, equals(7));
    });

    test('App constants present', () {
      expect(AppConstants.appName, isNotEmpty);
      expect(AppConstants.packageId, equals('com.buahceria.app'));
    });
  });
}
