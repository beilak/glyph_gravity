import 'package:flutter/material.dart';

import 'glyph_type.dart';

enum ZoneShape { rectangle, circle }

class TargetZone {
  const TargetZone({
    required this.id,
    required this.bounds,
    this.label = 'TARGET',
    this.accepts = const {},
    this.shape = ZoneShape.rectangle,
  });

  final String id;
  final Rect bounds;
  final String label;
  final Set<GlyphType> accepts;
  final ZoneShape shape;

  bool acceptsType(GlyphType type) => accepts.isEmpty || accepts.contains(type);

  bool contains(Offset point, {double padding = 0}) {
    if (shape == ZoneShape.rectangle) {
      return bounds.deflate(padding).contains(point);
    }
    final radius = bounds.shortestSide / 2 - padding;
    return (point - bounds.center).distance <= radius;
  }
}

class ObstacleZone {
  const ObstacleZone({
    required this.bounds,
    this.solid = true,
    this.hazard = false,
    this.label = '#',
  });

  final Rect bounds;
  final bool solid;
  final bool hazard;
  final String label;
}
