# Android Release

1. Confirm application ID and namespace `com.beilak.glyphgravity`.
2. Configure a private upload keystore and release signing. Never commit passwords or keystores.
3. Confirm the Flutter/Android target SDK meets the current Google Play requirement at submission time.
4. Build and verify:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build appbundle --release --build-name=1.0.0 --build-number=1
```

Upload `build/app/outputs/bundle/release/app-release.aab` to an internal testing
track first. Complete Data safety as an ad-free app with local-only progress,
plus content rating, target audience, privacy policy, and store listing.

R8 is enabled by Flutter's release pipeline. If a future SDK needs keep rules, add them narrowly after reproducing the release-only issue.
