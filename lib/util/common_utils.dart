import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:rakaat_tracker/db/hiveprovider.dart';
import 'package:rakaat_tracker/model/remote_config.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:url_launcher/url_launcher.dart';

import 'color_const.dart';

AppLocalizations translation(BuildContext context) {
  return AppLocalizations.of(context)!;
}

String getCountryName(String countryCode) {
  switch (countryCode) {
    case "ar":
      return "عربي";
    case "bn":
      return "বাংলা";
    case "de":
      return "Deutsch";
    case "es":
      return "Español";
    case "fa":
      return "فارسی";
    case "fil":
      return "Filipino";
    case "fr":
      return "Français";
    case "hi":
      return "हिंदी";
    case "id":
      return "Bahasa Indonesia";
    case "it":
      return "Italiano";
    case "ja":
      return "日本語";
    case "ko":
      return "한국어";
    case "ms":
      return "Bahasa Melayu";
    case "nl":
      return "Nederlands";
    case "pl":
      return "Polski";
    case "pt":
      return "Português";
    case "pt_BR":
      return "Português (Brasil)";
    case "pt_PT":
      return "Português (Portugal)";
    case "ru":
      return "Русский";
    case "th":
      return "ไทย";
    case "tr":
      return "Türkçe";
    case "ur":
      return "اردو";
    case "zh":
    case "zh_CN":
      return "中文 (简体)";
    case "zh_TW":
      return "中文 (繁體)";
    case "en":
    default:
      return "English";
  }
}

String getLanguageByCountry(String countryCode) {
  switch (countryCode) {
    case "ar":
      return "ar_SA";
    case "bn":
      return "bn_BD";
    case "de":
      return "de_DE";
    case "es":
      return "es_ES";
    case "fa":
      return "fa_IR";
    case "fil":
      return "fil_PH";
    case "fr":
      return "fr_FR";
    case "hi":
      return "hi_IN";
    case "id":
      return "id_ID";
    case "it":
      return "it_IT";
    case "ja":
      return "ja_JP";
    case "ko":
      return "ko_KR";
    case "ms":
      return "ms_MY";
    case "nl":
      return "nl_NL";
    case "pl":
      return "pl_PL";
    case "pt":
      return "pt_PT";
    case "pt_BR":
      return "pt_BR";
    case "pt_PT":
      return "pt_PT";
    case "ru":
      return "ru_RU";
    case "th":
      return "th_TH";
    case "tr":
      return "tr_TR";
    case "ur":
      return "ur_PK";
    case "zh":
    case "zh_CN":
      return "zh_CN";
    case "zh_TW":
      return "zh_TW";
    case "en":
    default:
      return "en_US";
  }
}

Future<void> getLightVibration() async {
  try {
    // Check if the device can vibrate
    bool canVibrate = await Vibrate.canVibrate;
    if (canVibrate && HiveProvider.vibrationEnabled) {
      Vibrate.feedback(FeedbackType.success);
    }
  } catch (e) {}
}

Future<void> getHeavyVibration() async {
  try {
    // Check if the device can vibrate
    bool canVibrate = await Vibrate.canVibrate;
    if (canVibrate && HiveProvider.vibrationEnabled) {
      Vibrate.feedback(FeedbackType.heavy);
    }
  } catch (e) {}
}

Future<void> getVibration() async {
  try {
    // Check if the device can vibrate
    bool canVibrate = await Vibrate.canVibrate;
    if (canVibrate && HiveProvider.vibrationEnabled) {
      Vibrate.vibrate();
    }
  } catch (e) {}
}

Future<void> getVibrationWithPauses(int rakaat) async {
  try {
    // Check if the device can vibrate
    bool canVibrate = await Vibrate.canVibrate;
    if (canVibrate && HiveProvider.vibrationEnabled) {
      final vibrations =
          List.generate(rakaat, (index) => const Duration(milliseconds: 500));
      for (final Duration d in vibrations) {
        await Vibrate.vibrate();
        //Because the native vibration is not awaited, we need to wait for
        //the vibration to end before launching another one
        await Future.delayed(d);
      }
    }
  } catch (e) {}
}

Future<dynamic> getBottomSheet(BuildContext context, Widget widget, {bool full = true}) async {
  return await showModalBottomSheet(
    backgroundColor: baseColor(context),
    isScrollControlled: full,
    context: context,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.sp), topRight: Radius.circular(20.sp))),
    builder: (context) {
      return widget;
    },
  );
}

Future<RemoteConfigModel> checkForAppUpdate() async {
  int versionCode;
  FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;

  PackageInfo packageInfo = await PackageInfo.fromPlatform();
  versionCode = int.parse(packageInfo.buildNumber);
  debugPrint("version code: $versionCode");

  // Using default duration to force fetching from remote server.
  RemoteConfigModel remoteConfigModel = RemoteConfigModel(
      link:
          'https://play.google.com/store/apps/details?id=com.fj.salah.rakaat.tracker',
      linkIos: 'Your iOS app link',
      versionCode: versionCode,
      versionCodeIos: versionCode,
      optional: false,
      optionalIos: false,
      updateRequired: false);

  try {
    await remoteConfig.fetchAndActivate();
    await remoteConfig.setDefaults(remoteConfigModel.toJson());

    if (Platform.isAndroid) {
      if (remoteConfig.getInt('version_code').toInt() > versionCode) {
        // enter code
        remoteConfigModel.updateRequired = true;
        remoteConfigModel.optional = remoteConfig.getBool("optional");
        return remoteConfigModel;
      }
    } else if (Platform.isIOS) {
      if (remoteConfig.getInt('version_code_ios').toInt() > versionCode) {
        // enter code
        remoteConfigModel.updateRequired = true;
        remoteConfigModel.optional = remoteConfig.getBool("optional_ios");
        return remoteConfigModel;
      }
    }

    return remoteConfigModel;
  } catch (exception, _) {
    debugPrint("remote exception: $exception");
    debugPrint(
        'Unable to fetch remote config. Cached or default values will be used');
    return remoteConfigModel;
  }
}

void openEmailApp() async {
  final Uri params = Uri(
    scheme: 'mailto',
    path: 'devfaisalj@gmail.com',
    query: encodeQueryParameters(<String, String>{
      'subject': 'Rakaat Tracker Feedback',
    }),
  );

  await launchUrl(params);
}

String? encodeQueryParameters(Map<String, String> params) {
  return params.entries
      .map((MapEntry<String, String> e) =>
  '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
      .join('&');
}
