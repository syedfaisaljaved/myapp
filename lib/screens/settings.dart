import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:rakaat_tracker/ads/ad_manager.dart';
import 'package:rakaat_tracker/db/hiveprovider.dart';
import 'package:rakaat_tracker/screens/instructions_screen.dart';
import 'package:rakaat_tracker/screens/manage_subscription_screen.dart';
import 'package:rakaat_tracker/util/color_const.dart';
import 'package:rakaat_tracker/util/common_utils.dart';
import 'package:rakaat_tracker/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> with SingleTickerProviderStateMixin {
  // used for night theme toggle
  bool isCollapsed = HiveProvider.nightModeEnabled; // Toggle state

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
      value: isCollapsed ? 0 : 1 // expanded
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box(HiveProvider.box_auth).listenable(),
      builder: (context, value, child) => ListView(
        shrinkWrap: true,
        children: [
          _rakaatSettings(context),
          if(!adManager.showingAds)_appSettings(context),
          _manageSubscription(context),
          _instructions(context),
          _feedback(context)
        ],
      ),
    );
  }

  _rakaatSettings(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            title: Text(
              translation(context).vibration_tr,
              style: GoogleFonts.cairo(
                fontSize: 19.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
            ),
            trailing: NeumorphicSwitch(
              height: 24.sp,
              style: NeumorphicSwitchStyle(
                inactiveThumbColor: baseColor(context),
                inactiveTrackColor: baseColor(context),
                activeThumbColor: baseColor(context),
                activeTrackColor: teal800(context),
              ),
              value: HiveProvider.vibrationEnabled,
              onChanged: (value) async {
                HiveProvider.vibrationEnabled = !HiveProvider.vibrationEnabled;
                // await getLightVibration();
              },
            ),
          ),
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            title: Text(
              translation(context).hide_sajda_tr,
              style: GoogleFonts.cairo(
                fontSize: 19.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
            ),
            trailing: NeumorphicSwitch(
              height: 24.sp,
              style: NeumorphicSwitchStyle(
                inactiveThumbColor: baseColor(context),
                inactiveTrackColor: baseColor(context),
                activeThumbColor: baseColor(context),
                activeTrackColor: teal800(context),
              ),
              value: HiveProvider.hideSujoodCounter,
              onChanged: (value) async {
                // await getLightVibration();

                HiveProvider.hideSujoodCounter =
                    !HiveProvider.hideSujoodCounter;
              },
            ),
          ),
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            title: Text(
              translation(context).sajda_interval_tr,
              style: GoogleFonts.cairo(
                fontSize: 19.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                squareButton(
                  context,
                  Icons.remove_rounded,
                  () async {
                    // await getLightVibration();

                    if (HiveProvider.intervalSujood < 1) {
                      return;
                    }
                    HiveProvider.intervalSujood =
                        HiveProvider.intervalSujood - 1;
                  },
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  child: Text(
                    "${HiveProvider.intervalSujood}s",
                    style: GoogleFonts.cairo(
                      fontWeight: FontWeight.bold,
                      fontSize: 19.sp,
                      color: teal800(context),
                    ),
                  ),
                ),
                squareButton(
                  context,
                  Icons.add_rounded,
                  () async {
                    // await getLightVibration();

                    if (HiveProvider.intervalSujood > 9) {
                      return;
                    }
                    HiveProvider.intervalSujood =
                        HiveProvider.intervalSujood + 1;
                  },
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Divider(
            height: 10,
            thickness: 1,
            color: teal800(context),
            indent: 20,
            endIndent: 20,
          ),
        ],
      );

  _instructions(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              translation(context).instructions_tr,
              style: GoogleFonts.cairo(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
            ),
          ),
          ListTile(
              onTap: () async {
                // await getLightVibration();

                if (context.mounted) {
                  Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => InstructionsScreen(
                          mode: HiveProvider.proximityAvailable ? "proxi" : "light",
                        ),
                      ));
                }
              },
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              title: Text(
                HiveProvider.proximityAvailable ? translation(context).proxi_tr : translation(context).light_tr,
                style: GoogleFonts.cairo(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: teal800(context),
                ),
              ),
              trailing: Neumorphic(
                margin: const EdgeInsets.all(4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                style: NeumorphicStyle(
                    color: baseColor(context),
                    depth: 5,
                    boxShape:
                        NeumorphicBoxShape.roundRect(BorderRadius.circular(5))),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: teal800(context),
                ),
              )),
          ListTile(
              onTap: () async {
                // await getLightVibration();

                if (context.mounted) {
                  Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => const InstructionsScreen(
                          mode: "pocket",
                        ),
                      ));
                }
              },
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              title: Text(
                translation(context).pocket_tr,
                style: GoogleFonts.cairo(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: teal800(context),
                ),
              ),
              trailing: Neumorphic(
                margin: const EdgeInsets.all(4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                style: NeumorphicStyle(
                    color: baseColor(context),
                    depth: 5,
                    boxShape:
                        NeumorphicBoxShape.roundRect(BorderRadius.circular(5))),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: teal800(context),
                ),
              )),
          if(HiveProvider.proximityAvailable) ListTile(
              onTap: () async {
                // await getLightVibration();

                if (context.mounted) {
                  Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => const InstructionsScreen(
                          mode: "light",
                        ),
                      ));
                }
              },
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              title: Text(
                translation(context).light_tr,
                style: GoogleFonts.cairo(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: teal800(context),
                ),
              ),
              trailing: Neumorphic(
                margin: const EdgeInsets.all(4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                style: NeumorphicStyle(
                    color: baseColor(context),
                    depth: 5,
                    boxShape:
                        NeumorphicBoxShape.roundRect(BorderRadius.circular(5))),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: teal800(context),
                ),
              )),
          const SizedBox(
            height: 30,
          ),
          Divider(
            height: 10,
            thickness: 1,
            color: teal800(context),
            indent: 20,
            endIndent: 20,
          ),
        ],
      );

  _feedback(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              translation(context).help_improve_tr,
              style: GoogleFonts.cairo(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            alignment: Alignment.centerLeft,
            child: NeumorphicButton(
              onPressed: () {
                openEmailApp();
              },
              provideHapticFeedback: HiveProvider.vibrationEnabled,
              style: NeumorphicStyle(
                color: tealWhite(context),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.feedback_rounded,
                    color: Color(0xFFD7D7CC),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(
                    translation(context).give_feedback_tr,
                    style: GoogleFonts.cairo(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFD7D7CC),
                        height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 50,
          ),
        ],
      );

  _appSettings(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  translation(context).theme,
                  style: GoogleFonts.cairo(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: teal800(context),
                  ),
                ),
                isCollapsed ? SizedBox.shrink() : NeumorphicButton(
                  margin: EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(8),
                  style: NeumorphicStyle(
                    color: teal800(context),
                    depth: 10,
                    boxShape: NeumorphicBoxShape.circle(),
                  ),
                  child: Icon(
                    Icons.refresh,
                    size: 24,
                    color: baseColor(context),
                  ),
                  onPressed: () {
                    // reset color
                    Color baseColor = Color(0xffe1ddd6);
                    Color accentColor = Colors.teal.shade800;
                    HiveProvider.lightBaseColor = baseColor.toInt();
                    HiveProvider.lightAccentColor = accentColor.toInt();

                    if (NeumorphicTheme.isUsingDark(context)) {
                      debugPrint("set night to light theme");
                      // set night theme
                      HiveProvider.nightModeEnabled = false;
                      NeumorphicTheme.of(context)?.themeMode = ThemeMode.light;
                    }

                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      // Update only the light theme, keep dark theme unchanged
                      NeumorphicTheme.update(
                        context,
                        (theme) {
                          debugPrint("update theme");
                          if (NeumorphicTheme.isUsingDark(context)) {
                            debugPrint("update night theme");
                            return theme!;
                          }

                          debugPrint("update light theme");
                          return NeumorphicThemeData(
                            baseColor: baseColor,
                            accentColor: accentColor,
                            lightSource: LightSource.topLeft,
                            depth: 10,
                          );
                        },
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          ListTile(
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            title: Text(
              translation(context).night_mode_tr,
              style: GoogleFonts.cairo(
                fontSize: 19.sp,
                fontWeight: FontWeight.bold,
                color: teal800(context),
              ),
            ),
            trailing: NeumorphicSwitch(
              height: 24.sp,
              style: NeumorphicSwitchStyle(
                inactiveThumbColor: baseColor(context),
                inactiveTrackColor: baseColor(context),
                activeThumbColor: baseColor(context),
                activeTrackColor: teal800(context),
              ),
              value: NeumorphicTheme.isUsingDark(context),
              onChanged: (value) async {
                // await getLightVibration();

                if (context.mounted) {

                  setState(() {
                    isCollapsed = !NeumorphicTheme.isUsingDark(context);

                    if (isCollapsed) {
                      _controller.reverse(); // Collapse
                    } else {
                      _controller.forward(); // Expand
                    }
                  });

                  HiveProvider.nightModeEnabled =
                  !NeumorphicTheme.isUsingDark(context);
                  NeumorphicTheme.of(context)?.themeMode =
                  NeumorphicTheme.isUsingDark(context)
                      ? ThemeMode.light
                      : ThemeMode.dark;
                }
              },
            ),
          ),
          SizeTransition(
              sizeFactor: _animation, // Animates size from top down
              axisAlignment: -1.0, // Ensures it shrinks from the top
              child: ColorPickerApp()
          ),
          const SizedBox(
            height: 30,
          ),
          Divider(
            height: 10,
            thickness: 1,
            color: teal800(context),
            indent: 20,
            endIndent: 20,
          ),
        ],
      );

  _manageSubscription(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          title: Text(
            translation(context).manageSubscription,
            style: GoogleFonts.cairo(
              fontSize: 19.sp,
              fontWeight: FontWeight.bold,
              color: teal800(context),
            ),
          ),
          trailing: Neumorphic(
            margin: const EdgeInsets.all(4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            style: NeumorphicStyle(
              color: baseColor(context),
              depth: 5,
              boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(5)),
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: teal800(context),
            ),
          ),
          onTap: () {
            Navigator.push(
              context,
              CupertinoPageRoute(
                builder: (context) => const ManageSubscriptionScreen(),
              ),
            );
          },
        ),
        Divider(
          height: 10,
          thickness: 1,
          color: teal800(context),
          indent: 20,
          endIndent: 20,
        ),
      ],
    );
  }
}

class ColorPickerApp extends StatefulWidget {
  const ColorPickerApp({super.key});

  @override
  State<ColorPickerApp> createState() => _ColorPickerAppState();
}

class _ColorPickerAppState extends State<ColorPickerApp> {

  void _openColorPicker(BuildContext context, bool isBGPicker) async {
    await getBottomSheet(
      context,
      disableListGlow(
        child: bottomSheetSliderIcon(
          context: context,
          child: colorPickerModalWidget(
            context,
            widget: ColorPicker(
              onColorChanged: (Color selectedColor) {
                if (NeumorphicTheme.isUsingDark(context)) {
                  // set night theme to false
                  HiveProvider.nightModeEnabled = false;
                }

                // Update HiveProvider based on picker type
                if (isBGPicker) {
                  HiveProvider.lightBaseColor = selectedColor.toInt();
                } else {
                  HiveProvider.lightAccentColor = selectedColor.toInt();
                }

                // Update only the light theme, keep dark theme unchanged
                NeumorphicTheme.update(
                  context,
                  (theme) {
                    if (NeumorphicTheme.isUsingDark(context)) return theme!;

                    return NeumorphicThemeData(
                      baseColor: isBGPicker
                          ? selectedColor
                          : NeumorphicTheme.currentTheme(context).baseColor,
                      accentColor: isBGPicker
                          ? NeumorphicTheme.currentTheme(context).accentColor
                          : selectedColor,
                      lightSource: LightSource.topLeft,
                      depth: 10,
                    );
                  },
                );

                // Switch to light theme at last
                // NeumorphicTheme.of(context)?.themeMode = ThemeMode.light;
              },
              width: 10.w,
              height: 10.w,
              borderRadius: 4,
              spacing: 5,
              runSpacing: 5,
              // wheelDiameter: 50.w,
              subheading:
                  _colorPickerText(context, translation(context).color_shade_heading_tr),
              heading: _colorPickerText(context, translation(context).select_color_heading_tr),
              color: isBGPicker
                  ? NeumorphicTheme.currentTheme(context).baseColor
                  : NeumorphicTheme.currentTheme(context).accentColor,
              pickersEnabled: const <ColorPickerType, bool>{
                ColorPickerType.both: true,
                ColorPickerType.primary: false,
                ColorPickerType.accent: false,
                ColorPickerType.bw: false,
                ColorPickerType.custom: false,
                ColorPickerType.wheel: false,
              },
            ),
          ),
        ),
      ),
    );
  }

// Utility function to create styled text for the color picker
  Text _colorPickerText(BuildContext context, String text) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.cairo(
        fontWeight: FontWeight.bold,
        color: teal800(context),
        fontSize: 17.sp,
      ),
    );
  }

  // Call these instead of duplicate functions
  void _openBGColorPicker(BuildContext context) =>
      _openColorPicker(context, true);

  void _openFontColorPicker(BuildContext context) =>
      _openColorPicker(context, false);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          title: Text(
            translation(context).background_color_tr,
            style: GoogleFonts.cairo(
              fontSize: 19.sp,
              fontWeight: FontWeight.bold,
              color: teal800(context),
            ),
          ),
          trailing: NeumorphicFloatingActionButton(
            mini: true,
            onPressed: () => _openBGColorPicker(context),
            style: NeumorphicStyle(
                boxShape:
                    NeumorphicBoxShape.roundRect(BorderRadius.circular(10)),
                color: NeumorphicTheme.currentTheme(context).baseColor),
            child: null,
          ),
        ),
        ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          title: Text(
            translation(context).font_color_tr,
            style: GoogleFonts.cairo(
              fontSize: 19.sp,
              fontWeight: FontWeight.bold,
              color: teal800(context),
            ),
          ),
          trailing: NeumorphicFloatingActionButton(
            mini: true,
            onPressed: () => _openFontColorPicker(context),
            style: NeumorphicStyle(
                boxShape:
                    NeumorphicBoxShape.roundRect(BorderRadius.circular(10)),
                color: NeumorphicTheme.currentTheme(context).accentColor),
            child: null,
          ),
        ),
      ],
    );
  }
}
