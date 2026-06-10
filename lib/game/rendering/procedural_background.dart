import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme.dart';

class ProceduralBackground extends StatelessWidget {
  const ProceduralBackground({
    required this.child,
    this.seed = 42,
    this.density = 34,
    super.key,
  });

  final Widget child;
  final int seed;
  final int density;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(
          painter: ProceduralBackgroundPainter(seed: seed, density: density),
        ),
        child,
      ],
    );
  }
}

class ProceduralBackgroundPainter extends CustomPainter {
  ProceduralBackgroundPainter({required this.seed, this.density = 34});

  final int seed;
  final int density;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.background);
    final grid = Paint()
      ..color = AppColors.mint.withValues(alpha: .035)
      ..strokeWidth = 1;
    const spacing = 42.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final random = math.Random(seed);
    for (var i = 0; i < density; i++) {
      final glyph = i % 5 == 0 ? '*' : '.';
      final painter = TextPainter(
        text: TextSpan(
          text: glyph,
          style: TextStyle(
            color: AppColors.mint.withValues(
              alpha: .08 + random.nextDouble() * .1,
            ),
            fontSize: glyph == '*' ? 12 : 10,
            fontFamily: 'monospace',
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(
        canvas,
        Offset(
          random.nextDouble() * size.width,
          random.nextDouble() * size.height,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant ProceduralBackgroundPainter oldDelegate) {
    return seed != oldDelegate.seed || density != oldDelegate.density;
  }
}
