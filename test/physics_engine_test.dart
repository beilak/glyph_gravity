import 'package:flutter_test/flutter_test.dart';
import 'package:glyph_gravity/game/engine/physics_engine.dart';
import 'package:glyph_gravity/game/model/game_state.dart';
import 'package:glyph_gravity/game/model/glyph_type.dart';
import 'package:glyph_gravity/game/model/level_definition.dart';
import 'package:glyph_gravity/game/model/win_condition.dart';
import 'package:vector_math/vector_math_64.dart';

void main() {
  const engine = PhysicsEngine();

  test('tap attraction accelerates a glyph toward the pulse', () {
    final state = GameState.fromLevel(_level());
    state.pulses.add(AttractionPulse(Vector2(.8, .5)));

    engine.update(state, 1 / 60);

    expect(state.particles.single.velocity.x, greaterThan(0));
    expect(state.particles.single.velocity.y.abs(), lessThan(.0001));
  });

  test('wall collision clamps position and bounces softly', () {
    final state = GameState.fromLevel(_level(x: .98, vx: .5));

    for (var i = 0; i < 8; i++) {
      engine.update(state, 1 / 60);
    }

    expect(state.particles.single.position.x, lessThanOrEqualTo(.982));
    expect(state.particles.single.velocity.x, lessThan(0));
  });
}

LevelDefinition _level({double x = .2, double vx = 0}) => LevelDefinition(
  id: 1,
  chapter: 'TEST',
  title: 'Test',
  instruction: 'Test',
  seed: 1,
  glyphs: [GlyphSpawn(type: GlyphType.star, x: x, y: .5, vx: vx)],
  targets: const [],
  condition: const WinCondition(
    type: WinConditionType.stabilize,
    holdDuration: 1,
  ),
  pulseStrength: .2,
);
