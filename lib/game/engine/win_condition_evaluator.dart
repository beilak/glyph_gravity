import 'package:flutter/material.dart';

import '../model/game_state.dart';
import '../model/glyph_particle.dart';
import '../model/glyph_type.dart';
import '../model/win_condition.dart';

class WinConditionEvaluator {
  const WinConditionEvaluator();

  bool update(GameState state, double dt) {
    if (state.completed) return true;
    final condition = state.level.condition;
    final relevant = state.particles
        .where((particle) => particle.isGoalRelevant)
        .toList();

    final valid =
        !_violatesAvoidRule(state) &&
        switch (condition.type) {
          WinConditionType.collect => _allInAcceptedTargets(state, relevant),
          WinConditionType.stabilize =>
            relevant.isNotEmpty &&
                relevant.every(
                  (particle) =>
                      particle.velocity.length <= condition.speedThreshold,
                ),
          WinConditionType.separate => _allInAcceptedTargets(state, relevant),
          WinConditionType.garden =>
            _allInAcceptedTargets(state, relevant) &&
                relevant.every(
                  (particle) =>
                      particle.velocity.length <= condition.speedThreshold,
                ),
          WinConditionType.orbit => _inStableOrbit(state, relevant),
        };

    state.stableProgress = valid ? state.stableProgress + dt : 0;
    if (state.stableProgress >= condition.holdDuration) {
      state.completed = true;
    }
    return state.completed;
  }

  bool _allInAcceptedTargets(GameState state, List<GlyphParticle> particles) {
    if (particles.isEmpty || state.level.targets.isEmpty) return false;
    return particles.every((particle) {
      final point = Offset(particle.position.x, particle.position.y);
      return state.level.targets.any(
        (target) =>
            target.acceptsType(particle.type) &&
            target.contains(point, padding: particle.radius),
      );
    });
  }

  bool _inStableOrbit(GameState state, List<GlyphParticle> particles) {
    final core = state.particles
        .where((particle) => particle.type == GlyphType.core)
        .firstOrNull;
    if (core == null || particles.isEmpty) return false;
    final condition = state.level.condition;
    return particles.every((particle) {
      final distance = (particle.position - core.position).length;
      return distance >= condition.orbitInnerRadius &&
          distance <= condition.orbitOuterRadius &&
          particle.velocity.length <= condition.speedThreshold;
    });
  }

  bool _violatesAvoidRule(GameState state) {
    final condition = state.level.condition;
    if (condition.avoidCoreType == null ||
        condition.avoidCoreDistance == null) {
      return false;
    }
    final core = state.particles
        .where((particle) => particle.type == GlyphType.core)
        .firstOrNull;
    if (core == null) return false;
    return state.particles
        .where((particle) => particle.type == condition.avoidCoreType)
        .any(
          (particle) =>
              (particle.position - core.position).length <
              condition.avoidCoreDistance!,
        );
  }
}
