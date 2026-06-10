import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/privacy/privacy_config.dart';
import '../shared/widgets/ascii_panel.dart';
import '../shared/widgets/screen_frame.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Privacy',
      seed: 404,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: AsciiPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'A QUIET, LOCAL GAME',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      '• Glyph Gravity does not require an account or sign-in.',
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Level progress and settings are stored locally on this device.',
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• The game does not operate its own analytics or remote player database.',
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Version 1 contains no advertising SDK and shows no ads.',
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• The game does not sell or share personal information.',
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Removing the app also removes its locally stored progress and settings.',
                    ),
                    const SizedBox(height: 22),
                    FilledButton(
                      onPressed: () =>
                          launchUrl(Uri.parse(PrivacyConfig.policyUrl)),
                      child: const Text('Privacy Policy'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
