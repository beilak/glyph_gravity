# Privacy and Data Notes

Glyph Gravity has no account, backend, cloud sync, first-party analytics, or user-generated content. `shared_preferences` stores completed levels, best time/taps, and settings locally.

Version 1 contains no advertising SDK and does not request tracking permission.
It does not sell or share personal information. The privacy declaration for the
initial release should match the shipped binary:

1. Publish `docs/privacy.html` and `docs/support.html` with GitHub Pages.
2. Verify the URLs in `lib/services/privacy/privacy_config.dart` after the Pages
   site is live.
3. In App Store Connect, select that the app does not collect data.
4. Review Apple's required-reason API/privacy manifest output for all final dependencies.
5. Revisit every declaration before adding analytics, crash reporting, cloud
   saves, accounts, or advertising in a future update.

Uninstalling the app removes its local progress and settings, subject to normal
platform backup and restore behavior.
