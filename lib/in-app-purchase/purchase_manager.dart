import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/models/customer_info_wrapper.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseManager {
  static Future<CustomerInfo> getCustomerInfo() async {
    try {
      return await Purchases.getCustomerInfo();
    } catch (e) {
      debugPrint('Error fetching customer info: $e');
      rethrow;
    }
  }

  static Future<bool> isUserAdFree() async {
    try {
      final customerInfo = await getCustomerInfo();
      return customerInfo.entitlements.active.containsKey('no_ads');
    } catch (e) {
      debugPrint('Error checking ad-free status: $e');
      return false;
    }
  }

  static Future<List<Package>> getOfferings() async {
    try {
      final offerings = await Purchases.getOfferings();
      if (offerings.current != null) {
        return offerings.current!.availablePackages;
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching offerings: $e');
      return [];
    }
  }

  // This is the corrected method for version 8.6.0
  static Future<CustomerInfo> purchasePackage(Package package) async {
    try {
      // In v8.6.0, purchasePackage directly returns CustomerInfo
      final purchaseResult = await Purchases.purchasePackage(package);
      return purchaseResult;  // No .customerInfo property needed
    } catch (e) {
      debugPrint('Purchase error: $e');
      rethrow;
    }
  }

  static Future<CustomerInfo> restorePurchases() async {
    try {
      // In v8.6.0, restorePurchases directly returns CustomerInfo
      return await Purchases.restorePurchases();
    } catch (e) {
      debugPrint('Restore purchases error: $e');
      rethrow;
    }
  }
}