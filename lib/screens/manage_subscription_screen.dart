// screens/manage_subscription_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:rakaat_tracker/db/hiveprovider.dart';
import 'package:rakaat_tracker/in-app-purchase/revenuecat_service.dart';
import 'package:rakaat_tracker/screens/ad_removal_screen.dart';
import 'package:rakaat_tracker/util/color_const.dart';
import 'package:rakaat_tracker/util/common_utils.dart';
import 'package:rakaat_tracker/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ManageSubscriptionScreen extends StatefulWidget {
  const ManageSubscriptionScreen({Key? key}) : super(key: key);

  @override
  _ManageSubscriptionScreenState createState() =>
      _ManageSubscriptionScreenState();
}

class _ManageSubscriptionScreenState extends State<ManageSubscriptionScreen>
    with WidgetsBindingObserver {
  bool _isLoading = true;
  CustomerInfo? _customerInfo;
  String? _errorMessage;
  bool _processingCancellation = false;
  List<Package> _packages = [];

  @override
  void initState() {
    super.initState();
    // Register this class as an observer
    WidgetsBinding.instance.addObserver(this);
    _loadSubscriptionInfo();
  }

  @override
  void dispose() {
    // Unregister the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // App has come back to the foreground, refresh subscription data
      _loadSubscriptionInfo();
    }
  }

  Future<void> _loadSubscriptionInfo() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final customerInfo = await revenueCatService.getCustomerInfo();
      final packages = await revenueCatService.getOfferings();

      setState(() {
        _customerInfo = customerInfo;
        _packages = packages;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load subscription information: $e';
        _isLoading = false;
      });
      debugPrint('Error loading subscription info: $e');
    }
  }

  Future<void> _cancelSubscription() async {
    setState(() {
      _processingCancellation = true;
    });

    try {
      // We need to open a URL to the store to cancel subscription
      // RevenueCat doesn't have a direct API for cancellation

      final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

      // Show confirmation bottom sheet using common utils instead of dialog
      final result = await getBottomSheet(
        context,
        disableListGlow(
          child: bottomSheetSliderIcon(
            context: context,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Bottom sheet slide indicator
                  Column(
                    children: [
                      NeumorphicIcon(
                        Icons.warning_amber_rounded,
                        size: 60,
                        style: NeumorphicStyle(
                          color: Colors.amber[700],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        translation(context).manageSubscription,
                        style: GoogleFonts.cairo(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: teal800(context),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isIOS
                            ? translation(context).cancelSubscriptionIOS
                            : translation(context).cancelSubscriptionAndroid,
                        style: GoogleFonts.cairo(
                          fontSize: 16.sp,
                          color: teal800(context),
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      NeumorphicButton(
                        style: NeumorphicStyle(
                          color: baseColor(context),
                          boxShape: NeumorphicBoxShape.roundRect(
                            BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(
                          translation(context).cancel,
                          style: GoogleFonts.cairo(
                            color: teal800(context),
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                      NeumorphicButton(
                        style: NeumorphicStyle(
                          color: Colors.red[400],
                          boxShape: NeumorphicBoxShape.roundRect(
                            BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(true),
                        child: Text(
                          translation(context).proceed,
                          style: GoogleFonts.cairo(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
        full: false, // Set to false to make it a more compact bottom sheet
      );

      final shouldProceed = result ?? false;

      if (!shouldProceed) {
        setState(() {
          _processingCancellation = false;
        });
        return;
      }

      // Use the RevenueCatService to show the subscription management page
      await revenueCatService.showManageSubscriptions();

      // Refresh subscription info after a short delay to allow for cancellation
      await Future.delayed(const Duration(seconds: 2));
      await _loadSubscriptionInfo();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            translation(context).subscriptionManagementError,
            style: GoogleFonts.cairo(),
          ),
          backgroundColor: Colors.red[400],
        ),
      );
      debugPrint('Error handling cancellation: $e');
    } finally {
      setState(() {
        _processingCancellation = false;
      });
    }
  }

  String _formatExpirationDate(String? expirationDateStr) {
    debugPrint("exp date: $expirationDateStr");
    if (expirationDateStr == null || expirationDateStr.isEmpty) {
      return translation(context).notAvailableForTestPurchases;
    }

    try {
      // Parse the ISO format date string directly
      final expirationDate = DateTime.parse(expirationDateStr);
      return DateFormat('MMM dd, yyyy').format(expirationDate);
    } catch (e) {
      debugPrint('Error formatting date: $e');
      return translation(context).notAvailableForTestPurchases;
    }
  }

  int _getDaysRemaining(String? expirationDateStr) {
    if (expirationDateStr == null || expirationDateStr.isEmpty) {
      // For test purchases or when expiration date is not available
      return -1;
    }

    try {
      final expirationDate = DateTime.parse(expirationDateStr);
      final now = DateTime.now();
      return expirationDate.difference(now).inDays;
    } catch (e) {
      debugPrint('Error calculating days remaining: $e');
      return -1;
    }
  }

  String _getCurrentPrice(EntitlementInfo? entitlement) {
    if (entitlement == null) return translation(context).unknown;

    try {
      for (final package in _packages) {
        if (package.identifier == entitlement.productIdentifier ||
            package.storeProduct.identifier == entitlement.productIdentifier) {
          return package.storeProduct.priceString;
        }
      }

      // If we couldn't find an exact match, try to find by subscription type
      final isMonthly =
          _getSubscriptionType(entitlement) == translation(context).monthly;

      for (final package in _packages) {
        final packageType = package.packageType;
        if ((isMonthly && packageType == PackageType.monthly) ||
            (!isMonthly && packageType == PackageType.annual)) {
          return package.storeProduct.priceString;
        }
      }

      return translation(context).unknown;
    } catch (e) {
      debugPrint('Error getting current price: $e');
      return translation(context).unknown;
    }
  }

  bool _hasActiveSubscription() {
    return _customerInfo?.entitlements.active
            .containsKey('no_ads_theme_support') ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: baseColor(context),
      appBar: NeumorphicAppBar(
        centerTitle: true,
        title: Text(
          translation(context).manageSubscription,
          style: GoogleFonts.cairo(
            color: teal800(context),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: sizedActionWidget(
          child: NeumorphicButton(
            tooltip: 'Back',
            padding: buttonPadding(),
            style: NeumorphicStyle(
                color: baseColor(context),
                shape: NeumorphicShape.concave,
                depth: 5),
            onPressed: () => Navigator.pop(context),
            provideHapticFeedback: HiveProvider.vibrationEnabled,
            child: Icon(
              Icons.arrow_back,
              color: teal800(context),
            ),
          ),
        ),
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: teal800(context),
              ),
            )
          : _errorMessage != null
              ? _buildErrorView()
              : _buildSubscriptionDetails(),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeumorphicIcon(
              Icons.error_outline,
              size: 70,
              style: NeumorphicStyle(
                color: Colors.red[400],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              translation(context).somethingWentWrong,
              style: GoogleFonts.cairo(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              _errorMessage ?? translation(context).unknownError,
              style: GoogleFonts.cairo(
                fontSize: 16.sp,
                color: teal800(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            NeumorphicButton(
              style: NeumorphicStyle(
                color: baseColor(context),
              ),
              onPressed: _loadSubscriptionInfo,
              child: Text(
                translation(context).tryAgain,
                style: GoogleFonts.cairo(
                  color: teal800(context),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionDetails() {
    if (!_hasActiveSubscription()) {
      return _buildNoSubscriptionView();
    }

    // Extract active entitlement
    final activeEntitlement =
        _customerInfo!.entitlements.active['no_ads_theme_support'];

    // Format the expiration date
    final String expirationDateString = _formatExpirationDate(
      activeEntitlement?.expirationDate,
    );

    // Format the expiration date
    final String lastPurchaseDate = _formatExpirationDate(
      activeEntitlement?.latestPurchaseDate,
    );

    debugPrint("test:: ${activeEntitlement?.expirationDate}");

    // Calculate days remaining and current price
    final int daysRemaining =
        _getDaysRemaining(activeEntitlement?.expirationDate);
    final String currentPrice = _getCurrentPrice(activeEntitlement);

    // Get subscription status
    final bool willRenew = activeEntitlement?.willRenew ?? false;

    // Get subscription type (monthly or yearly)
    final String subscriptionType = _getSubscriptionType(activeEntitlement);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Neumorphic(
              style: NeumorphicStyle(
                color: baseColor(context),
                boxShape: NeumorphicBoxShape.roundRect(
                  BorderRadius.circular(15),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    NeumorphicIcon(
                      Icons.workspace_premium,
                      size: 60,
                      style: NeumorphicStyle(
                        color: teal800(context),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      translation(context).premiumSubscription,
                      style: GoogleFonts.cairo(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: teal800(context),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subscriptionType +
                          (willRenew
                              ? ' - ${translation(context).autoRenewing}'
                              : ' - ${translation(context).willNotRenew}'),
                      style: GoogleFonts.cairo(
                        fontSize: 16.sp,
                        color:
                            willRenew ? Colors.green[700] : Colors.orange[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            translation(context).subscriptionDetails,
            style: GoogleFonts.cairo(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: teal800(context),
            ),
          ),
          const SizedBox(height: 15),
          Neumorphic(
            style: NeumorphicStyle(
              intensity: 0.8,
              color: baseColor(context),
              boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(15)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildDetailItem(
                    icon: Icons.date_range,
                    title: translation(context).lastPurchaseDate,
                    value: lastPurchaseDate,
                  ),
                  const Divider(height: 24),
                  _buildDetailItem(
                    icon: Icons.date_range,
                    title: translation(context).renewalDate,
                    value: expirationDateString,
                  ),
                  const Divider(height: 24),
                  _buildDetailItem(
                    icon: Icons.timelapse,
                    title: translation(context).daysRemaining,
                    value: daysRemaining.toString(),
                  ),
                  const Divider(height: 24),
                  _buildDetailItem(
                    icon: Icons.attach_money,
                    title: translation(context).currentPlanPrice,
                    value: currentPrice,
                  ),
                  const Divider(height: 24),
                  _buildDetailItem(
                      icon: Icons.verified_user,
                      title: translation(context).status,
                      value: !willRenew
                          ? translation(context).active
                          : translation(context).canceled,
                      valueColor: !willRenew ? teal800(context) : Colors.red,
                      willRenew: willRenew),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: _processingCancellation
                ? CircularProgressIndicator(
                    color: teal800(context),
                  )
                : willRenew
                    ? NeumorphicButton(
                        style: NeumorphicStyle(
                          color: Colors.red[400],
                          boxShape: NeumorphicBoxShape.roundRect(
                            BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: _cancelSubscription,
                        child: Text(
                          translation(context).cancelSubscription,
                          style: GoogleFonts.cairo(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                      )
                    : NeumorphicButton(
                        style: NeumorphicStyle(
                          color: Colors.green[600],
                          boxShape: NeumorphicBoxShape.roundRect(
                            BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          // Navigate to the purchase screen to resubscribe
                          Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (context) => AdRemovalScreen(),
                              ));
                        },
                        child: Text(
                          translation(context).renewSubscription,
                          style: GoogleFonts.cairo(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  String _getSubscriptionType(EntitlementInfo? entitlement) {
    if (entitlement == null) return translation(context).unknown;

    // Check the product identifier to determine subscription type
    final productId = entitlement.productIdentifier.toLowerCase();

    if (productId.contains('monthly') || productId.contains('month')) {
      return translation(context).monthly;
    } else if (productId.contains('annual') ||
        productId.contains('yearly') ||
        productId.contains('year')) {
      return translation(context).annual;
    } else {
      // Check the period string if available
      final period = entitlement.periodType.toString() ?? '';
      if (period.contains('month')) {
        return translation(context).monthly;
      } else if (period.contains('year') || period.contains('annual')) {
        return translation(context).annual;
      }
    }

    return translation(context).subscription;
  }

  Widget _buildNoSubscriptionView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeumorphicIcon(
              Icons.card_membership,
              size: 70,
              style: NeumorphicStyle(
                color: teal800(context),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              translation(context).noActiveSubscription,
              style: GoogleFonts.cairo(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              translation(context).upgradeSubscriptionMessage,
              style: GoogleFonts.cairo(
                fontSize: 16.sp,
                color: teal800(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            NeumorphicButton(
              style: NeumorphicStyle(
                color: teal800(context),
                boxShape: NeumorphicBoxShape.roundRect(
                  BorderRadius.circular(50),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                // Navigate to the purchase screen
                Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder: (context) => AdRemovalScreen(),
                    ));
              },
              child: Text(
                translation(context).getPremium,
                style: GoogleFonts.cairo(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String title,
    required String value,
    Color? valueColor,
    bool willRenew = false,
  }) {
    return Row(
      children: [
        NeumorphicIcon(
          icon,
          size: 24,
          style: NeumorphicStyle(
            color: teal800(context),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: GoogleFonts.cairo(
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
              color: teal800(context),
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              value,
              style: GoogleFonts.cairo(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                color: valueColor ?? teal800(context),
              ),
            ),
            if (willRenew)
              Text(
                translation(context).accessUntilExpiry,
                textAlign: TextAlign.center,
                style: GoogleFonts.cairo(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
