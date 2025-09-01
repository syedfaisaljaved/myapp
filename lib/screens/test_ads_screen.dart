import 'package:flutter/material.dart';
import 'package:rakaat_tracker/ads/ironsource_manager.dart';

class TestAdsScreen extends StatefulWidget {
  const TestAdsScreen({Key? key}) : super(key: key);

  @override
  State<TestAdsScreen> createState() => _TestAdsScreenState();
}

class _TestAdsScreenState extends State<TestAdsScreen> {
  bool _showBanner = false;
  String _statusMessage = 'Ready to test ads';

  @override
  void initState() {
    super.initState();
    IronSourceManager.instance.setContext(context);
  }

  void _updateStatus(String message) {
    setState(() {
      _statusMessage = message;
    });
    print('📱 Status: $message');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Ads'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // Status display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Text(
              'Status: $_statusMessage',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),

          // Test buttons
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Initialization status
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            'IronSource Status',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            IronSourceManager.instance.isInitialized
                                ? '✅ Initialized'
                                : '❌ Not Initialized',
                            style: TextStyle(
                              color: IronSourceManager.instance.isInitialized
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Banner Ad Controls
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _showBanner = !_showBanner;
                      });
                      _updateStatus(_showBanner ? 'Banner ad shown' : 'Banner ad hidden');
                    },
                    icon: Icon(_showBanner ? Icons.visibility_off : Icons.visibility),
                    label: Text(_showBanner ? 'Hide Banner Ad' : 'Show Banner Ad'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Interstitial Ad
                  ElevatedButton.icon(
                    onPressed: () async {
                      _updateStatus('Loading interstitial ad...');
                      final success = await IronSourceManager.instance.showInterstitialAd();
                      _updateStatus(success
                          ? 'Interstitial ad displayed'
                          : 'Interstitial ad not ready');
                    },
                    icon: const Icon(Icons.fullscreen),
                    label: const Text('Show Interstitial Ad'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Rewarded Video Ad
                  ElevatedButton.icon(
                    onPressed: () async {
                      _updateStatus('Loading rewarded video...');
                      final success = await IronSourceManager.instance.showRewardedVideoAd(
                        onComplete: () {
                          _updateStatus('🏆 User earned reward!');
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('🏆 Reward earned!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        onError: (error) {
                          _updateStatus('❌ Rewarded ad error: $error');
                        },
                        onClosed: () {
                          _updateStatus('Rewarded ad closed');
                        },
                      );

                      if (!success) {
                        _updateStatus('Rewarded video not available');
                      }
                    },
                    icon: const Icon(Icons.play_circle_filled),
                    label: const Text('Show Rewarded Video'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),

                  const Spacer(),

                  // Instructions
                  Card(
                    color: Colors.blue[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            '💡 Tips for testing:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          Text('• Test ads may take a few seconds to load'),
                          Text('• Check the console logs for detailed info'),
                          Text('• Make sure you\'re in debug mode'),
                          Text('• Test on a real device for best results'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Banner ad area
          if (_showBanner)
            Container(
              height: 60,
              color: Colors.grey[100],
              child: IronSourceManager.instance.createBanner(context),
            ),
        ],
      ),
    );
  }
}
