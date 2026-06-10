import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../model/game_state.dart';

class GameHud extends StatelessWidget {
  const GameHud({required this.state, required this.onPause, super.key});

  final GameState state;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context) {
    final condition = state.level.condition;
    final progress = (state.stableProgress / condition.holdDuration)
        .clamp(0, 1)
        .toDouble();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${state.level.id.toString().padLeft(2, '0')}  ${state.level.title}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      state.level.instruction,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Pause',
                onPressed: onPause,
                icon: const Icon(Icons.pause_rounded),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    color: AppColors.mint,
                    backgroundColor: AppColors.panelBright,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                _progressLabel(state),
                style: const TextStyle(color: AppColors.muted, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _progressLabel(GameState state) {
    final seconds = (state.level.condition.holdDuration - state.stableProgress)
        .clamp(0, 99)
        .ceil();
    if (state.tapLimitReached && !state.completed) return 'LIMIT • RESTART';
    final tapPart = state.level.maxTaps == null
        ? '${state.taps} TAPS'
        : '${state.taps}/${state.level.maxTaps} TAPS';
    return state.stableProgress > 0 ? 'HOLD $seconds • $tapPart' : tapPart;
  }
}
