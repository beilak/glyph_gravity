enum ConsentStatus { unknown, notRequired, obtained, denied }

abstract class ConsentService {
  Future<ConsentStatus> requestConsentIfRequired();
  Future<void> showPrivacyOptions();
  bool get privacyOptionsRequired;
}

/// Release integration point for Google UMP or another approved consent flow.
///
/// The MVP keeps test ads non-personalized by policy and exposes privacy copy in
/// Settings. Replace this implementation before enabling production ad units.
class DeferredConsentService implements ConsentService {
  @override
  bool get privacyOptionsRequired => false;

  @override
  Future<ConsentStatus> requestConsentIfRequired() async {
    return ConsentStatus.unknown;
  }

  @override
  Future<void> showPrivacyOptions() async {}
}
