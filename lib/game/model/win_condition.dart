import 'glyph_type.dart';

enum WinConditionType { collect, stabilize, separate, orbit, garden }

class WinCondition {
  const WinCondition({
    required this.type,
    required this.holdDuration,
    this.speedThreshold = 0.035,
    this.orbitInnerRadius = 0.12,
    this.orbitOuterRadius = 0.28,
    this.avoidCoreType,
    this.avoidCoreDistance,
  });

  final WinConditionType type;
  final double holdDuration;
  final double speedThreshold;
  final double orbitInnerRadius;
  final double orbitOuterRadius;
  final GlyphType? avoidCoreType;
  final double? avoidCoreDistance;
}
