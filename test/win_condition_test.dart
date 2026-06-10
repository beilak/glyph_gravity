import 'package:flutter_test/flutter_test.dart';
import 'package:glyph_gravity/game/engine/win_condition_evaluator.dart';
import 'package:glyph_gravity/game/levels/level_catalog.dart';
import 'package:glyph_gravity/game/model/game_state.dart';

void main() {
  test('collect condition completes after the configured hold time', () {
    final state = GameState.fromLevel(LevelCatalog.byId(1));
    final target = state.level.targets.single.bounds.center;
    for (final particle in state.particles) {
      particle.position.setValues(target.dx, target.dy);
      particle.velocity.setZero();
    }
    const evaluator = WinConditionEvaluator();

    for (var i = 0; i < 181; i++) {
      evaluator.update(state, 1 / 60);
    }

    expect(state.completed, isTrue);
  });

  test('leaving a target resets stable progress', () {
    final state = GameState.fromLevel(LevelCatalog.byId(1));
    final target = state.level.targets.single.bounds.center;
    for (final particle in state.particles) {
      particle.position.setValues(target.dx, target.dy);
    }
    const evaluator = WinConditionEvaluator();
    evaluator.update(state, 1);
    state.particles.first.position.setValues(.02, .02);

    evaluator.update(state, 1 / 60);

    expect(state.stableProgress, 0);
  });
}
