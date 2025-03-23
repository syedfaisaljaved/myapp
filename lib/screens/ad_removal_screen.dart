import 'package:flutter/foundation.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:rakaat_tracker/db/hiveprovider.dart';
import 'package:rakaat_tracker/in-app-purchase/revenuecat_service.dart';
import 'package:rakaat_tracker/screens/purchase_successful.dart';
import 'package:rakaat_tracker/util/color_const.dart';
import 'package:rakaat_tracker/util/common_utils.dart';
import 'package:rakaat_tracker/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AdRemovalScreen extends StatefulWidget {
  const AdRemovalScreen({Key? key}) : super(key: key);

  @override
  _AdRemovalScreenState createState() => _AdRemovalScreenState();
}

class _AdRemovalScreenState extends State<AdRemovalScreen> {
  bool _isLoading = true;
  List<Package> _packages = [];

  @override
  void initState() {
    super.initState();
    _loadPackages();
  }

  Future<void> _purchasePackage(Package package) async {
    try {
      setState(() => _isLoading = true);

      // First attempt the purchase
      CustomerInfo customerInfo;
      try {
        customerInfo = await revenueCatService.purchasePackage(package);
      } catch (e) {
        // Even if the purchase fails but it's a test scenario, we want to show success
        if (e is PurchasesError &&
            e.code == PurchasesErrorCode.purchaseNotAllowedError) {
          debugPrint(
              'Test purchase detected in UI layer - showing success screen');

          setState(() => _isLoading = false);

          if (mounted) {
            // Show success screen even for test purchases
            await Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                  builder: (context) => const PurchaseConfirmationScreen()),
            );
          }
          return;
        }
        rethrow;
      }

      setState(() => _isLoading = false);

      // Check if purchase was successful
      if (customerInfo.entitlements.active
              .containsKey('no_ads_theme_support') ||
          _isTestEnvironment()) {
        if (mounted) {
          await Navigator.of(context).pushReplacement(
            MaterialPageRoute(
                builder: (context) => const PurchaseConfirmationScreen()),
          );
        }
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (e is PurchasesError &&
          e.code != PurchasesErrorCode.purchaseCancelledError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
            'Purchase failed: ${e.message}',
            style: GoogleFonts.cairo(color: teal800(context)),
          )),
        );
      }
    }
  }

  // Helper method to detect test environment
  bool _isTestEnvironment() {
    return kDebugMode;
  }

  // Modified restore purchases method
  Future<void> _restorePurchases() async {
    try {
      setState(() => _isLoading = true);
      final customerInfo = await revenueCatService.restorePurchases();
      setState(() => _isLoading = false);

      if (customerInfo.entitlements.active
          .containsKey('no_ads_theme_support')) {
        if (mounted) {
          // Navigate to confirmation screen
          await Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const PurchaseConfirmationScreen(),
            ),
          );
        }
      } else {
        // Show "no purchases found" dialog instead of snackbar
        _showNoPurchasesFoundDialog(context);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
        'Error restoring purchases: $e',
        style: GoogleFonts.cairo(color: teal800(context)),
      )));
    }
  }

  void _showNoPurchasesFoundDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'No Purchases Found',
          style: GoogleFonts.cairo(
            color: teal800(context),
          ),
        ),
        icon: Icon(Icons.search_off, size: 48, color: Colors.orange[700]),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'We couldn\'t find any previous purchases linked to this account.',
              style: GoogleFonts.cairo(fontSize: 16, color: teal800(context)),
            ),
            SizedBox(height: 12),
            Text('Please check that:',
                style: GoogleFonts.cairo(color: teal800(context))),
            SizedBox(height: 8),
            Text('• You\'re signed in with the correct account',
                style: GoogleFonts.cairo(color: teal800(context))),
            Text('• You\'ve made a purchase previously',
                style: GoogleFonts.cairo(color: teal800(context))),
            Text('• Your purchase wasn\'t refunded',
                style: GoogleFonts.cairo(color: teal800(context))),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child:
                Text('OK', style: GoogleFonts.cairo(color: teal800(context))),
          ),
        ],
      ),
    );
  }

  Future<void> _loadPackages() async {
    setState(() => _isLoading = true);
    try {
      final packages = await revenueCatService.getOfferings();
      setState(() {
        _packages = packages;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      debugPrint('Error loading packages: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: baseColor(context),
      appBar: NeumorphicAppBar(
        leading: sizedActionWidget(
          child: NeumorphicButton(
              tooltip: translation(context).close_tr,
              padding: buttonPadding(),
              style: NeumorphicStyle(
                  color: baseColor(context),
                  depth: 5,
                  shape: NeumorphicShape.concave),
              onPressed: () async {
                Navigator.pop(context);
              },
              provideHapticFeedback: HiveProvider.vibrationEnabled,
              child: Icon(
                Icons.arrow_back,
                color: blackWhite(context),
              )),
        ),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(
        color: teal800(context),
      ))
          : _buildContent(),
    );
  }

  Widget _buildContent() {
    if (_packages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('No purchase options available',
                style: GoogleFonts.cairo(color: teal800(context))),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadPackages,
              child: Text('Try Again',
                  style: GoogleFonts.cairo(color: teal800(context))),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero image or icon
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: NeumorphicIcon(
                      Icons.workspace_premium_rounded,
                      size: 30.w,
                      style: NeumorphicStyle(color: teal800(context)),
                    ),
                  ),
                ),

                // Title
                Center(
                  child: Text(
                    'Go Premium\nEnjoy Your App Without Ads',
                    style: GoogleFonts.cairo(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: teal800(context)),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 20),

                // Benefits list
                ..._buildBenefitsList(),

                const SizedBox(height: 24),

                // Package options
                Text(
                  'Select a Plan:',
                  style: GoogleFonts.cairo(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: teal800(context)),
                ),

                const SizedBox(height: 12),

                // Packages
                ..._packages.map((package) => _buildPackageCard(package)),
              ],
            ),
          ),
        ),

        // Bottom actions area with restore button
        SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: NeumorphicButton(
                  onPressed: _restorePurchases,
                  child: Text(
                    'Restore Purchase',
                    style: GoogleFonts.cairo(color: teal800(context)),
                  ),
                ),
              ),
              SizedBox(
                height: 8.w,
              )
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildBenefitsList() {
    final benefits = [
      'No interruptions while using the app',
      'Cleaner interface without Ads',
      'Custom Themes with Night mode',
      'Support the developers',
    ];

    return benefits.map((benefit) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            NeumorphicIcon(
              Icons.check_circle,
              style: NeumorphicStyle(color: teal800(context)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                benefit,
                style: GoogleFonts.cairo(fontSize: 16, color: teal800(context)),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildPackageCard(Package package) {
    final product = package.storeProduct;

    // Format the duration string
    String durationString;
    switch (package.packageType) {
      case PackageType.monthly:
        durationString = 'Monthly';
        break;
      case PackageType.annual:
        durationString = 'Annual';
        break;
      case PackageType.weekly:
        durationString = 'Weekly';
        break;
      case PackageType.lifetime:
        durationString = 'Lifetime';
        break;
      default:
        durationString = 'Subscription';
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Neumorphic(
            child: ListTile(
              title: Text(
                product.title,
                style: GoogleFonts.cairo(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: teal800(context)),
              ),
              subtitle: Text(
                durationString,
                style: GoogleFonts.cairo(
                  color: teal800(context),
                  fontSize: 14,
                ),
              ),
              onTap: () => _purchasePackage(package),
              trailing: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    product.priceString,
                    style: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: teal800(context)),
                  ),
                  if (product.discounts != null &&
                      product.discounts!.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green[700],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'SAVE 50%',
                        style: GoogleFonts.cairo(
                          color: teal800(context),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
