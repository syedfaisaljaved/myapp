import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:rakaat_tracker/screens/purchase_successful.dart';

class RevenueCatDebugScreen extends StatelessWidget {
  const RevenueCatDebugScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RevenueCat Debug'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Testing Tools',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Purchase Simulation',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _simulateSuccessfulPurchase(context),
                    child: const Text('Simulate Successful Purchase'),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => _simulateFailedPurchase(context),
                    child: const Text('Simulate Failed Purchase'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Customer Info',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _refreshCustomerInfo,
                    child: const Text('Refresh Customer Info'),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => _showCustomerInfo(context),
                    child: const Text('Show Customer Info Details'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Testing Mode',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Test Mode'),
                    subtitle: const Text('Enable to bypass actual purchases'),
                    value: true,
                    onChanged: (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Test mode ${value ? 'enabled' : 'disabled'}')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            'Note: These tools are meant for testing purposes only and should not be accessible in production builds.',
            style: TextStyle(fontStyle: FontStyle.italic, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Future<void> _simulateSuccessfulPurchase(BuildContext context) async {
    // Navigate to confirmation screen directly
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const PurchaseConfirmationScreen()),
    );
  }

  Future<void> _simulateFailedPurchase(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Purchase failed: Test error message')),
    );
  }

  Future<void> _refreshCustomerInfo() async {
    try {
      await Purchases.getCustomerInfo();
    } catch (e) {
      print('Error fetching customer info: $e');
    }
  }

  Future<void> _showCustomerInfo(BuildContext context) async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Customer Info'),
          content: SingleChildScrollView(
            child: Text(
                'Entitlements: ${customerInfo.entitlements.active.keys.join(', ')}\n'
                    'Original App User ID: ${customerInfo.originalAppUserId}\n'
                    'Latest Expiration Date: ${customerInfo.latestExpirationDate}'
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }
}