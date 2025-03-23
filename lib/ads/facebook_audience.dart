// ads/facebook_audience.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:facebook_audience_network/facebook_audience_network.dart';


class AudienceNetworkManager {
  // Private constructor for singleton
  AudienceNetworkManager._privateConstructor();

  // Singleton instance
  static final AudienceNetworkManager _instance =
      AudienceNetworkManager._privateConstructor();

  // Getter to access the singleton instance
  static AudienceNetworkManager get instance => _instance;

  // Variable to track initialization
  bool _isInterstitialAdLoaded = false;

  final _interstitialPlacementId = kReleaseMode
      ? "693872578130753_693894104795267"
      : "IMG_16_9_APP_INSTALL#${'693872578130753_693894104795267'}";
  final _bannerPlacementId = kReleaseMode
      ? "693872578130753_693875048130506"
      : "IMG_16_9_APP_INSTALL#${'693872578130753_693875048130506'}";
  final _rewardPlacementId = kReleaseMode
      ? "693872578130753_1783195672531766"
      : "VID_HD_16_9_15S_APP_INSTALL#${'693872578130753_1783195672531766'}";

  void showInterstitialAdLoaded() {
    if (_isInterstitialAdLoaded) {
      FacebookInterstitialAd.showInterstitialAd();
    } else if (kDebugMode) {
      print("Interstial Ad not yet loaded!");
    }
  }

  Future<bool> init() async {
    // Initialize the Facebook Audience Network
    final result = await FacebookAudienceNetwork.init(
    );
    return result ?? false;
  }

  Future<void> loadInterstitialAd() async {
    _isInterstitialAdLoaded = false;

    FacebookInterstitialAd.loadInterstitialAd(
      placementId: _interstitialPlacementId,
      listener: (result, value) {
        if (result == InterstitialAdResult.LOADED) {
          _isInterstitialAdLoaded = true;
          debugPrint('interstitial ad loaded');
        } else if (result == InterstitialAdResult.ERROR) {
          debugPrint('interstitial ad error: $value');
        } else if (result == InterstitialAdResult.DISMISSED &&
            value["invalidated"] == true) {
          _isInterstitialAdLoaded = false;
          loadInterstitialAd(); // load next ad
        }
      },
    );
  }

  Widget bannerAd() {
    return FacebookBannerAd(
      placementId: _bannerPlacementId,
      bannerSize: BannerSize.STANDARD,
      listener: (result, value) {
        switch (result) {
          case BannerAdResult.ERROR:
            debugPrint('banner ad error: $value');
            break;
          case BannerAdResult.LOADED:
            debugPrint('banner ad loaded');
            break;
          default:
            break;
        }
      },
    );
  }

  void showRewardedVideoAd(
      {required Function onVideoComplete,
      required Function onError,
      required Function onVideoClosed}) async {
    FacebookRewardedVideoAd.loadRewardedVideoAd(
      placementId: _rewardPlacementId,
      listener: (result, value) {
        if (result == RewardedVideoAdResult.LOADED) {
          FacebookRewardedVideoAd.showRewardedVideoAd();
        } else if (result == RewardedVideoAdResult.VIDEO_COMPLETE) {
          onVideoComplete();
        } else if (result == RewardedVideoAdResult.ERROR) {
          onError(value);
        } else if (result == RewardedVideoAdResult.VIDEO_CLOSED &&
            value["invalidated"] == true) {
          onVideoClosed();
        }
      },
    );
  }
}
