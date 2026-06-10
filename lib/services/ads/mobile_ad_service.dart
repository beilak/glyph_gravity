import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_service_base.dart';

class MobileAdService implements AdService {
  InterstitialAd? _interstitial;
  RewardedAd? _rewarded;

  @override
  bool get isSupported =>
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Future<void> initialize() async {
    if (!isSupported) return;
    // TODO(release): Run Google UMP consent before initializing ads where required.
    await MobileAds.instance.initialize();
  }

  @override
  Future<void> loadInterstitial() async {
    if (!isSupported || _interstitial != null) return;
    await InterstitialAd.load(
      adUnitId: _interstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitial = ad,
        onAdFailedToLoad: (_) => _interstitial = null,
      ),
    );
  }

  @override
  Future<void> showInterstitialIfAvailable() async {
    final ad = _interstitial;
    if (ad == null) {
      await loadInterstitial();
      return;
    }
    final completer = Completer<void>();
    _interstitial = null;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        completer.complete();
        loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        completer.complete();
        loadInterstitial();
      },
    );
    ad.show();
    await completer.future;
  }

  @override
  Future<void> loadRewarded() async {
    if (!isSupported || _rewarded != null) return;
    await RewardedAd.load(
      adUnitId: _rewardedId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) => _rewarded = ad,
        onAdFailedToLoad: (_) => _rewarded = null,
      ),
    );
  }

  @override
  Future<bool> showRewardedForHint() async {
    final ad = _rewarded;
    if (ad == null) {
      await loadRewarded();
      return false;
    }
    final completer = Completer<bool>();
    var earned = false;
    _rewarded = null;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        completer.complete(earned);
        loadRewarded();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        completer.complete(false);
        loadRewarded();
      },
    );
    ad.show(onUserEarnedReward: (ad, reward) => earned = true);
    return completer.future;
  }

  String get _interstitialId => defaultTargetPlatform == TargetPlatform.android
      ? 'ca-app-pub-3940256099942544/1033173712'
      : 'ca-app-pub-3940256099942544/4411468910';

  String get _rewardedId => defaultTargetPlatform == TargetPlatform.android
      ? 'ca-app-pub-3940256099942544/5224354917'
      : 'ca-app-pub-3940256099942544/1712485313';
}
