import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:proximity_sensor/proximity_sensor.dart';
import 'package:rakaat_tracker/db/hiveprovider.dart';
import 'package:rakaat_tracker/screens/choose_mode_screen.dart';
import 'package:rakaat_tracker/util/color_const.dart';
import 'package:rakaat_tracker/util/common_utils.dart';
import 'package:rakaat_tracker/widgets/bulb_path.dart';
import 'package:rakaat_tracker/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TestSensor extends StatefulWidget {
  final bool initialTest;

  const TestSensor({super.key, required this.initialTest});

  @override
  State<TestSensor> createState() => _TestSensorState();
}

class _TestSensorState extends State<TestSensor> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: baseColor(context),
      appBar: NeumorphicAppBar(
        automaticallyImplyLeading: false,
        actions: [
          if(!widget.initialTest) sizedActionWidget(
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
                Icons.close,
                color: blackWhite(context),
              ),
            ),
          )
        ],
        centerTitle: true,
        textStyle: GoogleFonts.cairo(
            fontWeight: FontWeight.bold,
            color: teal800(context),
            fontSize: 22.sp),
        title: GestureDetector(
          onTap: () {},
          child: Text(translation(context).test_sensor_tr),
        ),
      ),
      body: SafeArea(
        child: body(context),
      ),
    );
  }

  Widget body(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.all(20),
      children: [
        _logo(),
        const SizedBox(
          height: 40,
        ),
        Text(
          translation(context).test_sensor_question_tr,
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.w900,
            fontSize: 18.sp,
            color: teal800(context),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        _testSensorButtons(context),
        SizedBox(
          height: 30,
        ),
        _note(context),
        SizedBox(
          height: 30,
        ),
      ],
    );
  }

  Neumorphic _note(BuildContext context) {
    return Neumorphic(
      padding: const EdgeInsets.all(10),
      style: NeumorphicStyle(
        boxShape: NeumorphicBoxShape.roundRect(
          BorderRadius.circular(10),
        ),
      ),
      child: RichText(
        text: TextSpan(
            text: "${translation(context).note_tr}: ",
            style: GoogleFonts.poppins(
              color: teal800(context),
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(
                text: translation(context).test_sensor_note_tr,
                    style: GoogleFonts.poppins(
                  color: teal800(context),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
              )
            ]),
      ),
    );
  }

  Row _testSensorButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: NeumorphicButton(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            margin: const EdgeInsets.all(10),
            style: NeumorphicStyle(
              color: teal800(context),
              depth: 5,
              boxShape: NeumorphicBoxShape.roundRect(
                BorderRadius.circular(
                  30,
                ),
              ),
            ),
            onPressed: () => _onButtonPress(false),
            child: Text(
              translation(context).no_tr,
              textAlign: TextAlign.center,
              style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  color: baseColor(context),
                  fontSize: 18.sp),
            ),
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Expanded(
          child: NeumorphicButton(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            margin: const EdgeInsets.all(10),
            style: NeumorphicStyle(
              color: teal800(context),
              depth: 5,
              boxShape: NeumorphicBoxShape.roundRect(
                BorderRadius.circular(
                  30,
                ),
              ),
            ),
            onPressed: () => _onButtonPress(true),
            child: Text(
              translation(context).yes_tr,
              textAlign: TextAlign.center,
              style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  color: baseColor(context),
                  fontSize: 18.sp),
            ),
          ),
        ),
      ],
    );
  }

  Center _logo() {
    return Center(
      child: Neumorphic(
          style: NeumorphicStyle(
            boxShape: NeumorphicBoxShape.path(LightbulbPathProvider()),
          ),
          child: StreamBuilder<int>(
              stream: ProximitySensor.events,
              initialData: 0,
              builder: (context, AsyncSnapshot<int> snapshot) {
                bool isNear = false;
                if (snapshot.hasData) {
                  isNear = snapshot.data! > 0;
                }

                return SizedBox(
                  height: 70.w,
                  width: 70.w,
                  child: ColoredBox(
                      color: isNear ? teal800(context) : Colors.grey),
                );
              })),
    );
  }

  // save the settings of the sensor test based on button press=
  _onButtonPress(bool value) {
    // if the sensor is working, set to true else set to false and enable the light sensor option
    HiveProvider.proximityAvailable = value;
    HiveProvider.proximitySensorTestCompleted = true;
    HiveProvider.lightSensorEnabled = !value;

    // if the first time visiting this. screen move to onboarding else go close this
    if (widget.initialTest) {
      Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(seconds: 1),
            pageBuilder: (context, animation, secondaryAnimation) =>
                const ChooseModeScreen(),
          ));
    } else {
      Navigator.pop(context);
    }
  }
}
