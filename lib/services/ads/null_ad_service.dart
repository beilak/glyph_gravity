import 'ad_service_base.dart';

class NullAdService implements AdService {
  @override
  bool get isSupported => false;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> loadInterstitial() async {}

  @override
  Future<void> showInterstitialIfAvailable() async {}

  @override
  Future<void> loadRewarded() async {}

  @override
  Future<bool> showRewardedForHint() async => false;
}
