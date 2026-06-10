import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart';

import 'glyph_particle.dart';
import 'glyph_type.dart';
import 'win_condition.dart';
import 'zones.dart';

class GlyphSpawn {
  const GlyphSpawn({
    required this.type,
    required this.x,
    required this.y,
    this.vx = 0,
    this.vy = 0,
    this.radius = 0.018,
    this.mass = 1,
    this.goalRelevant = true,
    this.movable = true,
  });

  final GlyphType type;
  final double x;
  final double y;
  final double vx;
  final double vy;
  final double radius;
  final double mass;
  final bool goalRelevant;
  final bool movable;

  GlyphParticle build(int index) => GlyphParticle(
    id: '${type.name}-$index',
    type: type,
    position: Vector2(x, y),
    velocity: Vector2(vx, vy),
    radius: radius,
    mass: mass,
    isGoalRelevant: goalRelevant,
    isMovable: movable,
  );
}

class LevelDefinition {
  const LevelDefinition({
    required this.id,
    required this.chapter,
    required this.title,
    required this.instruction,
    required this.seed,
    required this.glyphs,
    required this.targets,
    required this.condition,
    this.obstacles = const [],
    this.tapEnabled = true,
    this.swipeEnabled = false,
    this.maxTaps,
    this.gravity = Offset.zero,
    this.damping = 0.985,
    this.bounce = 0.56,
    this.pulseStrength = 0.5,
    this.windStrength = 0.16,
  });

  final int id;
  final String chapter;
  final String title;
  final String instruction;
  final int seed;
  final List<GlyphSpawn> glyphs;
  final List<TargetZone> targets;
  final List<ObstacleZone> obstacles;
  final WinCondition condition;
  final bool tapEnabled;
  final bool swipeEnabled;
  final int? maxTaps;
  final Offset gravity;
  final double damping;
  final double bounce;
  final double pulseStrength;
  final double windStrength;
}
