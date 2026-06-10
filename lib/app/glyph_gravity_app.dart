import 'package:flutter/material.dart';

import '../game/levels/level_catalog.dart';
import '../game/ui/game_screen.dart';
import '../screens/credits_screen.dart';
import '../screens/level_select_screen.dart';
import '../screens/main_menu_screen.dart';
import '../screens/privacy_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/splash_screen.dart';
import '../services/ads/ad_service.dart';
import '../services/progress_service.dart';
import '../services/settings_service.dart';
import 'app_routes.dart';
import 'theme.dart';

class GlyphGravityApp extends StatelessWidget {
  const GlyphGravityApp({
    required this.progress,
    required this.settings,
    required this.ads,
    super.key,
  });

  final ProgressService progress;
  final SettingsService settings;
  final AdService ads;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Glyph Gravity',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: (route) {
        final builder = switch (route.name) {
          AppRoutes.splash => (_) => const SplashScreen(),
          AppRoutes.menu => (_) => MainMenuScreen(progress: progress),
          AppRoutes.levels => (_) => LevelSelectScreen(progress: progress),
          AppRoutes.settings => (_) => SettingsScreen(
            settings: settings,
            progress: progress,
          ),
          AppRoutes.privacy => (_) => const PrivacyScreen(),
          AppRoutes.credits => (_) => const CreditsScreen(),
          AppRoutes.game => (_) {
            final levelId =
                route.arguments as int? ?? progress.nextPlayableLevel;
            return GameScreen(
              level: LevelCatalog.byId(levelId),
              progress: progress,
              settings: settings,
              ads: ads,
            );
          },
          _ => (_) => MainMenuScreen(progress: progress),
        };
        return MaterialPageRoute<void>(builder: builder, settings: route);
      },
    );
  }
}
