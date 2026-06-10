# Glyph Gravity

Calm physics puzzles in a living ASCII universe, built with Flutter for iOS,
Android, and Web. All gameplay visuals are rendered from text and mathematical
shapes with `CustomPainter`; there are no gameplay image or audio assets.

## Run

```bash
flutter pub get
flutter run
```

Choose a target with `-d chrome`, an Android device ID, or an iOS simulator ID.

## Verify

```bash
flutter analyze
flutter test
flutter build web --release
flutter build appbundle --release
flutter build ios --release
```

iOS release builds require macOS, Xcode, signing, and an Apple Developer team.
See `docs/` for store, privacy, advertising, and platform release tasks.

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
