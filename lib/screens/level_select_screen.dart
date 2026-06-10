import 'package:flutter/material.dart';

import '../app/app_routes.dart';
import '../app/theme.dart';
import '../game/levels/level_catalog.dart';
import '../services/progress_service.dart';
import '../shared/widgets/screen_frame.dart';

class LevelSelectScreen extends StatelessWidget {
  const LevelSelectScreen({required this.progress, super.key});

  final ProgressService progress;

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Level Select',
      seed: 202,
      child: AnimatedBuilder(
        animation: progress,
        builder: (context, _) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 900
                  ? 5
                  : constraints.maxWidth >= 600
                  ? 3
                  : 2;
              return GridView.builder(
                padding: const EdgeInsets.all(18),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  childAspectRatio: 1.15,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: LevelCatalog.levels.length,
                itemBuilder: (context, index) {
                  final level = LevelCatalog.levels[index];
                  final unlocked = progress.isUnlocked(level.id);
                  final complete = progress.isCompleted(level.id);
                  final record = progress.recordFor(level.id);
                  return Semantics(
                    button: unlocked,
                    label:
                        'Level ${level.id}, ${level.title}, ${complete
                            ? 'completed'
                            : unlocked
                            ? 'unlocked'
                            : 'locked'}',
                    child: InkWell(
                      onTap: unlocked
                          ? () => Navigator.pushNamed(
                              context,
                              AppRoutes.game,
                              arguments: level.id,
                            )
                          : null,
                      borderRadius: BorderRadius.circular(14),
                      child: Ink(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: unlocked
                              ? AppColors.panel.withValues(alpha: .9)
                              : AppColors.panel.withValues(alpha: .48),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: complete
                                ? AppColors.mint.withValues(alpha: .7)
                                : AppColors.muted.withValues(
                                    alpha: unlocked ? .25 : .1,
                                  ),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  level.id.toString().padLeft(2, '0'),
                                  style: const TextStyle(
                                    color: AppColors.cyan,
                                    fontSize: 18,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  complete
                                      ? '✓'
                                      : unlocked
                                      ? '*'
                                      : '×',
                                  style: TextStyle(
                                    color: complete
                                        ? AppColors.mint
                                        : AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Text(
                              level.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.text,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              level.chapter,
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 11,
                              ),
                            ),
                            if (record != null)
                              Text(
                                '${record.bestTime.toStringAsFixed(1)}s • ${record.bestTaps} taps',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 10,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
