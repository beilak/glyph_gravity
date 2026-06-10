# Glyph Gravity

Calm physics puzzles in a living ASCII universe, built with Flutter for iOS,
Android, and Web. All gameplay visuals are rendered from text and mathematical
shapes with `CustomPainter`; there are no gameplay image or audio assets.

## Requirements

- Flutter 3.41.5 or a compatible stable release
- Dart 3.11.3 or a compatible version supplied by Flutter
- Chrome for Web development
- Android SDK, API 36, Java 17, and an emulator or physical device for Android
- macOS, Xcode, CocoaPods, and an installed iOS Simulator runtime for iOS

Check the local installation before running the game:

```bash
flutter doctor -v
flutter devices
```

## Initial Setup

Run these commands from the repository root:

```bash
flutter pub get
flutter analyze
flutter test
```

To see the targets currently available to Flutter:

```bash
flutter devices
flutter emulators
```

Pass a device name or ID to `flutter run -d`. This avoids Flutter prompting when
more than one target is available.

## Run on Web

Start the game in Chrome:

```bash
flutter run -d chrome
```

Flutter opens a development URL automatically. Keep the command running for hot
reload, and press `r` in the terminal after a code change if reload does not run
automatically. Press `q` to stop the application.

## Run on Android

Start an Android emulator from Android Studio, or connect a physical Android
device with USB debugging enabled. Confirm that Flutter can see it:

```bash
flutter devices
adb devices
```

Then run with the displayed Android device ID:

```bash
flutter run -d <android-device-id>
```

If only one Android target is connected, this is also sufficient:

```bash
flutter run
```

For a physical device that has not been used with this computer before, unlock
the device and accept its USB debugging authorization prompt.

## Run on iOS Simulator

Select the full Xcode installation once:

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

If changing the global Xcode selection is not desired, set it for the current
terminal session instead:

```bash
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
```

Install the Flutter packages and iOS pods:

```bash
flutter pub get
cd ios
pod install
cd ..
```

List installed simulator devices:

```bash
xcrun simctl list devices available
```

Boot a simulator and open the Simulator application:

```bash
xcrun simctl boot "iPhone 17 Pro"
open -a Simulator
```

It is harmless if `simctl boot` reports that the selected simulator is already
booted. Run the game using its simulator name:

```bash
flutter run -d "iPhone 17 Pro"
```

The simulator name depends on the runtimes installed in Xcode. A device ID from
`xcrun simctl list devices available` can be used instead:

```bash
flutter run -d <ios-simulator-id>
```

An iOS Simulator build does not require an Apple Developer signing certificate.
Flutter creates a simulator-specific build automatically; a device `.app` or
`.ipa` cannot be installed in the Simulator.

## Run on a Physical iPhone or iPad

Physical devices require an Apple Developer team and code signing. Connect and
unlock the device, trust the computer, then open the workspace:

```bash
open ios/Runner.xcworkspace
```

In Xcode, select the `Runner` target and configure **Signing & Capabilities**:

1. Select an Apple Developer team.
2. Replace the bundle identifier with an identifier owned by that team.
3. Keep automatic signing enabled unless manual signing is required.

Confirm that Flutter sees the device, then run using its displayed ID:

```bash
flutter devices
flutter run -d <ios-device-id>
```

The device may require Developer Mode under
**Settings > Privacy & Security > Developer Mode**.

## Debug Controls

While `flutter run` is active, common terminal controls are:

- `r`: hot reload
- `R`: hot restart
- `p`: show the performance overlay
- `q`: stop the application

## Release Builds

Run verification before producing release artifacts:

```bash
flutter analyze
flutter test
```

Build Web:

```bash
flutter build web --release
```

Output: `build/web/`

Build an Android App Bundle:

```bash
flutter build appbundle --release --build-name=1.0.0 --build-number=1
```

Output: `build/app/outputs/bundle/release/app-release.aab`

The checked-in Android configuration currently uses debug signing for release
builds. Configure a private upload keystore before uploading to Google Play.

Build an unsigned iOS device application for local build verification:

```bash
flutter build ios --release --no-codesign \
  --build-name=1.0.0 --build-number=1
```

Output: `build/ios/iphoneos/Runner.app`

Build an unsigned Xcode archive:

```bash
flutter build ipa --release --no-codesign \
  --build-name=1.0.0 --build-number=1
```

Output: `build/ios/archive/Runner.xcarchive`

Build a signed IPA after configuring an Apple Developer team, certificate, and
provisioning profile:

```bash
flutter build ipa --release --build-name=1.0.0 --build-number=1
```

Signed IPA output: `build/ios/ipa/`

## Troubleshooting

If Flutter uses Command Line Tools instead of full Xcode:

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

If CocoaPods dependencies are missing or out of sync:

```bash
flutter pub get
cd ios
pod install --repo-update
cd ..
```

If a simulator is installed but Flutter does not list it:

```bash
open -a Simulator
xcrun simctl list devices available
flutter devices --device-timeout 30
```

If generated files or dependencies are stale:

```bash
flutter clean
flutter pub get
cd ios && pod install && cd ..
```

See `docs/` for store, privacy, advertising, signing, and platform release
tasks. Mobile builds currently use Google's test advertising identifiers and
must not be submitted to stores without completing the release checklist.

## Architecture

- `lib/game/model`: normalized level and runtime state.
- `lib/game/engine`: fixed 60 Hz physics and reusable win evaluation.
- `lib/game/levels`: deterministic 15-level catalog.
- `lib/game/rendering`: procedural `CustomPainter` visuals.
- `lib/game/ui`: gameplay HUD and overlays.
- `lib/services`: local progress/settings and conditional ad adapters.
- `lib/screens`: menu, level select, settings, privacy, and credits.

Mobile ads use Google's test IDs. Web receives `NullAdService` through a
conditional import. Replace all IDs and complete consent work before release.
