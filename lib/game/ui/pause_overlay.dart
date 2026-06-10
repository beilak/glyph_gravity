import 'package:flutter/material.dart';

import '../../app/app_routes.dart';
import '../../app/theme.dart';

class PauseOverlay extends StatelessWidget {
  const PauseOverlay({
    required this.onResume,
    required this.onRestart,
    required this.onHint,
    super.key,
  });

  final VoidCallback onResume;
  final VoidCallback onRestart;
  final VoidCallback onHint;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background.withValues(alpha: .92),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'FIELD PAUSED',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: onResume, child: const Text('Resume')),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: onRestart,
                child: const Text('Restart'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: onHint,
                child: const Text('Optional hint'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.levels,
                  (route) => route.settings.name == AppRoutes.menu,
                ),
                child: const Text('Level Select'),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.settings),
                child: const Text('Settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
