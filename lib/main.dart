import 'package:flutter/widgets.dart';

import 'app/glyph_gravity_app.dart';
import 'services/ads/ad_service.dart';
import 'services/progress_service.dart';
import 'services/settings_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final progress = await ProgressService.load();
  final settings = await SettingsService.load();
  final ads = createAdService();
  await ads.initialize();

  runApp(GlyphGravityApp(progress: progress, settings: settings, ads: ads));
}
