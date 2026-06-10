import 'package:flutter/material.dart';

import '../app/app_routes.dart';
import '../app/theme.dart';
import '../game/rendering/procedural_background.dart';
import '../services/progress_service.dart';
import '../shared/widgets/ascii_panel.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({required this.progress, super.key});

  final ProgressService progress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProceduralBackground(
        seed: 101,
        density: 46,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: AsciiPanel(
                  child: Column(
                    children: [
                      const Text(
                        '*   @   *',
                        style: TextStyle(color: AppColors.cyan, fontSize: 22),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'GLYPH\nGRAVITY',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Calm physics puzzles in a living ASCII universe.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.muted),
                      ),
                      const SizedBox(height: 30),
                      FilledButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.game,
                          arguments: progress.nextPlayableLevel,
                        ),
                        child: Text(
                          progress.completedLevels.isEmpty
                              ? 'Play'
                              : 'Continue',
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRoutes.levels),
                        child: const Text('Levels'),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRoutes.settings),
                        child: const Text('Settings'),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pushNamed(context, AppRoutes.privacy),
                            child: const Text('Privacy'),
                          ),
                          TextButton(
                            onPressed: () =>
                                Navigator.pushNamed(context, AppRoutes.credits),
                            child: const Text('Credits'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
