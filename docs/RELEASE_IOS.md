# iOS Release

1. Open `ios/Runner.xcworkspace` in Xcode and set the final bundle ID, team, signing, and capabilities.
2. Replace the Google test app ID in `Info.plist` and test ad units in `mobile_ad_service.dart`.
3. Set the app icon and verify the generated launch screen on phone and tablet.
4. Review privacy manifests and App Store privacy labels for every final dependency.
5. Add ATT copy only if the production advertising configuration requests tracking.
6. Build:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build ios --release --build-name=1.0.0 --build-number=1
```

Archive from Xcode, validate, then distribute through TestFlight. Signing and App Store upload require an Apple Developer account.
