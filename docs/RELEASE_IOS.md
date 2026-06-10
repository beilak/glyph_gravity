# iOS Release

1. Join the paid Apple Developer Program before uploading to TestFlight.
2. Open `ios/Runner.xcworkspace` and confirm bundle ID
   `com.beilak.glyphgravity`, team, and automatic signing.
3. Verify the icon and launch screen on iPhone and iPad.
4. Publish `privacy.html` and `support.html` with GitHub Pages.
5. In App Store Connect, report that version 1 does not collect data and does
   not contain advertising or tracking.
6. Review privacy manifests for the final dependency set.
7. Build:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build ios --release --build-name=1.0.0 --build-number=1
```

Archive from Xcode, validate, then distribute through TestFlight. A free Apple
ID can run development builds on personal devices, but TestFlight and App Store
Connect uploads require paid Apple Developer Program membership.
