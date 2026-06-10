# Publish Glyph Gravity on iOS

This checklist is for the first ad-free release.

## Release identity

- App name: `Glyph Gravity`
- Bundle ID: `com.beilak.glyphgravity`
- Version: `1.0.0`
- Build number: `1`
- Primary category: Games
- Secondary category: Puzzle
- Price: Free
- Minimum iOS version: 13.0
- Ads: No
- Tracking: No
- Account required: No

The bundle ID cannot be changed after the app is published. Future builds must
increase the build number, even when the marketing version stays the same.

## 1. Join the Apple Developer Program

TestFlight and App Store distribution require paid Apple Developer Program
membership. A free Apple ID can run development builds on registered personal
devices, but it cannot upload builds to App Store Connect.

Enroll at <https://developer.apple.com/programs/enroll/> using the Apple ID that
is configured in Xcode. Choose an Individual account unless publishing through
a registered organization.

After enrollment is active:

1. Open Xcode.
2. Open **Xcode > Settings > Accounts**.
3. Select the Apple ID and download or refresh certificates.
4. Open `ios/Runner.xcworkspace`.
5. Select the Runner target and confirm automatic signing, the paid team, and
   bundle ID `com.beilak.glyphgravity`.

## 2. Publish privacy and support pages

Create a public GitHub repository named `glyph_gravity` under the `beilak`
account, push this project, and enable GitHub Pages:

1. Open the repository's **Settings > Pages**.
2. Select **Deploy from a branch**.
3. Select the `main` branch and `/docs` folder.
4. Wait until GitHub reports a successful deployment.

Verify these URLs in a private browser window:

- <https://beilak.github.io/glyph_gravity/privacy.html>
- <https://beilak.github.io/glyph_gravity/support.html>

Do not submit the app while either URL returns 404.

## 3. Create the App Store Connect record

Open <https://appstoreconnect.apple.com/> and create a new iOS app under
**My Apps**.

Use these values:

- Name: `Glyph Gravity`
- Primary language: English (U.S.)
- Bundle ID: `com.beilak.glyphgravity`
- SKU: `glyph-gravity-ios-1`
- User access: Full Access

Use the store copy from `docs/STORE_LISTING.md`.

## 4. Complete app information

- Subtitle: `Calm ASCII physics puzzles`
- Primary category: Games
- Secondary category: Puzzle
- Privacy policy URL:
  `https://beilak.github.io/glyph_gravity/privacy.html`
- Support URL:
  `https://beilak.github.io/glyph_gravity/support.html`
- Copyright: the current year and publisher name used for the developer account

Complete Apple's age-rating questionnaire truthfully. The current game has no
violence, gambling, chat, user-generated content, unrestricted web access, or
in-app purchases.

## 5. Complete App Privacy

For version 1, select **No, we do not collect data from this app**.

The release binary contains no ads, analytics, tracking, account system,
backend, or cloud sync. Progress and settings remain on the device. Revisit this
answer before adding any SDK or online service in a future version.

## 6. Capture screenshots

Capture real gameplay from both iPhone and iPad because the app supports both
device families. App Store Connect shows the currently required screenshot
sizes for each device class.

Recommended sequence:

1. Main menu
2. Level 1: tap attraction
3. Level 7: obstacle gate
4. Level 11: swipe wind
5. Level 13: polarity targets
6. Level 15: Glyph Garden

Do not use development banners, debug overlays, or simulator chrome in uploaded
screenshots.

## 7. Build and upload

Run final verification:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
```

Create a signed archive after paid membership is active:

```bash
flutter build ipa --release --build-name=1.0.0 --build-number=1
```

The IPA is written under `build/ios/ipa/`. Alternatively, open
`ios/Runner.xcworkspace`, select **Any iOS Device**, choose
**Product > Archive**, then upload from Xcode Organizer.

If build `1` has already been uploaded, increment the build number:

```bash
flutter build ipa --release --build-name=1.0.0 --build-number=2
```

## 8. TestFlight

After App Store Connect finishes processing the build:

1. Open the TestFlight tab.
2. Complete any export-compliance questions.
3. Add the build to an internal testing group.
4. Install it through the TestFlight app on a real iPhone and iPad.
5. Test cold start, pause/resume, offline mode, all orientations, progress
   persistence, reset progress, privacy/support links, and all 15 levels.

Use external testing only after internal testing is stable. External testing
may require Apple beta review.

## 9. Submit for App Review

Attach the processed build to version 1.0, complete all required metadata, and
answer the review questions. In App Review Notes, state:

> Glyph Gravity is an offline physics puzzle game. It requires no account,
> contains no ads or in-app purchases, and stores progress locally. All levels
> are available immediately through normal play.

Choose manual release for the first submission so the approved version is not
published until the store page has been checked one final time.
