import 'package:vector_math/vector_math_64.dart';

import 'glyph_type.dart';

class GlyphParticle {
  GlyphParticle({
    required this.id,
    required this.type,
    required this.position,
    Vector2? velocity,
    this.radius = 0.018,
    this.mass = 1,
    this.isGoalRelevant = true,
    this.isMovable = true,
  }) : velocity = velocity ?? Vector2.zero();

  final String id;
  final GlyphType type;
  final Vector2 position;
  final Vector2 velocity;
  final double radius;
  final double mass;
  final bool isGoalRelevant;
  final bool isMovable;

  String get symbol => type.symbol;

  GlyphParticle copy() => GlyphParticle(
    id: id,
    type: type,
    position: position.clone(),
    velocity: velocity.clone(),
    radius: radius,
    mass: mass,
    isGoalRelevant: isGoalRelevant,
    isMovable: isMovable,
  );
}
