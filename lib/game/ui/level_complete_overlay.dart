import 'package:flutter/material.dart';

import '../../app/theme.dart';

class LevelCompleteOverlay extends StatelessWidget {
  const LevelCompleteOverlay({
    required this.levelId,
    required this.elapsed,
    required this.taps,
    required this.onNext,
    required this.onReplay,
    super.key,
  });

  final int levelId;
  final double elapsed;
  final int taps;
  final VoidCallback onNext;
  final VoidCallback onReplay;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background.withValues(alpha: .94),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '✓',
                style: TextStyle(color: AppColors.mint, fontSize: 54),
              ),
              Text(
                'LEVEL CALMED',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              Text('${elapsed.toStringAsFixed(1)} seconds  •  $taps taps'),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: onNext,
                child: Text(levelId < 15 ? 'Next Level' : 'Level Select'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(onPressed: onReplay, child: const Text('Replay')),
            ],
          ),
        ),
      ),
    );
  }
}
