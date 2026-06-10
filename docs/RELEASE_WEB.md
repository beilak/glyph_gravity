# Web Release

The Web build uses local preferences and `NullAdService`. It contains no active mobile ad integration.

```bash
flutter pub get
flutter analyze
flutter test
flutter build web --release
```

Deploy `build/web` to HTTPS static hosting. Configure the correct `--base-href` when hosting below a path, add cache headers carefully for `flutter_service_worker.js`, and verify portrait mobile plus wide desktop layouts.

Replace the generated favicon and manifest icons with exports of the original procedural launcher design. Add a production privacy/support URL and test keyboard, touch, mouse, refresh, and local-storage behavior.
