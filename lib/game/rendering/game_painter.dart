import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../model/game_state.dart';
import '../model/glyph_particle.dart';
import '../model/glyph_type.dart';
import '../model/zones.dart';

class GamePainter extends CustomPainter {
  const GamePainter({required this.state, required this.reduceMotion});

  final GameState state;
  final bool reduceMotion;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.background);
    _drawGrid(canvas, size);
    for (final target in state.level.targets) {
      _drawTarget(canvas, size, target);
    }
    for (final obstacle in state.level.obstacles) {
      _drawObstacle(canvas, size, obstacle);
    }
    for (final pulse in state.pulses) {
      _drawPulse(
        canvas,
        size,
        pulse.position.x,
        pulse.position.y,
        pulse.progress,
      );
    }
    for (final particle in state.particles) {
      _drawGlyph(canvas, size, particle);
    }
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.mint.withValues(alpha: .025)
      ..strokeWidth = 1;
    for (var i = 1; i < 12; i++) {
      final x = size.width * i / 12;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var i = 1; i < 16; i++) {
      final y = size.height * i / 16;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _drawTarget(Canvas canvas, Size size, TargetZone target) {
    final rect = _scaleRect(target.bounds, size);
    final pulse = reduceMotion ? 0.0 : math.sin(state.elapsed * 2.2) * .03;
    final fill = Paint()..color = AppColors.mint.withValues(alpha: .07 + pulse);
    final border = Paint()
      ..color = AppColors.mint.withValues(alpha: .65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    if (target.shape == ZoneShape.circle) {
      canvas.drawOval(rect, fill);
      canvas.drawOval(rect, border);
      final inner = rect.deflate(rect.shortestSide * .28);
      canvas.drawOval(
        inner,
        Paint()
          ..color = AppColors.mint.withValues(alpha: .28)
          ..style = PaintingStyle.stroke,
      );
    } else {
      final rounded = RRect.fromRectAndRadius(rect, const Radius.circular(12));
      canvas.drawRRect(rounded, fill);
      canvas.drawRRect(rounded, border);
    }
    _drawText(
      canvas,
      target.label,
      rect.center,
      AppColors.mint.withValues(alpha: .72),
      math.max(10, size.shortestSide * .024),
    );
  }

  void _drawObstacle(Canvas canvas, Size size, ObstacleZone obstacle) {
    final rect = _scaleRect(obstacle.bounds, size);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(4)),
      Paint()..color = AppColors.coral.withValues(alpha: .1),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(4)),
      Paint()
        ..color = AppColors.coral.withValues(alpha: .55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    const step = 18.0;
    for (double y = rect.top + 8; y < rect.bottom - 4; y += step) {
      for (double x = rect.left + 8; x < rect.right - 4; x += step) {
        _drawText(
          canvas,
          obstacle.label,
          Offset(x, y),
          AppColors.coral.withValues(alpha: .65),
          12,
        );
      }
    }
  }

  void _drawPulse(
    Canvas canvas,
    Size size,
    double x,
    double y,
    double progress,
  ) {
    final center = Offset(x * size.width, y * size.height);
    final maxRadius = size.shortestSide * .22;
    final paint = Paint()
      ..color = AppColors.cyan.withValues(alpha: (1 - progress) * .65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, maxRadius * (.15 + progress), paint);
    if (!reduceMotion) {
      canvas.drawCircle(
        center,
        maxRadius * (.05 + progress * .7),
        paint..strokeWidth = 1,
      );
    }
    _drawText(
      canvas,
      '+',
      center,
      AppColors.cyan.withValues(alpha: 1 - progress),
      12,
    );
  }

  void _drawGlyph(Canvas canvas, Size size, GlyphParticle particle) {
    final center = Offset(
      particle.position.x * size.width,
      particle.position.y * size.height,
    );
    final color = switch (particle.type) {
      GlyphType.star => AppColors.amber,
      GlyphType.dust => AppColors.muted.withValues(alpha: .5),
      GlyphType.core => AppColors.cyan,
      GlyphType.obstacle => AppColors.coral,
      GlyphType.positive => AppColors.mint,
      GlyphType.negative => AppColors.coral,
      GlyphType.neutral => AppColors.text,
      GlyphType.wave => AppColors.cyan,
    };
    final fontSize = math
        .max(11, size.shortestSide * particle.radius * 2.1)
        .toDouble();
    if (particle.type == GlyphType.core) {
      canvas.drawCircle(
        center,
        fontSize * 1.15,
        Paint()
          ..color = AppColors.cyan.withValues(alpha: .16)
          ..style = PaintingStyle.stroke,
      );
    }
    _drawText(
      canvas,
      particle.symbol,
      center,
      color,
      fontSize,
      bold: particle.isGoalRelevant,
    );
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset center,
    Color color,
    double fontSize, {
    bool bold = false,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontFamily: 'monospace',
          fontSize: fontSize,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      center - Offset(painter.width / 2, painter.height / 2),
    );
  }

  Rect _scaleRect(Rect rect, Size size) => Rect.fromLTRB(
    rect.left * size.width,
    rect.top * size.height,
    rect.right * size.width,
    rect.bottom * size.height,
  );

  @override
  bool shouldRepaint(covariant GamePainter oldDelegate) => true;
}
