abstract class AdService {
  Future<void> initialize();
  Future<void> loadInterstitial();
  Future<void> showInterstitialIfAvailable();
  Future<void> loadRewarded();
  Future<bool> showRewardedForHint();
  bool get isSupported;
}
