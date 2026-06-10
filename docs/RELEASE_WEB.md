# Web Release

The Web build uses local preferences and contains no advertising integration.

```bash
flutter pub get
flutter analyze
flutter test
flutter build web --release
```

Deploy `build/web` to HTTPS static hosting. Configure the correct `--base-href` when hosting below a path, add cache headers carefully for `flutter_service_worker.js`, and verify portrait mobile plus wide desktop layouts.

The favicon and manifest icons use the same original launcher artwork as the
mobile builds. Test keyboard, touch, mouse, refresh, and local-storage behavior.
