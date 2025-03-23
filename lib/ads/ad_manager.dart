import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:rakaat_tracker/in-app-purchase/revenuecat_service.dart';
import 'dart:async';

import 'package:rakaat_tracker/screens/ad_removal_screen.dart';

class AdManager {
  static final AdManager _instance = AdManager._internal();
  factory AdManager() => _instance;

  AdManager._internal();

  // Stream for ad status changes
  final _adStatusController = StreamController<bool>.broadcast();
  Stream<bool> get adStatusStream => _adStatusController.stream;

  bool _showingAds = true;
  bool get showingAds => _showingAds;

  late StreamSubscription<CustomerInfo> _subscription;

  Future<void> initialize() async {
    await refreshAdStatus();

    // Subscribe to RevenueCatService's stream instead of directly to RevenueCat
    _subscription = revenueCatService.customerInfoStream.listen((_) {
      refreshAdStatus();
    });
  }

  Future<bool> shouldShowAds() async {
    final isAdFree = await revenueCatService.isUserAdFree();
    return !isAdFree;
  }

  Future<void> refreshAdStatus() async {
    final shouldShow = await shouldShowAds();
    if (_showingAds != shouldShow) {
      _showingAds = shouldShow;
      _adStatusController.add(_showingAds);
    }
  }

  // Updated to use navigation instead of dialog
  Future<void> navigateToAdRemovalScreen(BuildContext context) async {
    final result = await Navigator.push(context,
      MaterialPageRoute(
        builder: (context) => const AdRemovalScreen(),
        fullscreenDialog: true, // This gives a modal-like appearance
      ),
    );

    if (result == true) {
      // User successfully purchased or restored
      await refreshAdStatus();
    }
  }

  void dispose() {
    _subscription.cancel(); // Unsubscribe from RevenueCatService
    _adStatusController.close();
  }
}

final adManager = AdManager();