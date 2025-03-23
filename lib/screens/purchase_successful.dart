import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rakaat_tracker/util/color_const.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PurchaseConfirmationScreen extends StatelessWidget {
  const PurchaseConfirmationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: baseColor(context),
      body: Neumorphic(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success animation/icon
              NeumorphicIcon(
                Icons.check_circle_rounded,
                size: 30.w,
                style: NeumorphicStyle(
                  color: teal800(context),
                ),
                
              ),

              const SizedBox(height: 32),

              // Success message
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  'Purchase Successful!',
                  style: GoogleFonts.cairo(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: teal800(context)
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 16),

              // Confirmation details
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  'You are now enjoying an ad-free experience. Thank you for your support!',
                  style: GoogleFonts.cairo(
                    fontSize: 18,
                    color: teal800(context),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 48),

              // Continue button
              NeumorphicButton(
                onPressed: () => Navigator.pop(context),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                style: NeumorphicStyle(
                  color: baseColor(context),
                  boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(30))
                ),
                child: Text(
                  'Continue',
                  style: GoogleFonts.cairo(fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: teal800(context)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}