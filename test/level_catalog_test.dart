import 'package:flutter_test/flutter_test.dart';
import 'package:glyph_gravity/game/levels/level_catalog.dart';

void main() {
  test('catalog contains 15 ordered and valid levels', () {
    expect(LevelCatalog.levels, hasLength(15));
    expect(
      LevelCatalog.levels.map((level) => level.id),
      orderedEquals(List.generate(15, (index) => index + 1)),
    );

    for (final level in LevelCatalog.levels) {
      expect(level.title, isNotEmpty);
      expect(level.instruction, isNotEmpty);
      expect(level.glyphs, isNotEmpty);
      expect(level.seed, isNonZero);
      expect(level.condition.holdDuration, greaterThan(0));
    }
  });

  test('swipe is introduced at level 11', () {
    expect(
      LevelCatalog.levels.take(10).every((level) => !level.swipeEnabled),
      isTrue,
    );
    expect(LevelCatalog.byId(11).swipeEnabled, isTrue);
  });
}
