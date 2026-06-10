import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart';

import '../model/game_state.dart';
import '../model/glyph_particle.dart';
import '../model/zones.dart';

class PhysicsEngine {
  const PhysicsEngine();

  static const double maxSpeed = 0.7;
  static const double minForceDistance = 0.075;

  void update(GameState state, double dt) {
    final level = state.level;
    state.elapsed += dt;

    for (final pulse in state.pulses) {
      pulse.age += dt;
    }
    state.pulses.removeWhere((pulse) => pulse.expired);

    for (final particle in state.particles) {
      if (!particle.isMovable) continue;

      particle.velocity.x += level.gravity.dx * dt;
      particle.velocity.y += level.gravity.dy * dt;

      for (final pulse in state.pulses) {
        final delta = pulse.position - particle.position;
        final distance = math.max(delta.length, minForceDistance);
        if (delta.length2 == 0) continue;

        final fade = 1 - pulse.progress;
        final acceleration =
            level.pulseStrength *
            fade /
            math.pow(distance, 1.25) /
            particle.mass;
        particle.velocity.add(delta.normalized() * acceleration * dt);
      }

      final frameDamping = math.pow(level.damping, dt * 60).toDouble();
      particle.velocity.scale(frameDamping);
      if (particle.velocity.length > maxSpeed) {
        particle.velocity
          ..normalize()
          ..scale(maxSpeed);
      }

      final previous = particle.position.clone();
      particle.position.add(particle.velocity * dt);
      _collideWithWalls(particle, level.bounce);
      for (final obstacle in level.obstacles.where((zone) => zone.solid)) {
        _collideWithObstacle(particle, previous, obstacle, level.bounce);
      }
    }
  }

  void applySwipe(GameState state, Vector2 swipe) {
    if (swipe.length < 0.01) return;
    final impulse = swipe.normalized() * state.level.windStrength;
    for (final particle in state.particles.where((item) => item.isMovable)) {
      particle.velocity.add(impulse / math.sqrt(particle.mass));
    }
  }

  void _collideWithWalls(GlyphParticle particle, double bounce) {
    final radius = particle.radius;
    if (particle.position.x < radius) {
      particle.position.x = radius;
      particle.velocity.x = particle.velocity.x.abs() * bounce;
    } else if (particle.position.x > 1 - radius) {
      particle.position.x = 1 - radius;
      particle.velocity.x = -particle.velocity.x.abs() * bounce;
    }
    if (particle.position.y < radius) {
      particle.position.y = radius;
      particle.velocity.y = particle.velocity.y.abs() * bounce;
    } else if (particle.position.y > 1 - radius) {
      particle.position.y = 1 - radius;
      particle.velocity.y = -particle.velocity.y.abs() * bounce;
    }
  }

  void _collideWithObstacle(
    GlyphParticle particle,
    Vector2 previous,
    ObstacleZone obstacle,
    double bounce,
  ) {
    final expanded = obstacle.bounds.inflate(particle.radius);
    final point = Offset(particle.position.x, particle.position.y);
    if (!expanded.contains(point)) return;

    final previousPoint = Offset(previous.x, previous.y);
    if (previousPoint.dx <= expanded.left) {
      particle.position.x = expanded.left;
      particle.velocity.x = -particle.velocity.x.abs() * bounce;
    } else if (previousPoint.dx >= expanded.right) {
      particle.position.x = expanded.right;
      particle.velocity.x = particle.velocity.x.abs() * bounce;
    } else if (previousPoint.dy <= expanded.top) {
      particle.position.y = expanded.top;
      particle.velocity.y = -particle.velocity.y.abs() * bounce;
    } else {
      particle.position.y = expanded.bottom;
      particle.velocity.y = particle.velocity.y.abs() * bounce;
    }
  }
}
