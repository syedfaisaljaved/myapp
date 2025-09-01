import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('pt', 'PT'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('ur'),
    Locale('zh'),
    Locale('zh', 'CN'),
    Locale('zh', 'TW')
  ];

  /// No description provided for @language_tr.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get language_tr;

  /// No description provided for @proxi_tr.
  ///
  /// In en, this message translates to:
  /// **'ProxiSense'**
  String get proxi_tr;

  /// No description provided for @pocket_tr.
  ///
  /// In en, this message translates to:
  /// **'PocketSense'**
  String get pocket_tr;

  /// No description provided for @app_name_tr.
  ///
  /// In en, this message translates to:
  /// **'Rakaat Tracker'**
  String get app_name_tr;

  /// No description provided for @mode_tr.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode_tr;

  /// No description provided for @light_tr.
  ///
  /// In en, this message translates to:
  /// **'LightSense'**
  String get light_tr;

  /// No description provided for @sense_tr.
  ///
  /// In en, this message translates to:
  /// **'Sense'**
  String get sense_tr;

  /// No description provided for @proxi_heading_tr.
  ///
  /// In en, this message translates to:
  /// **'Proxi'**
  String get proxi_heading_tr;

  /// No description provided for @pocket_heading_tr.
  ///
  /// In en, this message translates to:
  /// **'Pocket'**
  String get pocket_heading_tr;

  /// No description provided for @light_heading_tr.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light_heading_tr;

  /// No description provided for @app_slogan_tr.
  ///
  /// In en, this message translates to:
  /// **'Enhancing Your Salah Experience,\nRakaat by Rakaat'**
  String get app_slogan_tr;

  /// No description provided for @two_tr.
  ///
  /// In en, this message translates to:
  /// **'Two'**
  String get two_tr;

  /// No description provided for @three_tr.
  ///
  /// In en, this message translates to:
  /// **'Three'**
  String get three_tr;

  /// No description provided for @four_tr.
  ///
  /// In en, this message translates to:
  /// **'Four'**
  String get four_tr;

  /// No description provided for @taraweeh_tr.
  ///
  /// In en, this message translates to:
  /// **'Taraweeh'**
  String get taraweeh_tr;

  /// No description provided for @choose_tr.
  ///
  /// In en, this message translates to:
  /// **'Choose rakaat to start'**
  String get choose_tr;

  /// No description provided for @sujood_tr.
  ///
  /// In en, this message translates to:
  /// **'Sujood'**
  String get sujood_tr;

  /// No description provided for @rakaat_tr.
  ///
  /// In en, this message translates to:
  /// **'Rakaat'**
  String get rakaat_tr;

  /// No description provided for @msg_permission_not_granted_yet_tr.
  ///
  /// In en, this message translates to:
  /// **'Location access not available yet'**
  String get msg_permission_not_granted_yet_tr;

  /// No description provided for @msg_permission_granted_tr.
  ///
  /// In en, this message translates to:
  /// **'Location Access Granted'**
  String get msg_permission_granted_tr;

  /// No description provided for @msg_permission_required_tr.
  ///
  /// In en, this message translates to:
  /// **'This app requires access to Location'**
  String get msg_permission_required_tr;

  /// No description provided for @calibrate_tr.
  ///
  /// In en, this message translates to:
  /// **'Wave the phone in a figure 8 motion to calibrate'**
  String get calibrate_tr;

  /// No description provided for @calibrate_value_tr.
  ///
  /// In en, this message translates to:
  /// **'Compass Accuracy:'**
  String get calibrate_value_tr;

  /// No description provided for @low_tr.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low_tr;

  /// No description provided for @medium_tr.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium_tr;

  /// No description provided for @high_tr.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high_tr;

  /// No description provided for @vibration_tr.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibration_tr;

  /// No description provided for @hide_sajda_tr.
  ///
  /// In en, this message translates to:
  /// **'Hide Sajda Counter'**
  String get hide_sajda_tr;

  /// No description provided for @sajda_interval_tr.
  ///
  /// In en, this message translates to:
  /// **'Sajda Interval'**
  String get sajda_interval_tr;

  /// No description provided for @instructions_tr.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions_tr;

  /// No description provided for @important_tr.
  ///
  /// In en, this message translates to:
  /// **'Important!'**
  String get important_tr;

  /// No description provided for @unavailable_tr.
  ///
  /// In en, this message translates to:
  /// **'UNAVAILABLE'**
  String get unavailable_tr;

  /// No description provided for @new_tr.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get new_tr;

  /// No description provided for @feature_un_tr.
  ///
  /// In en, this message translates to:
  /// **'Feature unavailable'**
  String get feature_un_tr;

  /// No description provided for @mode_0_title_1_tr.
  ///
  /// In en, this message translates to:
  /// **'Position your\nDevice'**
  String get mode_0_title_1_tr;

  /// No description provided for @mode_0_title_2_tr.
  ///
  /// In en, this message translates to:
  /// **'Place your device\nbelow your neck'**
  String get mode_0_title_2_tr;

  /// No description provided for @mode_1_title_1_tr.
  ///
  /// In en, this message translates to:
  /// **'Turn off and place your device in front pocket'**
  String get mode_1_title_1_tr;

  /// No description provided for @mode_1_title_2_tr.
  ///
  /// In en, this message translates to:
  /// **'Press Power button to know the Rakaat'**
  String get mode_1_title_2_tr;

  /// No description provided for @end_tr.
  ///
  /// In en, this message translates to:
  /// **'END'**
  String get end_tr;

  /// No description provided for @go_tr.
  ///
  /// In en, this message translates to:
  /// **'GO'**
  String get go_tr;

  /// No description provided for @okay_tr.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okay_tr;

  /// No description provided for @mode_1_note_tr.
  ///
  /// In en, this message translates to:
  /// **'Transition into sajda swiftly and rise slowly when getting up.'**
  String get mode_1_note_tr;

  /// No description provided for @mode_1_step1_tr.
  ///
  /// In en, this message translates to:
  /// **'Select the desired number of rakaat for your prayer.'**
  String get mode_1_step1_tr;

  /// No description provided for @mode_1_step2_tr.
  ///
  /// In en, this message translates to:
  /// **'Turn off the device by pressing the power button and securely place it in your front pocket. Avoid minimizing the app or pushing it into the background as it will cease to function. You have a 5-second window to complete this step.'**
  String get mode_1_step2_tr;

  /// No description provided for @mode_1_step3_tr.
  ///
  /// In en, this message translates to:
  /// **'During prayer, if you wish to check the current rakat, simply press the power button without removing the device from your pocket. It will audibly announce the rakaat number.'**
  String get mode_1_step3_tr;

  /// No description provided for @mode_0_note_tr.
  ///
  /// In en, this message translates to:
  /// **'Avoid looking at the device throughout the prayer and focus on your prayer instead, as the screen may sometimes be distracting.'**
  String get mode_0_note_tr;

  /// No description provided for @mode_0_step1_tr.
  ///
  /// In en, this message translates to:
  /// **'Select the desired number of rakaat for your prayer.'**
  String get mode_0_step1_tr;

  /// No description provided for @mode_0_step2_tr.
  ///
  /// In en, this message translates to:
  /// **'Position the device on the floor or prayer mat directly below your sajda point, ensuring that it is facing forward.'**
  String get mode_0_step2_tr;

  /// No description provided for @mode_0_step3_tr.
  ///
  /// In en, this message translates to:
  /// **'While going into sajda, ensure that your neck covers the device so that it can detect your presence. You can adjust its position slightly upwards towards your chin or downwards towards your chest. It\'s recommended to try this beforehand to remember the correct position.'**
  String get mode_0_step3_tr;

  /// No description provided for @note_tr.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note_tr;

  /// No description provided for @step_tr.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get step_tr;

  /// No description provided for @retry_tr.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry_tr;

  /// No description provided for @no_proximity_sensor_tr.
  ///
  /// In en, this message translates to:
  /// **'No Proximity Sensor'**
  String get no_proximity_sensor_tr;

  /// No description provided for @msg_no_proximity_sensor_tr.
  ///
  /// In en, this message translates to:
  /// **'Unfortunately, your device doesn\'t support proximity sensor. This feature requires proximity sensor in order to work correctly.'**
  String get msg_no_proximity_sensor_tr;

  /// No description provided for @no_compass_sensor_tr.
  ///
  /// In en, this message translates to:
  /// **'No Compass Sensor'**
  String get no_compass_sensor_tr;

  /// No description provided for @msg_no_compass_sensor_tr.
  ///
  /// In en, this message translates to:
  /// **'Unfortunately, your device doesn\'t support compass sensor. This feature requires compass sensor in order to work correctly.'**
  String get msg_no_compass_sensor_tr;

  /// No description provided for @dont_show_again_tr.
  ///
  /// In en, this message translates to:
  /// **'Don\'t Show Again'**
  String get dont_show_again_tr;

  /// No description provided for @update_app_tr.
  ///
  /// In en, this message translates to:
  /// **'Update Required'**
  String get update_app_tr;

  /// No description provided for @msg_update_app_tr.
  ///
  /// In en, this message translates to:
  /// **'Please update the app to continue using it. Thank you!'**
  String get msg_update_app_tr;

  /// No description provided for @update_tr.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update_tr;

  /// No description provided for @skip_update_app_tr.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get skip_update_app_tr;

  /// No description provided for @keep_device_pockets.
  ///
  /// In en, this message translates to:
  /// **'Please place the device in your pocket'**
  String get keep_device_pockets;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @help_improve_tr.
  ///
  /// In en, this message translates to:
  /// **'Help Us Improve'**
  String get help_improve_tr;

  /// No description provided for @give_feedback_tr.
  ///
  /// In en, this message translates to:
  /// **'Give Feedback'**
  String get give_feedback_tr;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @color_shade_heading_tr.
  ///
  /// In en, this message translates to:
  /// **'Selected color and its shades'**
  String get color_shade_heading_tr;

  /// No description provided for @select_color_heading_tr.
  ///
  /// In en, this message translates to:
  /// **'Select Color'**
  String get select_color_heading_tr;

  /// No description provided for @background_color_tr.
  ///
  /// In en, this message translates to:
  /// **'Background Color'**
  String get background_color_tr;

  /// No description provided for @font_color_tr.
  ///
  /// In en, this message translates to:
  /// **'Font Color'**
  String get font_color_tr;

  /// No description provided for @app_permissible_note_tr.
  ///
  /// In en, this message translates to:
  /// **'If this app causes a distraction in salah then you should not use it. You can also consult with a local scholar/imam/da\'i regarding regarding the permissibility of this app.'**
  String get app_permissible_note_tr;

  /// No description provided for @close_tr.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close_tr;

  /// No description provided for @night_mode_tr.
  ///
  /// In en, this message translates to:
  /// **'Night mode'**
  String get night_mode_tr;

  /// No description provided for @test_sensor_tr.
  ///
  /// In en, this message translates to:
  /// **'Test Sensor'**
  String get test_sensor_tr;

  /// No description provided for @test_sensor_question_tr.
  ///
  /// In en, this message translates to:
  /// **'Cover/hover closely near the top of the screen. Do you see the bulb light up?'**
  String get test_sensor_question_tr;

  /// No description provided for @test_sensor_note_tr.
  ///
  /// In en, this message translates to:
  /// **' Some devices may not have the required sensors for full functionality. Try covering the top part of your device with your hand or hovering closely. If the bulb changes color, you\'re good to go! If not, we\'ll adjust the app to work for you.'**
  String get test_sensor_note_tr;

  /// No description provided for @i_accept_tr.
  ///
  /// In en, this message translates to:
  /// **'I Accept'**
  String get i_accept_tr;

  /// No description provided for @qibla_direction_tr.
  ///
  /// In en, this message translates to:
  /// **'Qibla Direction'**
  String get qibla_direction_tr;

  /// No description provided for @prayer_modes_tr.
  ///
  /// In en, this message translates to:
  /// **'Prayer Modes'**
  String get prayer_modes_tr;

  /// No description provided for @settings_tr.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_tr;

  /// No description provided for @no_tr.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no_tr;

  /// No description provided for @yes_tr.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes_tr;

  /// No description provided for @sabr_tr.
  ///
  /// In en, this message translates to:
  /// **'Sabr'**
  String get sabr_tr;

  /// No description provided for @manageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscription'**
  String get manageSubscription;

  /// No description provided for @cancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get cancelSubscription;

  /// No description provided for @cancelSubscriptionIOS.
  ///
  /// In en, this message translates to:
  /// **'You will be redirected to App Store to cancel your subscription. Your premium features will remain active until the end of your current billing cycle.'**
  String get cancelSubscriptionIOS;

  /// No description provided for @cancelSubscriptionAndroid.
  ///
  /// In en, this message translates to:
  /// **'You will be redirected to Google Play Store to cancel your subscription. Your premium features will remain active until the end of your current billing cycle.'**
  String get cancelSubscriptionAndroid;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @subscriptionManagementError.
  ///
  /// In en, this message translates to:
  /// **'Error: Unable to open subscription management page. Please manage your subscription through the app store directly.'**
  String get subscriptionManagementError;

  /// No description provided for @notAvailableForTestPurchases.
  ///
  /// In en, this message translates to:
  /// **'Not available for test purchases'**
  String get notAvailableForTestPurchases;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error occurred'**
  String get unknownError;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @premiumSubscription.
  ///
  /// In en, this message translates to:
  /// **'Premium Subscription'**
  String get premiumSubscription;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @annual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get annual;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @autoRenewing.
  ///
  /// In en, this message translates to:
  /// **'Auto-renewing'**
  String get autoRenewing;

  /// No description provided for @willNotRenew.
  ///
  /// In en, this message translates to:
  /// **'Will not renew'**
  String get willNotRenew;

  /// No description provided for @subscriptionDetails.
  ///
  /// In en, this message translates to:
  /// **'Subscription Details'**
  String get subscriptionDetails;

  /// No description provided for @lastPurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Last Purchase Date'**
  String get lastPurchaseDate;

  /// No description provided for @renewalDate.
  ///
  /// In en, this message translates to:
  /// **'Renewal Date'**
  String get renewalDate;

  /// No description provided for @daysRemaining.
  ///
  /// In en, this message translates to:
  /// **'Days Remaining'**
  String get daysRemaining;

  /// No description provided for @currentPlanPrice.
  ///
  /// In en, this message translates to:
  /// **'Current Plan Price'**
  String get currentPlanPrice;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @canceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled;

  /// No description provided for @accessUntilExpiry.
  ///
  /// In en, this message translates to:
  /// **'(access until expiry)'**
  String get accessUntilExpiry;

  /// No description provided for @noActiveSubscription.
  ///
  /// In en, this message translates to:
  /// **'No Active Subscription'**
  String get noActiveSubscription;

  /// No description provided for @upgradeSubscriptionMessage.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have an active subscription.\nUpgrade to premium for an ad-free experience and more features.'**
  String get upgradeSubscriptionMessage;

  /// No description provided for @getPremium.
  ///
  /// In en, this message translates to:
  /// **'Get Premium'**
  String get getPremium;

  /// No description provided for @testPurchaseDetected.
  ///
  /// In en, this message translates to:
  /// **'Test purchase detected. Some details may not be available.'**
  String get testPurchaseDetected;

  /// No description provided for @renewSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get renewSubscription;

  /// No description provided for @beta.
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get beta;

  /// No description provided for @go_premium.
  ///
  /// In en, this message translates to:
  /// **'Go Premium\nEnjoy Your App Without Ads'**
  String get go_premium;

  /// No description provided for @purchase_failed_tr.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed'**
  String get purchase_failed_tr;

  /// No description provided for @error_restoring_purchases_tr.
  ///
  /// In en, this message translates to:
  /// **'Error restoring purchases'**
  String get error_restoring_purchases_tr;

  /// No description provided for @no_purchases_found_tr.
  ///
  /// In en, this message translates to:
  /// **'No Purchases Found'**
  String get no_purchases_found_tr;

  /// No description provided for @no_purchases_found_message_tr.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any previous purchases linked to this account.'**
  String get no_purchases_found_message_tr;

  /// No description provided for @please_check_that_tr.
  ///
  /// In en, this message translates to:
  /// **'Please check that:'**
  String get please_check_that_tr;

  /// No description provided for @signed_in_correct_account_tr.
  ///
  /// In en, this message translates to:
  /// **'• You\'re signed in with the correct account'**
  String get signed_in_correct_account_tr;

  /// No description provided for @made_purchase_previously_tr.
  ///
  /// In en, this message translates to:
  /// **'• You\'ve made a purchase previously'**
  String get made_purchase_previously_tr;

  /// No description provided for @purchase_not_refunded_tr.
  ///
  /// In en, this message translates to:
  /// **'• Your purchase wasn\'t refunded'**
  String get purchase_not_refunded_tr;

  /// No description provided for @no_purchase_options_available_tr.
  ///
  /// In en, this message translates to:
  /// **'No purchase options available'**
  String get no_purchase_options_available_tr;

  /// No description provided for @select_plan_tr.
  ///
  /// In en, this message translates to:
  /// **'Select a Plan:'**
  String get select_plan_tr;

  /// No description provided for @restore_purchase_tr.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchase'**
  String get restore_purchase_tr;

  /// No description provided for @no_interruptions_tr.
  ///
  /// In en, this message translates to:
  /// **'No interruptions while using the app'**
  String get no_interruptions_tr;

  /// No description provided for @cleaner_interface_tr.
  ///
  /// In en, this message translates to:
  /// **'Cleaner interface without Ads'**
  String get cleaner_interface_tr;

  /// No description provided for @custom_themes_tr.
  ///
  /// In en, this message translates to:
  /// **'Custom Themes with Night mode'**
  String get custom_themes_tr;

  /// No description provided for @support_developers_tr.
  ///
  /// In en, this message translates to:
  /// **'Support the developers'**
  String get support_developers_tr;

  /// No description provided for @weekly_tr.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly_tr;

  /// No description provided for @lifetime_tr.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get lifetime_tr;

  /// No description provided for @save_percentage_tr.
  ///
  /// In en, this message translates to:
  /// **'SAVE 50%'**
  String get save_percentage_tr;

  /// No description provided for @limit_reached_title_tr.
  ///
  /// In en, this message translates to:
  /// **'Your free usage limit reached'**
  String get limit_reached_title_tr;

  /// No description provided for @watch_ad_option_tr.
  ///
  /// In en, this message translates to:
  /// **'Watch a 30-second ad to continue'**
  String get watch_ad_option_tr;

  /// No description provided for @subscribe_option_tr.
  ///
  /// In en, this message translates to:
  /// **'Subscribe for unlimited access'**
  String get subscribe_option_tr;

  /// No description provided for @continue_tr.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_tr;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'bn',
        'de',
        'en',
        'es',
        'fa',
        'fil',
        'fr',
        'hi',
        'id',
        'it',
        'ja',
        'ko',
        'ms',
        'nl',
        'pl',
        'pt',
        'ru',
        'th',
        'tr',
        'ur',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
