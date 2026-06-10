import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart';

import '../model/game_state.dart';
import '../model/level_definition.dart';
import 'physics_engine.dart';
import 'win_condition_evaluator.dart';

class LevelRunner extends ChangeNotifier {
  LevelRunner(this.level)
    : state = GameState.fromLevel(level),
      _physics = const PhysicsEngine(),
      _evaluator = const WinConditionEvaluator();

  static const fixedDt = 1 / 60;
  static const maxFrameTime = 0.1;

  final LevelDefinition level;
  final PhysicsEngine _physics;
  final WinConditionEvaluator _evaluator;
  GameState state;

  bool paused = false;
  Duration? _lastElapsed;
  double _accumulator = 0;

  void frame(Duration elapsed) {
    if (paused || state.completed) {
      _lastElapsed = elapsed;
      return;
    }
    final previous = _lastElapsed;
    _lastElapsed = elapsed;
    if (previous == null) {
      return;
    }

    final frameTime = ((elapsed - previous).inMicroseconds / 1000000)
        .clamp(0, maxFrameTime)
        .toDouble();
    _accumulator += frameTime;
    while (_accumulator >= fixedDt) {
      _physics.update(state, fixedDt);
      _evaluator.update(state, fixedDt);
      _accumulator -= fixedDt;
    }
    notifyListeners();
  }

  bool tap(Offset worldPosition) {
    if (paused ||
        state.completed ||
        !level.tapEnabled ||
        state.tapLimitReached) {
      return false;
    }
    state
      ..taps += 1
      ..pulses.add(
        AttractionPulse(Vector2(worldPosition.dx, worldPosition.dy)),
      );
    notifyListeners();
    return true;
  }

  bool swipe(Offset worldDelta) {
    if (paused ||
        state.completed ||
        !level.swipeEnabled ||
        worldDelta.distance < 0.03) {
      return false;
    }
    _physics.applySwipe(state, Vector2(worldDelta.dx, worldDelta.dy));
    notifyListeners();
    return true;
  }

  void applyHint() {
    if (level.targets.isEmpty) return;
    final center = level.targets.first.bounds.center;
    state.pulses.add(
      AttractionPulse(Vector2(center.dx, center.dy), lifetime: 1.2),
    );
    notifyListeners();
  }

  void setPaused(bool value) {
    paused = value;
    _lastElapsed = null;
    notifyListeners();
  }

  void restart() {
    state = GameState.fromLevel(level);
    paused = false;
    _lastElapsed = null;
    _accumulator = 0;
    notifyListeners();
  }
}
