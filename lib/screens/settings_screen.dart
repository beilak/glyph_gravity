import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/app_routes.dart';
import '../services/privacy/privacy_config.dart';
import '../services/progress_service.dart';
import '../services/settings_service.dart';
import '../shared/widgets/ascii_panel.dart';
import '../shared/widgets/screen_frame.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    required this.settings,
    required this.progress,
    super.key,
  });

  final SettingsService settings;
  final ProgressService progress;

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Settings',
      seed: 303,
      child: AnimatedBuilder(
        animation: settings,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: AsciiPanel(
                    child: Column(
                      children: [
                        SwitchListTile(
                          title: const Text('Sound'),
                          subtitle: const Text(
                            'Reserved for future generated sound cues.',
                          ),
                          value: settings.soundEnabled,
                          onChanged: settings.setSoundEnabled,
                        ),
                        SwitchListTile(
                          title: const Text('Haptics'),
                          subtitle: const Text('Subtle mobile touch feedback.'),
                          value: settings.hapticsEnabled,
                          onChanged: settings.setHapticsEnabled,
                        ),
                        SwitchListTile(
                          title: const Text('Reduce motion'),
                          subtitle: const Text(
                            'Removes ambient target and pulse motion.',
                          ),
                          value: settings.reduceMotion,
                          onChanged: settings.setReduceMotion,
                        ),
                        const Divider(),
                        ListTile(
                          title: const Text('Privacy'),
                          subtitle: const Text(
                            'Review how local progress and settings are stored.',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () =>
                              Navigator.pushNamed(context, AppRoutes.privacy),
                        ),
                        ListTile(
                          title: const Text('Privacy policy'),
                          subtitle: const Text(PrivacyConfig.policyUrl),
                          trailing: const Icon(Icons.open_in_new, size: 18),
                          onTap: () =>
                              launchUrl(Uri.parse(PrivacyConfig.policyUrl)),
                        ),
                        ListTile(
                          title: const Text('Support'),
                          subtitle: const Text(PrivacyConfig.supportUrl),
                          trailing: const Icon(Icons.open_in_new, size: 18),
                          onTap: () =>
                              launchUrl(Uri.parse(PrivacyConfig.supportUrl)),
                        ),
                        ListTile(
                          title: const Text('Reset progress'),
                          subtitle: const Text(
                            'Lock levels 2–15 and clear best results.',
                          ),
                          onTap: () => _confirmReset(context),
                        ),
                        FutureBuilder<PackageInfo>(
                          future: PackageInfo.fromPlatform(),
                          builder: (context, snapshot) => ListTile(
                            title: const Text('App version'),
                            trailing: Text(
                              snapshot.hasData
                                  ? '${snapshot.data!.version} (${snapshot.data!.buildNumber})'
                                  : '1.0.0',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final reset = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset all progress?'),
        content: const Text(
          'Settings are kept. Completed levels and best results are removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (reset == true) await progress.reset();
  }
}
