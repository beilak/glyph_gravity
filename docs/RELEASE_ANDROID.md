# Android Release

1. Set the final `applicationId` and namespace in `android/app/build.gradle.kts`; move `MainActivity.kt` to the matching package.
2. Replace the Google test app ID in `AndroidManifest.xml` and test ad units in `mobile_ad_service.dart`.
3. Configure a private upload keystore and release signing. Never commit passwords or keystores.
4. Confirm the Flutter/Android target SDK meets the current Google Play requirement at submission time.
5. Build and verify:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build appbundle --release --build-name=1.0.0 --build-number=1
```

Upload `build/app/outputs/bundle/release/app-release.aab` to an internal testing track first. Complete ads, Data safety, content rating, target audience, privacy policy, and store listing declarations.

R8 is enabled by Flutter's release pipeline. If a future SDK needs keep rules, add them narrowly after reproducing the release-only issue.
