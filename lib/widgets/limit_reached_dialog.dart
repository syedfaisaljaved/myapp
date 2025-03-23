// widgets/limit_reached_dialog.dart
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rakaat_tracker/ads/ad_click_tracker.dart';
import 'package:rakaat_tracker/ads/ironsource_manager.dart';
import 'package:rakaat_tracker/util/color_const.dart';
import 'package:rakaat_tracker/util/common_utils.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class LimitReachedDialog extends StatefulWidget {
  const LimitReachedDialog({
    super.key,
  });

  @override
  _LimitReachedDialogState createState() => _LimitReachedDialogState();
}

class _LimitReachedDialogState extends State<LimitReachedDialog> {
  int _selectedOption = 0; // 0 for ad, 1 for subscription

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Your free usage limit reached",
            style: GoogleFonts.cairo(
                fontSize: 18.sp,
                fontWeight: FontWeight.w900,
                color: teal800(context)),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 10,
          ),
          // Watch Ad Option
          RadioListTile<int>(
            title: Text(
              "Watch a 30-second to continue",
              style: GoogleFonts.cairo(
                  fontWeight: FontWeight.w700, color: teal800(context)),
            ),
            value: 0,
            groupValue: _selectedOption,
            onChanged: (value) {
              setState(() {
                _selectedOption = value!;
              });
            },
          ),

          // Subscribe Option
          RadioListTile<int>(
            title: Text(
              "Subscribe for unlimited access",
              style: GoogleFonts.cairo(
                  fontWeight: FontWeight.w700, color: teal800(context)),
            ),
            value: 1,
            groupValue: _selectedOption,
            onChanged: (value) {
              setState(() {
                _selectedOption = value!;
              });
            },
          ),
          // Button Row
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              NeumorphicButton(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                margin: const EdgeInsets.all(10),
                style: NeumorphicStyle(
                  color: baseColor(context),
                  boxShape: NeumorphicBoxShape.roundRect(
                    BorderRadius.circular(
                      30,
                    ),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text(
                  translation(context).close_tr,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cairo(
                      fontWeight: FontWeight.bold,
                      color: teal800(context),
                      fontSize: 16.sp),
                ),
              ),
              const SizedBox(width: 8),
              NeumorphicButton(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                margin: const EdgeInsets.all(10),
                style: NeumorphicStyle(
                  color: teal800(context),
                  boxShape: NeumorphicBoxShape.roundRect(
                    BorderRadius.circular(
                      30,
                    ),
                  ),
                ),
                onPressed: () {
                  if (_selectedOption == 0) {
                    // watch ad
                    IronSourceManager.instance.showRewardedVideoAd(
                      onVideoComplete: () {
                        Navigator.pop(context, {"value": "videoCompleted"});
                      },
                      onError: (_) {
                        Navigator.pop(context, {"value": "errorOccurred"});
                      },
                      onVideoClosed: () {
                        Navigator.pop(context, {"value": "videoClosed"});
                      },
                    );
                  } else {
                    // go to purchase page
                    Navigator.pop(context, {"value": "goToPurchase"});
                  }
                },
                child: Text(
                  "Continue",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cairo(
                      fontWeight: FontWeight.bold,
                      color: baseColor(context),
                      fontSize: 16.sp),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
