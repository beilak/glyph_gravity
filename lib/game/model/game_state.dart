import 'package:vector_math/vector_math_64.dart';

import 'glyph_particle.dart';
import 'level_definition.dart';

class AttractionPulse {
  AttractionPulse(this.position, {this.lifetime = 0.85});

  final Vector2 position;
  final double lifetime;
  double age = 0;

  double get progress => (age / lifetime).clamp(0, 1);
  bool get expired => age >= lifetime;
}

class GameState {
  GameState.fromLevel(this.level)
    : particles = [
        for (var i = 0; i < level.glyphs.length; i++) level.glyphs[i].build(i),
      ];

  final LevelDefinition level;
  final List<GlyphParticle> particles;
  final List<AttractionPulse> pulses = [];
  double elapsed = 0;
  double stableProgress = 0;
  int taps = 0;
  bool completed = false;

  bool get tapLimitReached => level.maxTaps != null && taps >= level.maxTaps!;
}
