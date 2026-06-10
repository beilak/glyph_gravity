import 'package:flutter/material.dart';

class GameGestureLayer extends StatefulWidget {
  const GameGestureLayer({
    required this.onTap,
    required this.onSwipe,
    required this.child,
    super.key,
  });

  final ValueChanged<Offset> onTap;
  final ValueChanged<Offset> onSwipe;
  final Widget child;

  @override
  State<GameGestureLayer> createState() => _GameGestureLayerState();
}

class _GameGestureLayerState extends State<GameGestureLayer> {
  Offset _drag = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        Offset normalize(Offset local) => Offset(
          (local.dx / size.width).clamp(0, 1),
          (local.dy / size.height).clamp(0, 1),
        );

        return Semantics(
          label:
              'Glyph physics play field. Tap to pull glyphs. Swipe when the level allows wind.',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (details) =>
                widget.onTap(normalize(details.localPosition)),
            onPanStart: (_) => _drag = Offset.zero,
            onPanUpdate: (details) => _drag += details.delta,
            onPanEnd: (_) {
              widget.onSwipe(
                Offset(_drag.dx / size.width, _drag.dy / size.height),
              );
              _drag = Offset.zero;
            },
            child: widget.child,
          ),
        );
      },
    );
  }
}
