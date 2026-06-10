# Privacy and Data Notes

Glyph Gravity has no account, backend, cloud sync, first-party analytics, or user-generated content. `shared_preferences` stores completed levels, best time/taps, and settings locally.

Mobile builds include Google Mobile Ads. The SDK's final data collection depends on ad settings, consent, region, and whether personalized ads are enabled. Before release:

1. Publish a real privacy policy and update `lib/services/privacy/privacy_config.dart`.
2. Implement `ConsentService` with Google UMP and invoke it before ad initialization. The integration point is also marked in `MobileAdService.initialize`.
3. Offer a privacy-options entry when UMP requires it.
4. Decide whether tracking is used. Add iOS `NSUserTrackingUsageDescription` only if ATT permission is genuinely requested.
5. Review the SDK's current Android Data safety and App Store privacy guidance.
6. Review Apple's required-reason API/privacy manifest output for all final dependencies.

The Web build uses `NullAdService`; it does not initialize the mobile ads SDK.
