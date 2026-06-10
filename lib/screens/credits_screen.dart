import 'package:flutter/material.dart';

import '../app/theme.dart';
import '../shared/widgets/ascii_panel.dart';
import '../shared/widgets/screen_frame.dart';

class CreditsScreen extends StatelessWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Credits',
      seed: 505,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: AsciiPanel(
              child: Column(
                children: [
                  const Text(
                    '*  +  o  @  -  *',
                    style: TextStyle(color: AppColors.cyan, fontSize: 20),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'GLYPH GRAVITY',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'An original calm physics puzzle built entirely from text, mathematical shapes, and procedural drawing.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Design, code, levels, and visual system: Glyph Gravity team',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Built with Flutter',
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'No external gameplay art or audio assets are used.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.mint),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
