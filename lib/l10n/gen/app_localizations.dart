import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('es'), Locale('hi'), Locale('ur')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Vision Assistant'**
  String get appTitle;

  /// No description provided for @appShortName.
  ///
  /// In en, this message translates to:
  /// **'AI Vision'**
  String get appShortName;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Your surroundings, spoken clearly'**
  String get splashTagline;

  /// No description provided for @splashStarting.
  ///
  /// In en, this message translates to:
  /// **'AI Vision Assistant is starting'**
  String get splashStarting;

  /// No description provided for @onbTitle1.
  ///
  /// In en, this message translates to:
  /// **'Understand your surroundings'**
  String get onbTitle1;

  /// No description provided for @onbBody1.
  ///
  /// In en, this message translates to:
  /// **'Point your phone ahead. On-device AI tells you about everyday objects the camera sees, such as people, vehicles, chairs and tables.'**
  String get onbBody1;

  /// No description provided for @onbTitle2.
  ///
  /// In en, this message translates to:
  /// **'Hear about obstacles early'**
  String get onbTitle2;

  /// No description provided for @onbBody2.
  ///
  /// In en, this message translates to:
  /// **'Objects in your path are announced first, with their direction: left, ahead or right. The app never guesses a distance it cannot measure.'**
  String get onbBody2;

  /// No description provided for @onbNote2.
  ///
  /// In en, this message translates to:
  /// **'An assistive tool. Keep using your white cane, guide dog and mobility training.'**
  String get onbNote2;

  /// No description provided for @onbTitle3.
  ///
  /// In en, this message translates to:
  /// **'Talk in your language'**
  String get onbTitle3;

  /// No description provided for @onbBody3.
  ///
  /// In en, this message translates to:
  /// **'Ask “What is in front of me?” in English, Urdu, Hindi or Spanish. Answers come only from what the camera has recently seen.'**
  String get onbBody3;

  /// No description provided for @onbTitle4.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get onbTitle4;

  /// No description provided for @onbBody4.
  ///
  /// In en, this message translates to:
  /// **'The camera and microphone turn on only when you start them. Frames are processed on your phone and are never uploaded.'**
  String get onbBody4;

  /// No description provided for @onbNote4.
  ///
  /// In en, this message translates to:
  /// **'We will ask for camera and microphone permission only when you first use those features.'**
  String get onbNote4;

  /// No description provided for @onbSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onbSkip;

  /// No description provided for @onbSkipLabel.
  ///
  /// In en, this message translates to:
  /// **'Skip introduction'**
  String get onbSkipLabel;

  /// No description provided for @onbNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onbNext;

  /// No description provided for @onbGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onbGetStarted;

  /// No description provided for @onbPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String onbPageOf(int page, int total);

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Assalam-o-Alaikum. Ready when you are.'**
  String get homeSubtitle;

  /// No description provided for @homeBackgroundStopped.
  ///
  /// In en, this message translates to:
  /// **'Detection stopped when you left the app, to protect your privacy. Start it again when you need it.'**
  String get homeBackgroundStopped;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @sectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get sectionStatus;

  /// No description provided for @sectionQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get sectionQuickActions;

  /// No description provided for @statusCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get statusCamera;

  /// No description provided for @statusOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get statusOn;

  /// No description provided for @statusOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get statusOff;

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @statusStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get statusStarting;

  /// No description provided for @cameraCaptionOn.
  ///
  /// In en, this message translates to:
  /// **'Detecting around you'**
  String get cameraCaptionOn;

  /// No description provided for @cameraCaptionPaused.
  ///
  /// In en, this message translates to:
  /// **'Camera open, not analysing'**
  String get cameraCaptionPaused;

  /// No description provided for @cameraCaptionStarting.
  ///
  /// In en, this message translates to:
  /// **'Opening the camera'**
  String get cameraCaptionStarting;

  /// No description provided for @cameraCaptionOff.
  ///
  /// In en, this message translates to:
  /// **'Turns on only when you start detection'**
  String get cameraCaptionOff;

  /// No description provided for @smartDetection.
  ///
  /// In en, this message translates to:
  /// **'Smart Detection'**
  String get smartDetection;

  /// No description provided for @smartCaptionOn.
  ///
  /// In en, this message translates to:
  /// **'Only important changes are announced'**
  String get smartCaptionOn;

  /// No description provided for @smartCaptionOff.
  ///
  /// In en, this message translates to:
  /// **'All recognised objects are announced'**
  String get smartCaptionOff;

  /// No description provided for @voiceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Voice language'**
  String get voiceLanguage;

  /// No description provided for @voiceCaption.
  ///
  /// In en, this message translates to:
  /// **'Announcements and answers'**
  String get voiceCaption;

  /// No description provided for @voiceNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'{language} voice not installed'**
  String voiceNotInstalled(String language);

  /// No description provided for @battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get battery;

  /// No description provided for @batteryAdaptive.
  ///
  /// In en, this message translates to:
  /// **'Adaptive'**
  String get batteryAdaptive;

  /// No description provided for @batteryIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get batteryIdle;

  /// No description provided for @batteryCaptionAdaptive.
  ///
  /// In en, this message translates to:
  /// **'Analysis rate adjusts to your phone'**
  String get batteryCaptionAdaptive;

  /// No description provided for @batteryCaptionIdle.
  ///
  /// In en, this message translates to:
  /// **'Nothing running in the background'**
  String get batteryCaptionIdle;

  /// No description provided for @voiceAssistant.
  ///
  /// In en, this message translates to:
  /// **'Voice Assistant'**
  String get voiceAssistant;

  /// No description provided for @voiceAssistantSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask about your surroundings'**
  String get voiceAssistantSubtitle;

  /// No description provided for @detectionResults.
  ///
  /// In en, this message translates to:
  /// **'Detection results'**
  String get detectionResults;

  /// No description provided for @noAlertsYet.
  ///
  /// In en, this message translates to:
  /// **'No alerts yet'**
  String get noAlertsYet;

  /// No description provided for @recentAlertsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recent alert} other{{count} recent alerts}}'**
  String recentAlertsCount(int count);

  /// No description provided for @helpSafety.
  ///
  /// In en, this message translates to:
  /// **'Help & Safety'**
  String get helpSafety;

  /// No description provided for @helpSafetySubtitle.
  ///
  /// In en, this message translates to:
  /// **'How to use the app and its limits'**
  String get helpSafetySubtitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Language, voice, alerts and privacy'**
  String get settingsSubtitle;

  /// No description provided for @safetyTitle.
  ///
  /// In en, this message translates to:
  /// **'An assistive tool, not a replacement'**
  String get safetyTitle;

  /// No description provided for @safetyBody.
  ///
  /// In en, this message translates to:
  /// **'Keep using your white cane, guide dog and mobility training.'**
  String get safetyBody;

  /// No description provided for @safetyLink.
  ///
  /// In en, this message translates to:
  /// **'Read the safety guide'**
  String get safetyLink;

  /// No description provided for @safetyLabel.
  ///
  /// In en, this message translates to:
  /// **'Safety: this is an assistive tool. Keep using your white cane or guide dog. Opens the safety guide.'**
  String get safetyLabel;

  /// No description provided for @liveDetection.
  ///
  /// In en, this message translates to:
  /// **'Live Detection'**
  String get liveDetection;

  /// No description provided for @heroBody.
  ///
  /// In en, this message translates to:
  /// **'Hear what is around you: objects, which side they are on, and possible obstacles in your path.'**
  String get heroBody;

  /// No description provided for @heroReady.
  ///
  /// In en, this message translates to:
  /// **'Ready · works offline'**
  String get heroReady;

  /// No description provided for @heroDetecting.
  ///
  /// In en, this message translates to:
  /// **'Detecting'**
  String get heroDetecting;

  /// No description provided for @heroStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get heroStarting;

  /// No description provided for @heroNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get heroNeedsAttention;

  /// No description provided for @detectionStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Detection status: {status}'**
  String detectionStatusLabel(String status);

  /// No description provided for @startDetection.
  ///
  /// In en, this message translates to:
  /// **'Start Detection'**
  String get startDetection;

  /// No description provided for @stopDetection.
  ///
  /// In en, this message translates to:
  /// **'Stop Detection'**
  String get stopDetection;

  /// No description provided for @openCameraView.
  ///
  /// In en, this message translates to:
  /// **'Open camera view'**
  String get openCameraView;

  /// No description provided for @heroPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Runs on your phone. Camera frames are never uploaded.'**
  String get heroPrivacy;

  /// No description provided for @camBack.
  ///
  /// In en, this message translates to:
  /// **'Back to home. Detection keeps running.'**
  String get camBack;

  /// No description provided for @camStatus.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String camStatus(String status);

  /// No description provided for @camNotRunning.
  ///
  /// In en, this message translates to:
  /// **'Not running'**
  String get camNotRunning;

  /// No description provided for @camStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get camStopped;

  /// No description provided for @camVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice: {language}'**
  String camVoice(String language);

  /// No description provided for @camPreview.
  ///
  /// In en, this message translates to:
  /// **'Camera preview'**
  String get camPreview;

  /// No description provided for @camStartingLabel.
  ///
  /// In en, this message translates to:
  /// **'Starting the camera'**
  String get camStartingLabel;

  /// No description provided for @camStartingText.
  ///
  /// In en, this message translates to:
  /// **'Starting camera…'**
  String get camStartingText;

  /// No description provided for @camCouldNotStart.
  ///
  /// In en, this message translates to:
  /// **'Detection could not start'**
  String get camCouldNotStart;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @lastAlert.
  ///
  /// In en, this message translates to:
  /// **'Last alert'**
  String get lastAlert;

  /// No description provided for @allResults.
  ///
  /// In en, this message translates to:
  /// **'All results'**
  String get allResults;

  /// No description provided for @camListening.
  ///
  /// In en, this message translates to:
  /// **'Watching the camera…'**
  String get camListening;

  /// No description provided for @camNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing recognised right now'**
  String get camNothing;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @ask.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get ask;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @hazardAlert.
  ///
  /// In en, this message translates to:
  /// **'Hazard alert: {text}'**
  String hazardAlert(String text);

  /// No description provided for @chipLabel.
  ///
  /// In en, this message translates to:
  /// **'{label}, {direction}, {percent} percent confidence'**
  String chipLabel(String label, String direction, int percent);

  /// No description provided for @problemCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is needed to detect objects. Tap Start Detection to allow it.'**
  String get problemCameraDenied;

  /// No description provided for @problemCameraBlocked.
  ///
  /// In en, this message translates to:
  /// **'Camera access is turned off for this app. Open Settings to allow the camera.'**
  String get problemCameraBlocked;

  /// No description provided for @problemCameraRestricted.
  ///
  /// In en, this message translates to:
  /// **'Camera access is restricted on this device.'**
  String get problemCameraRestricted;

  /// No description provided for @problemNoCamera.
  ///
  /// In en, this message translates to:
  /// **'No usable camera was found on this device.'**
  String get problemNoCamera;

  /// No description provided for @problemModelMissing.
  ///
  /// In en, this message translates to:
  /// **'The on-device AI model is not installed, so detection cannot run.'**
  String get problemModelMissing;

  /// No description provided for @problemDetectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Detection stopped because the AI model failed repeatedly.'**
  String get problemDetectionFailed;

  /// No description provided for @dirLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get dirLeft;

  /// No description provided for @dirAhead.
  ///
  /// In en, this message translates to:
  /// **'Ahead'**
  String get dirAhead;

  /// No description provided for @dirRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get dirRight;

  /// No description provided for @catVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get catVehicle;

  /// No description provided for @catPerson.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get catPerson;

  /// No description provided for @catAnimal.
  ///
  /// In en, this message translates to:
  /// **'Animal'**
  String get catAnimal;

  /// No description provided for @catObstacle.
  ///
  /// In en, this message translates to:
  /// **'Obstacle'**
  String get catObstacle;

  /// No description provided for @catTraffic.
  ///
  /// In en, this message translates to:
  /// **'Traffic control'**
  String get catTraffic;

  /// No description provided for @catObject.
  ///
  /// In en, this message translates to:
  /// **'Object'**
  String get catObject;

  /// No description provided for @levelHigh.
  ///
  /// In en, this message translates to:
  /// **'High priority'**
  String get levelHigh;

  /// No description provided for @levelCaution.
  ///
  /// In en, this message translates to:
  /// **'Caution'**
  String get levelCaution;

  /// No description provided for @levelInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get levelInfo;

  /// No description provided for @distanceNotMeasured.
  ///
  /// In en, this message translates to:
  /// **'Distance: not measured. No validated depth sensor or depth model is installed, so distance is never estimated.'**
  String get distanceNotMeasured;

  /// No description provided for @inViewNow.
  ///
  /// In en, this message translates to:
  /// **'In view now'**
  String get inViewNow;

  /// No description provided for @recentAlerts.
  ///
  /// In en, this message translates to:
  /// **'Recent alerts'**
  String get recentAlerts;

  /// No description provided for @noAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'Alerts appear here while detection is running. They are kept only until you close the app.'**
  String get noAlertsBody;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get now;

  /// No description provided for @secondsAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}s ago'**
  String secondsAgo(int n);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String minutesAgo(int n);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String hoursAgo(int n);

  /// No description provided for @confidence.
  ///
  /// In en, this message translates to:
  /// **'{percent}% confidence'**
  String confidence(int percent);

  /// No description provided for @detectionOn.
  ///
  /// In en, this message translates to:
  /// **'Detection on'**
  String get detectionOn;

  /// No description provided for @detectionOff.
  ///
  /// In en, this message translates to:
  /// **'Detection off'**
  String get detectionOff;

  /// No description provided for @tapToSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap to speak'**
  String get tapToSpeak;

  /// No description provided for @listeningCancel.
  ///
  /// In en, this message translates to:
  /// **'Listening… tap to cancel'**
  String get listeningCancel;

  /// No description provided for @thinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get thinking;

  /// No description provided for @speaking.
  ///
  /// In en, this message translates to:
  /// **'Speaking…'**
  String get speaking;

  /// No description provided for @cancelListening.
  ///
  /// In en, this message translates to:
  /// **'Cancel listening'**
  String get cancelListening;

  /// No description provided for @speakCommand.
  ///
  /// In en, this message translates to:
  /// **'Speak a command'**
  String get speakCommand;

  /// No description provided for @speakHint.
  ///
  /// In en, this message translates to:
  /// **'Ask, for example, what is in front of me'**
  String get speakHint;

  /// No description provided for @youSaid.
  ///
  /// In en, this message translates to:
  /// **'You said'**
  String get youSaid;

  /// No description provided for @answer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get answer;

  /// No description provided for @stopSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Stop speaking'**
  String get stopSpeaking;

  /// No description provided for @repeatAlert.
  ///
  /// In en, this message translates to:
  /// **'Repeat alert'**
  String get repeatAlert;

  /// No description provided for @trySaying.
  ///
  /// In en, this message translates to:
  /// **'Try saying'**
  String get trySaying;

  /// No description provided for @runCommand.
  ///
  /// In en, this message translates to:
  /// **'Run this command'**
  String get runCommand;

  /// No description provided for @assistantFooter.
  ///
  /// In en, this message translates to:
  /// **'Answers are based only on what the camera saw in the last few seconds. Voice commands use your phone\'s built-in speech recognition, which on some phones may process audio online.'**
  String get assistantFooter;

  /// No description provided for @micBlocked.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is turned off for this app. Open Settings to allow it.'**
  String get micBlocked;

  /// No description provided for @micNeeded.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is needed for voice commands.'**
  String get micNeeded;

  /// No description provided for @listenUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is not available on this phone.'**
  String get listenUnavailable;

  /// No description provided for @listenNoSpeech.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t hear anything.'**
  String get listenNoSpeech;

  /// No description provided for @listenNoMatch.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t catch that. Please try again.'**
  String get listenNoMatch;

  /// No description provided for @listenNetwork.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition needs a network connection on this phone.'**
  String get listenNetwork;

  /// No description provided for @listenFailed.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition failed. Please try again.'**
  String get listenFailed;

  /// No description provided for @listenFallback.
  ///
  /// In en, this message translates to:
  /// **'{requested} speech recognition is not available on this phone, so I listened in {used}.'**
  String listenFallback(String requested, String used);

  /// No description provided for @voiceFallbackWarning.
  ///
  /// In en, this message translates to:
  /// **'{requested} voice is not installed on this phone, so announcements are in {used}. You can add a {requested} voice in your phone\'s text-to-speech settings.'**
  String voiceFallbackWarning(String requested, String used);

  /// No description provided for @sectionVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get sectionVoice;

  /// No description provided for @announcementLanguage.
  ///
  /// In en, this message translates to:
  /// **'Announcement language'**
  String get announcementLanguage;

  /// No description provided for @announcementLanguageCaption.
  ///
  /// In en, this message translates to:
  /// **'Used for spoken alerts, answers and voice commands.'**
  String get announcementLanguageCaption;

  /// No description provided for @speakingSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speaking speed'**
  String get speakingSpeed;

  /// No description provided for @speedSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get speedSlow;

  /// No description provided for @speedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get speedNormal;

  /// No description provided for @speedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get speedFast;

  /// No description provided for @voiceVolume.
  ///
  /// In en, this message translates to:
  /// **'Voice volume'**
  String get voiceVolume;

  /// No description provided for @testVoice.
  ///
  /// In en, this message translates to:
  /// **'Test voice'**
  String get testVoice;

  /// No description provided for @sectionAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get sectionAlerts;

  /// No description provided for @smartDetectionCaption.
  ///
  /// In en, this message translates to:
  /// **'Announce only objects that matter for walking, and only when something changes.'**
  String get smartDetectionCaption;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Announcement frequency'**
  String get frequency;

  /// No description provided for @frequencyCaption.
  ///
  /// In en, this message translates to:
  /// **'How soon the same object may be announced again.'**
  String get frequencyCaption;

  /// No description provided for @freqLow.
  ///
  /// In en, this message translates to:
  /// **'Less often'**
  String get freqLow;

  /// No description provided for @freqNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get freqNormal;

  /// No description provided for @freqHigh.
  ///
  /// In en, this message translates to:
  /// **'More often'**
  String get freqHigh;

  /// No description provided for @sensitivity.
  ///
  /// In en, this message translates to:
  /// **'Alert sensitivity'**
  String get sensitivity;

  /// No description provided for @sensitivityCaption.
  ///
  /// In en, this message translates to:
  /// **'Higher sensitivity announces less certain detections too, with more mistakes.'**
  String get sensitivityCaption;

  /// No description provided for @sensLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get sensLow;

  /// No description provided for @sensNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get sensNormal;

  /// No description provided for @sensHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get sensHigh;

  /// No description provided for @sectionFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get sectionFeedback;

  /// No description provided for @haptics.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get haptics;

  /// No description provided for @hapticsCaption.
  ///
  /// In en, this message translates to:
  /// **'Vibration for buttons, start and stop, and a strong pulse for urgent alerts.'**
  String get hapticsCaption;

  /// No description provided for @sounds.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get sounds;

  /// No description provided for @soundsCaption.
  ///
  /// In en, this message translates to:
  /// **'A short click when detection starts, stops or pauses.'**
  String get soundsCaption;

  /// No description provided for @sectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get sectionAppearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @sectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get sectionLanguage;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @appLanguageCaption.
  ///
  /// In en, this message translates to:
  /// **'Language of the app\'s screens.'**
  String get appLanguageCaption;

  /// No description provided for @langSystem.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get langSystem;

  /// No description provided for @sectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get sectionPrivacy;

  /// No description provided for @privacyFrames.
  ///
  /// In en, this message translates to:
  /// **'Camera frames are processed on this phone. No images are uploaded.'**
  String get privacyFrames;

  /// No description provided for @privacyMic.
  ///
  /// In en, this message translates to:
  /// **'The microphone is used only while you give a voice command. Speech is turned into text by your phone\'s built-in recogniser (Apple or Google), which on some phones works online.'**
  String get privacyMic;

  /// No description provided for @privacyNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account, no tracking, no ads. Settings are stored only on this device.'**
  String get privacyNoAccount;

  /// No description provided for @privacyPermissions.
  ///
  /// In en, this message translates to:
  /// **'Camera and microphone access can be changed at any time in your phone\'s Settings app.'**
  String get privacyPermissions;

  /// No description provided for @sectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get sectionAbout;

  /// No description provided for @modelTitle.
  ///
  /// In en, this message translates to:
  /// **'On-device AI model'**
  String get modelTitle;

  /// No description provided for @modelBody.
  ///
  /// In en, this message translates to:
  /// **'{name}, {license}. Recognises 80 everyday object types offline, including people, vehicles, chairs, tables and animals. Stairs, potholes, doors, walls and distance are not supported yet.'**
  String modelBody(String name, String license);

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'AI Vision Assistant {version}. An assistive tool that does not replace a white cane, guide dog or orientation and mobility training.'**
  String aboutVersion(String version);

  /// No description provided for @helpNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Important safety notice'**
  String get helpNoticeTitle;

  /// No description provided for @helpNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'AI Vision Assistant is an assistive tool. It is NOT a replacement for a white cane, a guide dog, or orientation and mobility training. It can miss objects, misidentify them, or be slow to respond. Always rely on your primary mobility aids.'**
  String get helpNoticeBody;

  /// No description provided for @helpUseTitle.
  ///
  /// In en, this message translates to:
  /// **'How to use the app'**
  String get helpUseTitle;

  /// No description provided for @helpUse1.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone upright at chest height with the back camera facing forward.'**
  String get helpUse1;

  /// No description provided for @helpUse2.
  ///
  /// In en, this message translates to:
  /// **'Move slowly so the camera has time to understand the scene.'**
  String get helpUse2;

  /// No description provided for @helpUse3.
  ///
  /// In en, this message translates to:
  /// **'Use headphones in noisy places so you can hear alerts clearly.'**
  String get helpUse3;

  /// No description provided for @helpStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Starting and stopping detection'**
  String get helpStartTitle;

  /// No description provided for @helpStart1.
  ///
  /// In en, this message translates to:
  /// **'Tap the large Start Detection button on the home screen. It is the first button after the greeting.'**
  String get helpStart1;

  /// No description provided for @helpStart2.
  ///
  /// In en, this message translates to:
  /// **'The camera turns on only after you start detection, and turns off when you stop it or leave the app.'**
  String get helpStart2;

  /// No description provided for @helpStart3.
  ///
  /// In en, this message translates to:
  /// **'Pause keeps the camera open but stops analysing and speaking. Stop turns the camera off.'**
  String get helpStart3;

  /// No description provided for @helpVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice commands'**
  String get helpVoiceTitle;

  /// No description provided for @helpVoice1.
  ///
  /// In en, this message translates to:
  /// **'Open the Voice Assistant and tap the microphone, or tap Ask on the camera screen.'**
  String get helpVoice1;

  /// No description provided for @helpVoice2.
  ///
  /// In en, this message translates to:
  /// **'Say, for example: “What is in front of me?”, “Is the path clear?”, “What is on my left?”, “Describe my surroundings”.'**
  String get helpVoice2;

  /// No description provided for @helpVoice3.
  ///
  /// In en, this message translates to:
  /// **'“Stop speaking” and “Repeat last alert” work at any time.'**
  String get helpVoice3;

  /// No description provided for @helpVoice4.
  ///
  /// In en, this message translates to:
  /// **'Commands work in the announcement language you choose in Settings.'**
  String get helpVoice4;

  /// No description provided for @helpCanTitle.
  ///
  /// In en, this message translates to:
  /// **'What the app can recognise'**
  String get helpCanTitle;

  /// No description provided for @helpCan1.
  ///
  /// In en, this message translates to:
  /// **'80 everyday object types, including people, cars, buses, bicycles, motorcycles, dogs, chairs, benches, tables, traffic lights and stop signs.'**
  String get helpCan1;

  /// No description provided for @helpCan2.
  ///
  /// In en, this message translates to:
  /// **'Which side an object is on: left, ahead or right.'**
  String get helpCan2;

  /// No description provided for @helpCantTitle.
  ///
  /// In en, this message translates to:
  /// **'Not supported in this version'**
  String get helpCantTitle;

  /// No description provided for @helpCant1.
  ///
  /// In en, this message translates to:
  /// **'Stairs and steps, potholes, doors and walls: these need dedicated, validated models that are not installed.'**
  String get helpCant1;

  /// No description provided for @helpCant2.
  ///
  /// In en, this message translates to:
  /// **'Most traffic signs: only stop signs and traffic lights are recognised.'**
  String get helpCant2;

  /// No description provided for @helpCant3.
  ///
  /// In en, this message translates to:
  /// **'Distance: the app never estimates distance. It will never say a path is completely clear.'**
  String get helpCant3;

  /// No description provided for @helpLimitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Known limitations'**
  String get helpLimitsTitle;

  /// No description provided for @helpLimits1.
  ///
  /// In en, this message translates to:
  /// **'Low light, glare, rain and fast movement reduce accuracy.'**
  String get helpLimits1;

  /// No description provided for @helpLimits2.
  ///
  /// In en, this message translates to:
  /// **'Spoken languages depend on the voices installed on your phone. If a voice is missing, the app tells you and uses English.'**
  String get helpLimits2;

  /// No description provided for @helpPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get helpPrivacyTitle;

  /// No description provided for @helpPrivacy1.
  ///
  /// In en, this message translates to:
  /// **'Camera frames are processed on your phone and are never uploaded.'**
  String get helpPrivacy1;

  /// No description provided for @helpPrivacy2.
  ///
  /// In en, this message translates to:
  /// **'The microphone is used only while you are giving a voice command.'**
  String get helpPrivacy2;

  /// No description provided for @helpPrivacy3.
  ///
  /// In en, this message translates to:
  /// **'There is no account, no tracking and no advertising.'**
  String get helpPrivacy3;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es', 'hi', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'hi':
      return AppLocalizationsHi();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
