# Store Checklist

## Identity and assets

- Replace `com.glyphgravity.glyph_gravity` with the final owned Android package and iOS bundle ID.
- Replace the generated Flutter launcher icons with an original `@` and orbit-ring icon exported from the app's procedural design. Launcher PNGs are packaging assets, not gameplay dependencies.
- Capture phone/tablet screenshots from actual levels 1, 7, 11, 13, and 15.
- Verify app name, subtitle, descriptions, keywords, category, support URL, and privacy URL.

## Store declarations

- Declare that the app contains ads.
- Complete Google Play Data safety from the final Google Mobile Ads and consent configuration.
- Complete App Store privacy labels from the same final configuration.
- Complete age/content ratings; the game has no combat, chat, accounts, or user-generated content.
- Confirm target audience and whether ads shown are appropriate for that audience.

## Release quality

- Replace every test ad/app ID and test only with test devices before submission.
- Publish the privacy policy and replace `PrivacyConfig.policyUrl`.
- Implement and test Google UMP consent for EEA/UK and other required regions.
- Test cold start, background/resume, orientation, offline mode, ad failure, and progress migration.
- Run `flutter analyze`, `flutter test`, Web release build, Android App Bundle build, and signed iOS archive.
- Test on at least one low/mid Android device, current iPhone, iPad, and desktop/mobile Web browser.
