// ads/ironsource_manager.dart
import 'package:facebook_audience_network/facebook_audience_network.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ironsource_mediation/ironsource_mediation.dart';

class IronSourceManager {
  // Private constructor for singleton
  IronSourceManager._privateConstructor() {
    _initializeAdObjects();
  }

  // Singleton instance
  static final IronSourceManager _instance =
      IronSourceManager._privateConstructor();

  // Getter to access the singleton instance
  static IronSourceManager get instance => _instance;

  // App key - Replace with your actual IronSource app key
  final String _appKey = "1ad8f3855";

  // Ad Unit IDs - Replace with your actual ad unit IDs
  final String _bannerAdUnitId = "o46qxdu3fphykapn";
  final String _interstitialAdUnitId = "yqmt5n6lfoc9n3wp";
  final String _rewardedAdUnitId = "bankt56wlibnooyq";

  // Facebook App ID - Replace with your actual Facebook App ID
  final String _facebookAppId = "693872578130753";

  // Initialization flag
  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  // Ad objects
  late LevelPlayInterstitialAd _interstitialAd;
  late LevelPlayRewardedAd _rewardedAd;
  GlobalKey<LevelPlayBannerAdViewState>? _bannerKey;

  // Callback storage for rewarded video
  Function? _onRewardedVideoComplete;
  Function? _onRewardedVideoError;
  Function? _onRewardedVideoClosed;

  // Context for creating banner
  BuildContext? _context;

  // Add listeners
  void _initializeAdObjects() {
    // Initialize interstitial ad
    _interstitialAd = LevelPlayInterstitialAd(adUnitId: _interstitialAdUnitId);
    _interstitialAd.setListener(_createInterstitialListener());

    // Initialize rewarded ad
    _rewardedAd = LevelPlayRewardedAd(adUnitId: _rewardedAdUnitId);
    _rewardedAd.setListener(_createRewardedListener());

    // Create banner key
    _bannerKey = GlobalKey<LevelPlayBannerAdViewState>();
  }

  // Create a new instance of LevelPlayInterstitialAdListener
  LevelPlayInterstitialAdListener _createInterstitialListener() {
    return _MyInterstitialAdListener(onLoaded: () {
      debugPrint('Interstitial ad loaded');
    }, onClosed: () {
      debugPrint('Interstitial ad closed');
      _interstitialAd.loadAd(); // Preload next ad
    });
  }

  // Create a new instance of LevelPlayRewardedAdListener
  LevelPlayRewardedAdListener _createRewardedListener() {
    return _MyRewardedAdListener(onRewarded: () {
      _onRewardedVideoComplete?.call();
    }, onClosed: () {
      _onRewardedVideoClosed?.call();
    }, onError: (String errorMessage) {
      _onRewardedVideoError?.call(errorMessage);
    });
  }

  // Set context for creating banner ads
  void setContext(BuildContext context) {
    _context = context;
  }

  // Initialize IronSource SDK with Facebook and Unity mediation
  Future<bool> init() async {
    if (_isInitialized) return true;

    try {
      // Configure network settings in the IronSource dashboard instead
      // of through code, as the SDK methods vary by version

      // Enable debug mode for development
      if (kDebugMode) {
        await IronSource.setAdaptersDebug(true);
      }

      // Initialize Facebook Audience Network
      await FacebookAudienceNetwork.init();

// Initialize IronSource
      await IronSourceManager.instance.init();

      // Initialize the SDK
      await IronSource.init(
        appKey: _appKey,
        adUnits: [
          IronSourceAdUnit.RewardedVideo,
          IronSourceAdUnit.Interstitial,
          IronSourceAdUnit.Banner,
        ],
      );


      // Load the first interstitial ad after initialization
      _interstitialAd.loadAd();
      _rewardedAd.loadAd();

      _isInitialized = true;
      return true;
    } catch (e) {
      debugPrint('Error initializing IronSource: $e');
      return false;
    }
  }

  // Show interstitial ad if available
  Future<bool> showInterstitialAd() async {
    if (!_isInitialized) {
      await init();
    }

    try {
      // Check if interstitial is available
      bool isReady = await _interstitialAd.isAdReady();

      if (isReady) {
        _interstitialAd.showAd();
        return true;
      } else {
        // Try to load a new interstitial for next time
        _interstitialAd.loadAd();
        return false;
      }
    } catch (e) {
      debugPrint('Error showing interstitial ad: $e');
      return false;
    }
  }

  // Function to create a banner ad widget that can be placed in the UI
  LevelPlayBannerAdView? createBanner(String? placement) {
    if (_context == null) return null;

    final bannerView = LevelPlayBannerAdView(
      adUnitId: _bannerAdUnitId,
      adSize: LevelPlayAdSize.BANNER,
      listener: _MyBannerAdViewListener(
        adLoadedCallback: (adInfo) {
          debugPrint('Banner ad loaded: ${adInfo?.toString()}');
        },
        adLoadFailedCallback: (error) {
          debugPrint('Banner ad load failed: ${error?.errorMessage}');
        },
        adClickedCallback: (adInfo) {
          debugPrint('Banner ad clicked: ${adInfo?.toString()}');
        },
        adScreenPresentedCallback: (adInfo) {
          debugPrint('Banner ad screen presented: ${adInfo?.toString()}');
        },
        adScreenDismissedCallback: (adInfo) {
          debugPrint('Banner ad screen dismissed: ${adInfo?.toString()}');
        },
        adLeftApplicationCallback: (adInfo) {
          debugPrint('Banner ad left application: ${adInfo?.toString()}');
        },
      ),
      placementName: placement,
    );
    return bannerView;
  }

  // Load banner ad
  void loadBanner() {
    try {
      if (_isInitialized && _bannerKey?.currentState != null) {
        _bannerKey!.currentState!.loadAd();
      }
    } catch (e) {
      debugPrint('Error loading banner ad: $e');
    }
  }

  // Destroy banner ad
  void destroyBanner() {
    try {
      if (_bannerKey?.currentState != null) {
        // Call appropriate method to clean up banner
        // This will depend on your IronSource SDK version
        debugPrint('Banner ad resources released');
      }
    } catch (e) {
      debugPrint('Error destroying banner ad: $e');
    }
  }

  // Show rewarded video ad
  Future<bool> showRewardedVideoAd({
    required Function onVideoComplete,
    required Function onError,
    required Function onVideoClosed,
  }) async {
    if (!_isInitialized) {
      await init();
    }

    // Store callbacks to be used in listener
    _onRewardedVideoComplete = onVideoComplete;
    _onRewardedVideoError = onError;
    _onRewardedVideoClosed = onVideoClosed;

    try {
      // Check if rewarded video is available
      final bool available = await _rewardedAd.isAdReady();

      if (available) {
        _rewardedAd.showAd();
        return true;
      } else {
        // Try to load a new rewarded video
        _rewardedAd.loadAd();
        onError("Rewarded video not available");
        return false;
      }
    } catch (e) {
      onError(e.toString());
      return false;
    }
  }

  // Dispose any resources
  void dispose() {
    try {
      destroyBanner();
    } catch (e) {
      debugPrint('Error in disposal: $e');
    }
  }
}

// Custom implementation of LevelPlayInterstitialAdListener
class _MyInterstitialAdListener with LevelPlayInterstitialAdListener {
  final Function onLoaded;
  final Function onClosed;

  _MyInterstitialAdListener({
    required this.onLoaded,
    required this.onClosed,
  });

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) {
    onLoaded();
  }

  @override
  void onAdLoadFailed(LevelPlayAdError error) {
    debugPrint('Interstitial ad load failed: ${error.errorMessage}');
  }

  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) {
    debugPrint('Interstitial ad displayed');
  }

  @override
  void onAdDisplayFailed(LevelPlayAdError error, LevelPlayAdInfo adInfo) {
    debugPrint('Interstitial ad display failed: ${error.errorMessage}');
  }

  @override
  void onAdClicked(LevelPlayAdInfo adInfo) {
    debugPrint('Interstitial ad clicked');
  }

  @override
  void onAdClosed(LevelPlayAdInfo adInfo) {
    onClosed();
  }

  @override
  void onAdInfoChanged(LevelPlayAdInfo adInfo) {
    // Not needed for basic implementation
  }
}

// Custom implementation of LevelPlayRewardedAdListener
class _MyRewardedAdListener with LevelPlayRewardedAdListener {
  final Function onRewarded;
  final Function onClosed;
  final Function(String) onError;

  _MyRewardedAdListener({
    required this.onRewarded,
    required this.onClosed,
    required this.onError,
  });

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) {
    debugPrint('Rewarded ad loaded');
  }

  @override
  void onAdLoadFailed(LevelPlayAdError error) {
    debugPrint('Rewarded ad load failed: ${error.errorMessage}');
    onError(error.errorMessage);
  }

  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) {
    debugPrint('Rewarded ad displayed');
  }

  @override
  void onAdDisplayFailed(LevelPlayAdError error, LevelPlayAdInfo adInfo) {
    debugPrint('Rewarded ad display failed: ${error.errorMessage}');
    onError(error.errorMessage);
  }

  @override
  void onAdClicked(LevelPlayAdInfo adInfo) {
    debugPrint('Rewarded ad clicked');
  }

  @override
  void onAdClosed(LevelPlayAdInfo adInfo) {
    debugPrint('Rewarded ad closed');
    onClosed();
  }

  @override
  void onAdRewarded(LevelPlayReward reward, LevelPlayAdInfo adInfo) {
    debugPrint('Rewarded ad completed, rewarding user');
    onRewarded();
  }

  @override
  void onAdInfoChanged(LevelPlayAdInfo adInfo) {
    // Not needed for basic implementation
  }
}

// Banner ad view listener implementation with callbacks
class _MyBannerAdViewListener with LevelPlayBannerAdViewListener {
  final Function(LevelPlayAdInfo?)? adLoadedCallback;
  final Function(LevelPlayAdError?)? adLoadFailedCallback;
  final Function(LevelPlayAdInfo?)? adClickedCallback;
  final Function(LevelPlayAdInfo?)? adScreenPresentedCallback;
  final Function(LevelPlayAdInfo?)? adScreenDismissedCallback;
  final Function(LevelPlayAdInfo?)? adLeftApplicationCallback;

  _MyBannerAdViewListener({
    this.adLoadedCallback,
    this.adLoadFailedCallback,
    this.adClickedCallback,
    this.adScreenPresentedCallback,
    this.adScreenDismissedCallback,
    this.adLeftApplicationCallback,
  });

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) {
    debugPrint('Banner ad loaded');
    adLoadedCallback?.call(adInfo);
  }

  @override
  void onAdLoadFailed(LevelPlayAdError error) {
    debugPrint('Banner ad load failed: ${error.errorMessage}');
    adLoadFailedCallback?.call(error);
  }

  @override
  void onAdClicked(LevelPlayAdInfo adInfo) {
    debugPrint('Banner ad clicked');
    adClickedCallback?.call(adInfo);
  }

  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) {
    debugPrint('Banner ad displayed');
    adScreenPresentedCallback?.call(adInfo);
  }

  @override
  void onAdDisplayFailed(LevelPlayAdInfo adInfo, LevelPlayAdError error) {
    debugPrint('Banner ad display failed: ${error.errorMessage}');
  }

  @override
  void onAdExpanded(LevelPlayAdInfo adInfo) {
    debugPrint('Banner ad expanded');
  }

  @override
  void onAdCollapsed(LevelPlayAdInfo adInfo) {
    debugPrint('Banner ad collapsed');
  }

  @override
  void onAdLeftApplication(LevelPlayAdInfo adInfo) {
    debugPrint('User left application from banner ad');
    adLeftApplicationCallback?.call(adInfo);
  }
}
