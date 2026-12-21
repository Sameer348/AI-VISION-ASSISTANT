// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AI Vision Assistant';

  @override
  String get appShortName => 'AI Vision';

  @override
  String get splashTagline => 'Your surroundings, spoken clearly';

  @override
  String get splashStarting => 'AI Vision Assistant is starting';

  @override
  String get onbTitle1 => 'Understand your surroundings';

  @override
  String get onbBody1 =>
      'Point your phone ahead. On-device AI tells you about everyday objects the camera sees, such as people, vehicles, chairs and tables.';

  @override
  String get onbTitle2 => 'Hear about obstacles early';

  @override
  String get onbBody2 =>
      'Objects in your path are announced first, with their direction: left, ahead or right. The app never guesses a distance it cannot measure.';

  @override
  String get onbNote2 => 'An assistive tool. Keep using your white cane, guide dog and mobility training.';

  @override
  String get onbTitle3 => 'Talk in your language';

  @override
  String get onbBody3 =>
      'Ask “What is in front of me?” in English, Urdu, Hindi or Spanish. Answers come only from what the camera has recently seen.';

  @override
  String get onbTitle4 => 'Private by design';

  @override
  String get onbBody4 =>
      'The camera and microphone turn on only when you start them. Frames are processed on your phone and are never uploaded.';

  @override
  String get onbNote4 => 'We will ask for camera and microphone permission only when you first use those features.';

  @override
  String get onbSkip => 'Skip';

  @override
  String get onbSkipLabel => 'Skip introduction';

  @override
  String get onbNext => 'Next';

  @override
  String get onbGetStarted => 'Get Started';

  @override
  String onbPageOf(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get homeSubtitle => 'Assalam-o-Alaikum. Ready when you are.';

  @override
  String get homeBackgroundStopped =>
      'Detection stopped when you left the app, to protect your privacy. Start it again when you need it.';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get settings => 'Settings';

  @override
  String get sectionStatus => 'Status';

  @override
  String get sectionQuickActions => 'Quick actions';

  @override
  String get statusCamera => 'Camera';

  @override
  String get statusOn => 'On';

  @override
  String get statusOff => 'Off';

  @override
  String get statusPaused => 'Paused';

  @override
  String get statusStarting => 'Starting';

  @override
  String get cameraCaptionOn => 'Detecting around you';

  @override
  String get cameraCaptionPaused => 'Camera open, not analysing';

  @override
  String get cameraCaptionStarting => 'Opening the camera';

  @override
  String get cameraCaptionOff => 'Turns on only when you start detection';

  @override
  String get smartDetection => 'Smart Detection';

  @override
  String get smartCaptionOn => 'Only important changes are announced';

  @override
  String get smartCaptionOff => 'All recognised objects are announced';

  @override
  String get voiceLanguage => 'Voice language';

  @override
  String get voiceCaption => 'Announcements and answers';

  @override
  String voiceNotInstalled(String language) {
    return '$language voice not installed';
  }

  @override
  String get battery => 'Battery';

  @override
  String get batteryAdaptive => 'Adaptive';

  @override
  String get batteryIdle => 'Idle';

  @override
  String get batteryCaptionAdaptive => 'Analysis rate adjusts to your phone';

  @override
  String get batteryCaptionIdle => 'Nothing running in the background';

  @override
  String get voiceAssistant => 'Voice Assistant';

  @override
  String get voiceAssistantSubtitle => 'Ask about your surroundings';

  @override
  String get detectionResults => 'Detection results';

  @override
  String get noAlertsYet => 'No alerts yet';

  @override
  String recentAlertsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recent alerts',
      one: '1 recent alert',
    );
    return '$_temp0';
  }

  @override
  String get helpSafety => 'Help & Safety';

  @override
  String get helpSafetySubtitle => 'How to use the app and its limits';

  @override
  String get settingsSubtitle => 'Language, voice, alerts and privacy';

  @override
  String get safetyTitle => 'An assistive tool, not a replacement';

  @override
  String get safetyBody => 'Keep using your white cane, guide dog and mobility training.';

  @override
  String get safetyLink => 'Read the safety guide';

  @override
  String get safetyLabel =>
      'Safety: this is an assistive tool. Keep using your white cane or guide dog. Opens the safety guide.';

  @override
  String get liveDetection => 'Live Detection';

  @override
  String get heroBody =>
      'Hear what is around you: objects, which side they are on, and possible obstacles in your path.';

  @override
  String get heroReady => 'Ready · works offline';

  @override
  String get heroDetecting => 'Detecting';

  @override
  String get heroStarting => 'Starting…';

  @override
  String get heroNeedsAttention => 'Needs attention';

  @override
  String detectionStatusLabel(String status) {
    return 'Detection status: $status';
  }

  @override
  String get startDetection => 'Start Detection';

  @override
  String get stopDetection => 'Stop Detection';

  @override
  String get openCameraView => 'Open camera view';

  @override
  String get heroPrivacy => 'Runs on your phone. Camera frames are never uploaded.';

  @override
  String get camBack => 'Back to home. Detection keeps running.';

  @override
  String camStatus(String status) {
    return 'Status: $status';
  }

  @override
  String get camNotRunning => 'Not running';

  @override
  String get camStopped => 'Stopped';

  @override
  String camVoice(String language) {
    return 'Voice: $language';
  }

  @override
  String get camPreview => 'Camera preview';

  @override
  String get camStartingLabel => 'Starting the camera';

  @override
  String get camStartingText => 'Starting camera…';

  @override
  String get camCouldNotStart => 'Detection could not start';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get tryAgain => 'Try again';

  @override
  String get backToHome => 'Back to home';

  @override
  String get lastAlert => 'Last alert';

  @override
  String get allResults => 'All results';

  @override
  String get camListening => 'Watching the camera…';

  @override
  String get camNothing => 'Nothing recognised right now';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get ask => 'Ask';

  @override
  String get stop => 'Stop';

  @override
  String hazardAlert(String text) {
    return 'Hazard alert: $text';
  }

  @override
  String chipLabel(String label, String direction, int percent) {
    return '$label, $direction, $percent percent confidence';
  }

  @override
  String get problemCameraDenied => 'Camera permission is needed to detect objects. Tap Start Detection to allow it.';

  @override
  String get problemCameraBlocked => 'Camera access is turned off for this app. Open Settings to allow the camera.';

  @override
  String get problemCameraRestricted => 'Camera access is restricted on this device.';

  @override
  String get problemNoCamera => 'No usable camera was found on this device.';

  @override
  String get problemModelMissing => 'The on-device AI model is not installed, so detection cannot run.';

  @override
  String get problemDetectionFailed => 'Detection stopped because the AI model failed repeatedly.';

  @override
  String get dirLeft => 'Left';

  @override
  String get dirAhead => 'Ahead';

  @override
  String get dirRight => 'Right';

  @override
  String get catVehicle => 'Vehicle';

  @override
  String get catPerson => 'Person';

  @override
  String get catAnimal => 'Animal';

  @override
  String get catObstacle => 'Obstacle';

  @override
  String get catTraffic => 'Traffic control';

  @override
  String get catObject => 'Object';

  @override
  String get levelHigh => 'High priority';

  @override
  String get levelCaution => 'Caution';

  @override
  String get levelInfo => 'Info';

  @override
  String get distanceNotMeasured =>
      'Distance: not measured. No validated depth sensor or depth model is installed, so distance is never estimated.';

  @override
  String get inViewNow => 'In view now';

  @override
  String get recentAlerts => 'Recent alerts';

  @override
  String get noAlertsBody =>
      'Alerts appear here while detection is running. They are kept only until you close the app.';

  @override
  String get now => 'now';

  @override
  String secondsAgo(int n) {
    return '${n}s ago';
  }

  @override
  String minutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String hoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String confidence(int percent) {
    return '$percent% confidence';
  }

  @override
  String get detectionOn => 'Detection on';

  @override
  String get detectionOff => 'Detection off';

  @override
  String get tapToSpeak => 'Tap to speak';

  @override
  String get listeningCancel => 'Listening… tap to cancel';

  @override
  String get thinking => 'Thinking…';

  @override
  String get speaking => 'Speaking…';

  @override
  String get cancelListening => 'Cancel listening';

  @override
  String get speakCommand => 'Speak a command';

  @override
  String get speakHint => 'Ask, for example, what is in front of me';

  @override
  String get youSaid => 'You said';

  @override
  String get answer => 'Answer';

  @override
  String get stopSpeaking => 'Stop speaking';

  @override
  String get repeatAlert => 'Repeat alert';

  @override
  String get trySaying => 'Try saying';

  @override
  String get runCommand => 'Run this command';

  @override
  String get assistantFooter =>
      'Answers are based only on what the camera saw in the last few seconds. Voice commands use your phone\'s built-in speech recognition, which on some phones may process audio online.';

  @override
  String get micBlocked => 'Microphone access is turned off for this app. Open Settings to allow it.';

  @override
  String get micNeeded => 'Microphone permission is needed for voice commands.';

  @override
  String get listenUnavailable => 'Speech recognition is not available on this phone.';

  @override
  String get listenNoSpeech => 'I didn\'t hear anything.';

  @override
  String get listenNoMatch => 'I didn\'t catch that. Please try again.';

  @override
  String get listenNetwork => 'Speech recognition needs a network connection on this phone.';

  @override
  String get listenFailed => 'Speech recognition failed. Please try again.';

  @override
  String listenFallback(String requested, String used) {
    return '$requested speech recognition is not available on this phone, so I listened in $used.';
  }

  @override
  String voiceFallbackWarning(String requested, String used) {
    return '$requested voice is not installed on this phone, so announcements are in $used. You can add a $requested voice in your phone\'s text-to-speech settings.';
  }

  @override
  String get sectionVoice => 'Voice';

  @override
  String get announcementLanguage => 'Announcement language';

  @override
  String get announcementLanguageCaption => 'Used for spoken alerts, answers and voice commands.';

  @override
  String get speakingSpeed => 'Speaking speed';

  @override
  String get speedSlow => 'Slow';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Fast';

  @override
  String get voiceVolume => 'Voice volume';

  @override
  String get testVoice => 'Test voice';

  @override
  String get sectionAlerts => 'Alerts';

  @override
  String get smartDetectionCaption => 'Announce only objects that matter for walking, and only when something changes.';

  @override
  String get frequency => 'Announcement frequency';

  @override
  String get frequencyCaption => 'How soon the same object may be announced again.';

  @override
  String get freqLow => 'Less often';

  @override
  String get freqNormal => 'Normal';

  @override
  String get freqHigh => 'More often';

  @override
  String get sensitivity => 'Alert sensitivity';

  @override
  String get sensitivityCaption => 'Higher sensitivity announces less certain detections too, with more mistakes.';

  @override
  String get sensLow => 'Low';

  @override
  String get sensNormal => 'Normal';

  @override
  String get sensHigh => 'High';

  @override
  String get sectionFeedback => 'Feedback';

  @override
  String get haptics => 'Haptic feedback';

  @override
  String get hapticsCaption => 'Vibration for buttons, start and stop, and a strong pulse for urgent alerts.';

  @override
  String get sounds => 'Sound effects';

  @override
  String get soundsCaption => 'A short click when detection starts, stops or pauses.';

  @override
  String get sectionAppearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get sectionLanguage => 'Language';

  @override
  String get appLanguage => 'App language';

  @override
  String get appLanguageCaption => 'Language of the app\'s screens.';

  @override
  String get langSystem => 'Phone';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get privacyFrames => 'Camera frames are processed on this phone. No images are uploaded.';

  @override
  String get privacyMic =>
      'The microphone is used only while you give a voice command. Speech is turned into text by your phone\'s built-in recogniser (Apple or Google), which on some phones works online.';

  @override
  String get privacyNoAccount => 'No account, no tracking, no ads. Settings are stored only on this device.';

  @override
  String get privacyPermissions =>
      'Camera and microphone access can be changed at any time in your phone\'s Settings app.';

  @override
  String get sectionAbout => 'About';

  @override
  String get modelTitle => 'On-device AI model';

  @override
  String modelBody(String name, String license) {
    return '$name, $license. Recognises 80 everyday object types offline, including people, vehicles, chairs, tables and animals. Stairs, potholes, doors, walls and distance are not supported yet.';
  }

  @override
  String aboutVersion(String version) {
    return 'AI Vision Assistant $version. An assistive tool that does not replace a white cane, guide dog or orientation and mobility training.';
  }

  @override
  String get helpNoticeTitle => 'Important safety notice';

  @override
  String get helpNoticeBody =>
      'AI Vision Assistant is an assistive tool. It is NOT a replacement for a white cane, a guide dog, or orientation and mobility training. It can miss objects, misidentify them, or be slow to respond. Always rely on your primary mobility aids.';

  @override
  String get helpUseTitle => 'How to use the app';

  @override
  String get helpUse1 => 'Hold the phone upright at chest height with the back camera facing forward.';

  @override
  String get helpUse2 => 'Move slowly so the camera has time to understand the scene.';

  @override
  String get helpUse3 => 'Use headphones in noisy places so you can hear alerts clearly.';

  @override
  String get helpStartTitle => 'Starting and stopping detection';

  @override
  String get helpStart1 =>
      'Tap the large Start Detection button on the home screen. It is the first button after the greeting.';

  @override
  String get helpStart2 =>
      'The camera turns on only after you start detection, and turns off when you stop it or leave the app.';

  @override
  String get helpStart3 => 'Pause keeps the camera open but stops analysing and speaking. Stop turns the camera off.';

  @override
  String get helpVoiceTitle => 'Voice commands';

  @override
  String get helpVoice1 => 'Open the Voice Assistant and tap the microphone, or tap Ask on the camera screen.';

  @override
  String get helpVoice2 =>
      'Say, for example: “What is in front of me?”, “Is the path clear?”, “What is on my left?”, “Describe my surroundings”.';

  @override
  String get helpVoice3 => '“Stop speaking” and “Repeat last alert” work at any time.';

  @override
  String get helpVoice4 => 'Commands work in the announcement language you choose in Settings.';

  @override
  String get helpCanTitle => 'What the app can recognise';

  @override
  String get helpCan1 =>
      '80 everyday object types, including people, cars, buses, bicycles, motorcycles, dogs, chairs, benches, tables, traffic lights and stop signs.';

  @override
  String get helpCan2 => 'Which side an object is on: left, ahead or right.';

  @override
  String get helpCantTitle => 'Not supported in this version';

  @override
  String get helpCant1 =>
      'Stairs and steps, potholes, doors and walls: these need dedicated, validated models that are not installed.';

  @override
  String get helpCant2 => 'Most traffic signs: only stop signs and traffic lights are recognised.';

  @override
  String get helpCant3 => 'Distance: the app never estimates distance. It will never say a path is completely clear.';

  @override
  String get helpLimitsTitle => 'Known limitations';

  @override
  String get helpLimits1 => 'Low light, glare, rain and fast movement reduce accuracy.';

  @override
  String get helpLimits2 =>
      'Spoken languages depend on the voices installed on your phone. If a voice is missing, the app tells you and uses English.';

  @override
  String get helpPrivacyTitle => 'Privacy';

  @override
  String get helpPrivacy1 => 'Camera frames are processed on your phone and are never uploaded.';

  @override
  String get helpPrivacy2 => 'The microphone is used only while you are giving a voice command.';

  @override
  String get helpPrivacy3 => 'There is no account, no tracking and no advertising.';
}
