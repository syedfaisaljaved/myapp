// ads/ad_click_tracker.dart
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/material.dart';
import 'package:rakaat_tracker/db/hiveprovider.dart';

class AdClickTracker {
  // Singleton pattern
  static final AdClickTracker _instance = AdClickTracker._internal();

  factory AdClickTracker({Function? onAdCompleted}) {
    return _instance;
  }

  AdClickTracker._internal();

  static const int _maxClicksPerDay = 12;

  /// Registers a button click and shows ad if threshold reached
  Future<bool> registerClick(BuildContext context) async {
    // Check for day change
    _checkAndResetForNewDay();

    // Get current count and Increment count
    int currentClickCount = HiveProvider.clickCount;
    currentClickCount++;
    HiveProvider.clickCount = currentClickCount;

    debugPrint('Button clicked: $currentClickCount/$_maxClicksPerDay today');

    // Check if we should show ad
    if (currentClickCount >= _maxClicksPerDay) {
      return true;
    }

    return false;
  }

  /// Checks if it's a new day and resets the counter if needed
  void _checkAndResetForNewDay() {
    final now = DateTime.now();
    final lastResetDate =
        DateTime.fromMillisecondsSinceEpoch(HiveProvider.lastResetTime!);

    if (now.difference(lastResetDate) > Duration(days: 1)) {
      // More than 1 day has passed
      HiveProvider.clickCount = 0;
    }
  }
}
