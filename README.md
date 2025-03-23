# Rakaat Tracker

A prayer tracking application built with Flutter.

## Ad Network Configuration

This application uses IronSource Mediation with the following configuration:

### Main Ad Networks
- Facebook Audience Network as the primary ad provider in waterfall 
- Unity LevelPlay as a bidding network

### Setup Requirements

#### IronSource Dashboard Configuration
1. Create an account at [IronSource](https://www.is.com/)
2. Add your app and configure your ad units
3. Add both Facebook Audience Network and Unity as mediation networks
4. Set up Facebook as higher priority in the waterfall
5. Configure Unity to participate in bidding

#### Facebook Audience Network Setup
1. In the [Facebook Developers portal](https://developers.facebook.com/), create an app and set up Audience Network
2. Generate placement IDs for banner, interstitial, and rewarded ads
3. Use these placement IDs in the IronSource dashboard
4. Replace `YOUR_FACEBOOK_APP_ID` in the code with your actual Facebook App ID

#### Unity LevelPlay Setup  
1. Create a Unity developer account and set up Unity Ads
2. Generate game and placement IDs
3. Configure Unity as a bidder in IronSource dashboard

#### Ad Unit IDs
Replace the placeholder ad unit IDs in `ironsource_manager.dart` with your actual IDs:
```dart
final String _bannerAdUnitId = "YOUR_BANNER_AD_UNIT_ID";
final String _interstitialAdUnitId = "YOUR_INTERSTITIAL_AD_UNIT_ID";
final String _rewardedAdUnitId = "YOUR_REWARDED_AD_UNIT_ID";
```

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
