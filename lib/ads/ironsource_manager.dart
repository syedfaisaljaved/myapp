// ads/ironsource_manager.dart
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:facebook_audience_network/facebook_audience_network.dart';
import 'package:ironsource_mediation/ironsource_mediation.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';

class IronSourceManager with LevelPlayInitListener, ImpressionDataListener {
  // singleton boilerplate
  IronSourceManager._() {
    _initializeAdObjects();
  }
  static final IronSourceManager _instance = IronSourceManager._();
  static IronSourceManager get instance => _instance;

  // Production App Key - replace with your actual production key
  static const String _productionAppKey = '2174313cd'; // Replace with your actual production app key

  // Production ad unit IDs - replace with your actual production IDs
  static const String _productionBannerAdUnitId = 'o46qxdu3fphykapn'; // Replace with your actual banner ID
  static const String _productionInterstitialAdUnitId = 'yqmt5n6lfoc9n3wp'; // Replace with your actual interstitial ID
  static const String _productionRewardedAdUnitId = 'bankt56wlibnooyq'; // Replace with your actual rewarded ID

  // Test App Key and IDs for debug mode - these are the correct IronSource test IDs
  static const String _testAppKey = 'APP_KEY';
  static const String _testBannerAdUnitId = 'BANNER';
  static const String _testInterstitialAdUnitId = 'INTERSTITIAL';
  static const String _testRewardedAdUnitId = 'REWARDED_VIDEO';

  // Get the appropriate IDs based on debug mode
  String get _appKey => !kDebugMode ? _testAppKey : _productionAppKey;
  String get _bannerAdUnitId => !kDebugMode ? _testBannerAdUnitId : _productionBannerAdUnitId;
  String get _interstitialAdUnitId => !kDebugMode ? _testInterstitialAdUnitId : _productionInterstitialAdUnitId;
  String get _rewardedAdUnitId => !kDebugMode ? _testRewardedAdUnitId : _productionRewardedAdUnitId;

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  late LevelPlayInterstitialAd _interstitialAd;
  late LevelPlayRewardedAd _rewardedAd;
  final GlobalKey<LevelPlayBannerAdViewState> _bannerKey =
  GlobalKey<LevelPlayBannerAdViewState>();

  // Context for banner ads
  BuildContext? _context;
  void setContext(BuildContext context) => _context = context;

  // reward callbacks
  Function? _onRewardComplete;
  Function? _onRewardError;
  Function? _onRewardClosed;

  // Add reward tracking state
  bool _rewardEarned = false;
  bool _adCallbackHandled = false;

  void _initializeAdObjects() {
    _interstitialAd = LevelPlayInterstitialAd(adUnitId: _interstitialAdUnitId)
      ..setListener(_createInterstitialListener());
    _rewardedAd = LevelPlayRewardedAd(adUnitId: _rewardedAdUnitId)
      ..setListener(_createRewardedListener());
  }

  LevelPlayInterstitialAdListener _createInterstitialListener() =>
      MyInterstitialAdListener(
        onAdLoadedCallback: (_) => debugPrint('Interstitial loaded'),
        onAdClosedCallback: (_) {
          debugPrint('Interstitial closed');
          _interstitialAd.loadAd();
        },
        onAdLoadFailedCallback: (error) {
          debugPrint('Interstitial load failed: ${error.errorMessage}');
          _interstitialAd.loadAd();
        },
      );

  LevelPlayRewardedAdListener _createRewardedListener() => MyRewardedAdListener(
    onAdRewardedCallback: (adInfo, rewarded) {
      debugPrint('Ad rewarded - user earned reward');
      _rewardEarned = true;
      // Don't call onComplete here, wait for onClosed
    },
    onAdClosedCallback: (_) {
      debugPrint('Ad closed - reward earned: $_rewardEarned');
      if (!_adCallbackHandled) {
        _adCallbackHandled = true;
        if (_rewardEarned) {
          _onRewardComplete?.call();
        } else {
          _onRewardClosed?.call();
        }
        // Reset state for next ad
        _rewardEarned = false;
        _adCallbackHandled = false;
      }
    },
    onAdDisplayFailedCallback: (adInfo, error) {
      if (!_adCallbackHandled) {
        _adCallbackHandled = true;
        _onRewardError?.call(error);
        // Reset state
        _rewardEarned = false;
        _adCallbackHandled = false;
      }
    },
    onAdLoadFailedCallback: (error) {
      debugPrint('Rewarded ad load failed: ${error.errorMessage}');
      _rewardedAd.loadAd();
    },
  );

  /// Call this once—pass your user‑ID for segmentation & reporting.
  Future<bool> init() async {
    if (_isInitialized) return true;

    try {
      // debug & network state
      await _enableDebug();
      await FacebookAudienceNetwork.init();
      await IronSource.shouldTrackNetworkState(true);

      // privacy & segmentation (optional)
      await _setRegulationParams();
      await _setSegment();
      if (Platform.isIOS) await _checkATT();

      final id = await IronSource.getAdvertiserId();

      // build and fire the LevelPlay init request
      final initRequest = LevelPlayInitRequest.builder(_appKey)
          .withLegacyAdFormats(
          [AdFormat.BANNER, AdFormat.INTERSTITIAL, AdFormat.REWARDED])
          .withUserId(id)
          .build();

      await LevelPlay.init(
        initRequest: initRequest,
        initListener: this, // implements LevelPlayInitListener
      );

      return true;
    } catch (e) {
      debugPrint('Error initializing IronSource: $e');
      return false;
    }
  }

  //–– LevelPlayInitListener ↓–––––––––––––––––––––––––––––––––––––––––––––//
  @override
  void onInitSuccess(LevelPlayConfiguration configuration) {
    debugPrint(
      'Init success – adQualityEnabled=${configuration.isAdQualityEnabled}',
    );
    _interstitialAd.loadAd();
    _rewardedAd.loadAd();
    _isInitialized = true;
  }

  @override
  void onInitFailed(LevelPlayInitError error) {
    debugPrint('Init failed: ${error.errorMessage}');
  }

  //–– ImpressionDataListener ↓–––––––––––––––––––––––––––––––––––––––––––––//
  @override
  void onImpressionSuccess(ImpressionData? impressionData) {
    debugPrint('Impression data: $impressionData');
  }

  //–– Ad‑show methods with placement names ↓–––––––––––––––––––––––––––––––//
  Future<bool> showInterstitialAd() async {
    if (!_isInitialized) return false;

    try {
      if (await _interstitialAd.isAdReady()) {
        await _interstitialAd.showAd(placementName: "Main_Interstitial");
        return true;
      }
      _interstitialAd.loadAd();
      return false;
    } catch (e) {
      debugPrint('Error showing interstitial: $e');
      return false;
    }
  }

  Future<bool> showRewardedVideoAd({
    required VoidCallback onComplete,
    required Function(String) onError,
    required VoidCallback onClosed,
  }) async {
    if (!_isInitialized) {
      onError("IronSource not initialized");
      return false;
    }

    // Reset state before showing new ad
    _rewardEarned = false;
    _adCallbackHandled = false;

    _onRewardComplete = onComplete;
    _onRewardError = onError;
    _onRewardClosed = onClosed;

    try {
      if (await _rewardedAd.isAdReady()) {
        await _rewardedAd.showAd(placementName: "Main_Reward");
        return true;
      }
      _rewardedAd.loadAd();
      onError("Rewarded video not available");
      return false;
    } catch (e) {
      debugPrint('Error showing rewarded video: $e');
      onError(e.toString());
      return false;
    }
  }

  /// Returns a widget you can drop into your UI.
  Widget createBanner(BuildContext context) {
    _context = context;

    return LevelPlayBannerAdView(
      key: _bannerKey,
      adUnitId: _bannerAdUnitId,
      adSize: LevelPlayAdSize.BANNER,
      listener: MyBannerAdViewListener(
        onAdLoadedCallback: (info) => debugPrint('Banner loaded: $info'),
        onAdLoadFailedCallback: (err) {
          debugPrint('Banner failed: ${err.errorMessage}');
          _bannerKey.currentState?.loadAd();
        },
        onAdDisplayFailedCallback: (info, error) {
          debugPrint('Banner display failed: ${error.errorMessage}');
          _bannerKey.currentState?.loadAd();
        },
      ),
      placementName: "Main_Banner",
      onPlatformViewCreated: () {
        _bannerKey.currentState?.loadAd();
      },
    );
  }

  //–– Helpers from the example ↓–––––––––––––––––––––––––––––––––––––––––––––//
  Future<void> _enableDebug() async {
    if (kDebugMode) {
      await IronSource.setAdaptersDebug(true);
      IronSource.validateIntegration();
    }
  }

  Future<void> _setRegulationParams() async {
    await IronSource.setConsent(true);
    await IronSource.setMetaData({
      'do_not_sell': ['false'],
      'is_child_directed': ['false'],
      'is_test_suite': ['enable'],
    });
  }

  Future<void> _setSegment() async {
    final seg = IronSourceSegment()
      ..age = 25
      ..gender = IronSourceUserGender.Male
      ..level = 1
      ..isPaying = false
      ..userCreationDateInMillis = DateTime.now().millisecondsSinceEpoch
      ..iapTotal = 0
      ..setCustom(key: 'exampleKey', value: 'exampleVal');
    await IronSource.setSegment(seg);
  }

  Future<void> _checkATT() async {
    final status = await AppTrackingTransparency.trackingAuthorizationStatus;
    if (status == TrackingStatus.notDetermined) {
      await AppTrackingTransparency.requestTrackingAuthorization();
    }
  }

  void dispose() {
    _bannerKey.currentState?.destroy();
    _interstitialAd.dispose();
    _rewardedAd.dispose();
  }
}

class MyBannerAdViewListener with LevelPlayBannerAdViewListener {
  final void Function(LevelPlayAdInfo)? onAdLoadedCallback;
  final void Function(LevelPlayAdError)? onAdLoadFailedCallback;
  final void Function(LevelPlayAdInfo)? onAdClickedCallback;
  final void Function(LevelPlayAdInfo, LevelPlayAdError)?
  onAdDisplayFailedCallback;
  final void Function(LevelPlayAdInfo)? onAdExpandedCallback;
  final void Function(LevelPlayAdInfo)? onAdCollapsedCallback;
  final void Function(LevelPlayAdInfo)? onAdLeftApplicationCallback;
  final void Function(LevelPlayAdInfo)? onAdDisplayedCallback;

  MyBannerAdViewListener(
      {this.onAdLoadedCallback,
        this.onAdLoadFailedCallback,
        this.onAdClickedCallback,
        this.onAdDisplayFailedCallback,
        this.onAdExpandedCallback,
        this.onAdCollapsedCallback,
        this.onAdLeftApplicationCallback,
        this.onAdDisplayedCallback});

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) => onAdLoadedCallback?.call(adInfo);

  @override
  void onAdLoadFailed(LevelPlayAdError error) =>
      onAdLoadFailedCallback?.call(error);

  @override
  void onAdClicked(LevelPlayAdInfo adInfo) => onAdClickedCallback?.call(adInfo);

  @override
  void onAdDisplayFailed(LevelPlayAdInfo adInfo, LevelPlayAdError error) =>
      onAdDisplayFailedCallback?.call(adInfo, error);

  @override
  void onAdExpanded(LevelPlayAdInfo adInfo) =>
      onAdExpandedCallback?.call(adInfo);

  @override
  void onAdCollapsed(LevelPlayAdInfo adInfo) =>
      onAdCollapsedCallback?.call(adInfo);

  @override
  void onAdLeftApplication(LevelPlayAdInfo adInfo) =>
      onAdLeftApplicationCallback?.call(adInfo);

  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) =>
      onAdDisplayedCallback?.call(adInfo);
}

class MyInterstitialAdListener with LevelPlayInterstitialAdListener {
  final void Function(LevelPlayAdInfo)? onAdLoadedCallback;
  final void Function(LevelPlayAdError)? onAdLoadFailedCallback;
  final void Function(LevelPlayAdInfo)? onAdClickedCallback;
  final void Function(LevelPlayAdInfo, LevelPlayAdError)?
  onAdDisplayFailedCallback;
  final void Function(LevelPlayAdInfo)? onAdClosedCallback;
  final void Function(LevelPlayAdInfo)? onAdInfoChangedCallback;
  final void Function(LevelPlayAdInfo)? onAdDisplayedCallback;

  MyInterstitialAdListener(
      {this.onAdLoadedCallback,
        this.onAdLoadFailedCallback,
        this.onAdClickedCallback,
        this.onAdDisplayFailedCallback,
        this.onAdClosedCallback,
        this.onAdInfoChangedCallback,
        this.onAdDisplayedCallback});

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) => onAdLoadedCallback?.call(adInfo);

  @override
  void onAdLoadFailed(LevelPlayAdError error) =>
      onAdLoadFailedCallback?.call(error);

  @override
  void onAdClicked(LevelPlayAdInfo adInfo) => onAdClickedCallback?.call(adInfo);

  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) =>
      onAdDisplayedCallback?.call(adInfo);

  @override
  void onAdClosed(LevelPlayAdInfo adInfo) => onAdClosedCallback?.call(adInfo);

  @override
  void onAdInfoChanged(LevelPlayAdInfo adInfo) =>
      onAdInfoChangedCallback?.call(adInfo);

  @override
  void onAdDisplayFailed(LevelPlayAdError error, LevelPlayAdInfo adInfo) =>
      onAdDisplayFailedCallback?.call(adInfo, error);
}

class MyRewardedAdListener with LevelPlayRewardedAdListener {
  final void Function(LevelPlayAdInfo)? onAdLoadedCallback;
  final void Function(LevelPlayAdError)? onAdLoadFailedCallback;
  final void Function(LevelPlayAdInfo)? onAdClickedCallback;
  final void Function(LevelPlayAdInfo, LevelPlayAdError)?
  onAdDisplayFailedCallback;
  final void Function(LevelPlayAdInfo)? onAdClosedCallback;
  final void Function(LevelPlayAdInfo)? onAdInfoChangedCallback;
  final void Function(LevelPlayAdInfo)? onAdDisplayedCallback;
  final void Function(LevelPlayAdInfo, LevelPlayReward)? onAdRewardedCallback;

  MyRewardedAdListener(
      {this.onAdLoadedCallback,
        this.onAdLoadFailedCallback,
        this.onAdClickedCallback,
        this.onAdDisplayFailedCallback,
        this.onAdClosedCallback,
        this.onAdInfoChangedCallback,
        this.onAdDisplayedCallback,
        this.onAdRewardedCallback});

  @override
  void onAdLoaded(LevelPlayAdInfo adInfo) => onAdLoadedCallback?.call(adInfo);

  @override
  void onAdLoadFailed(LevelPlayAdError error) =>
      onAdLoadFailedCallback?.call(error);

  @override
  void onAdClicked(LevelPlayAdInfo adInfo) => onAdClickedCallback?.call(adInfo);

  @override
  void onAdDisplayed(LevelPlayAdInfo adInfo) =>
      onAdDisplayedCallback?.call(adInfo);

  @override
  void onAdClosed(LevelPlayAdInfo adInfo) => onAdClosedCallback?.call(adInfo);

  @override
  void onAdInfoChanged(LevelPlayAdInfo adInfo) =>
      onAdInfoChangedCallback?.call(adInfo);

  @override
  void onAdDisplayFailed(LevelPlayAdError error, LevelPlayAdInfo adInfo) =>
      onAdDisplayFailedCallback?.call(adInfo, error);

  @override
  void onAdRewarded(LevelPlayReward reward, LevelPlayAdInfo adInfo) =>
      onAdRewardedCallback?.call(adInfo, reward);
}
