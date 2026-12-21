// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'AI Vision Assistant';

  @override
  String get appShortName => 'AI Vision';

  @override
  String get splashTagline => 'आपका माहौल, साफ़ आवाज़ में';

  @override
  String get splashStarting => 'AI Vision Assistant शुरू हो रहा है';

  @override
  String get onbTitle1 => 'अपने माहौल को समझें';

  @override
  String get onbBody1 =>
      'फ़ोन को सामने की ओर रखें। फ़ोन पर चलने वाला AI कैमरे में दिखने वाली रोज़मर्रा की चीज़ों के बारे में बताता है, जैसे लोग, गाड़ियाँ, कुर्सियाँ और मेज़।';

  @override
  String get onbTitle2 => 'रुकावटों का पहले से पता चले';

  @override
  String get onbBody2 =>
      'रास्ते की चीज़ें पहले बताई जाती हैं, दिशा के साथ: बाएँ, सामने या दाएँ। ऐप कभी ऐसी दूरी नहीं बताता जो वह माप न सके।';

  @override
  String get onbNote2 => 'यह एक मददगार टूल है। अपनी सफ़ेद छड़ी, गाइड डॉग और मोबिलिटी ट्रेनिंग का इस्तेमाल जारी रखें।';

  @override
  String get onbTitle3 => 'अपनी भाषा में बात करें';

  @override
  String get onbBody3 =>
      'हिंदी, अंग्रेज़ी, उर्दू या स्पेनिश में पूछें: “मेरे सामने क्या है?” जवाब सिर्फ़ उसी पर होता है जो कैमरे ने अभी देखा हो।';

  @override
  String get onbTitle4 => 'प्राइवेसी सबसे पहले';

  @override
  String get onbBody4 =>
      'कैमरा और माइक सिर्फ़ तब चालू होते हैं जब आप उन्हें शुरू करें। तस्वीरें आपके फ़ोन पर ही प्रोसेस होती हैं और कभी अपलोड नहीं होतीं।';

  @override
  String get onbNote4 => 'कैमरा और माइक की अनुमति हम सिर्फ़ तब माँगेंगे जब आप पहली बार वे फ़ीचर इस्तेमाल करेंगे।';

  @override
  String get onbSkip => 'छोड़ें';

  @override
  String get onbSkipLabel => 'परिचय छोड़ें';

  @override
  String get onbNext => 'आगे';

  @override
  String get onbGetStarted => 'शुरू करें';

  @override
  String onbPageOf(int page, int total) {
    return 'पेज $page / $total';
  }

  @override
  String get greetingMorning => 'सुप्रभात';

  @override
  String get greetingAfternoon => 'नमस्कार';

  @override
  String get greetingEvening => 'शुभ संध्या';

  @override
  String get homeSubtitle => 'नमस्ते। जब आप तैयार हों, हम तैयार हैं।';

  @override
  String get homeBackgroundStopped =>
      'आपकी प्राइवेसी के लिए, ऐप से बाहर जाने पर डिटेक्शन बंद हो गया। ज़रूरत हो तो फिर से शुरू करें।';

  @override
  String get dismiss => 'बंद करें';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get sectionStatus => 'स्थिति';

  @override
  String get sectionQuickActions => 'तुरंत काम';

  @override
  String get statusCamera => 'कैमरा';

  @override
  String get statusOn => 'चालू';

  @override
  String get statusOff => 'बंद';

  @override
  String get statusPaused => 'रुका हुआ';

  @override
  String get statusStarting => 'शुरू हो रहा है';

  @override
  String get cameraCaptionOn => 'आपके आसपास देख रहा है';

  @override
  String get cameraCaptionPaused => 'कैमरा खुला है, जाँच रुकी है';

  @override
  String get cameraCaptionStarting => 'कैमरा खुल रहा है';

  @override
  String get cameraCaptionOff => 'सिर्फ़ डिटेक्शन शुरू करने पर चालू होता है';

  @override
  String get smartDetection => 'स्मार्ट डिटेक्शन';

  @override
  String get smartCaptionOn => 'सिर्फ़ ज़रूरी बदलाव बताए जाते हैं';

  @override
  String get smartCaptionOff => 'पहचानी गई हर चीज़ बताई जाती है';

  @override
  String get voiceLanguage => 'आवाज़ की भाषा';

  @override
  String get voiceCaption => 'अलर्ट और जवाब';

  @override
  String voiceNotInstalled(String language) {
    return '$language आवाज़ इंस्टॉल नहीं';
  }

  @override
  String get battery => 'बैटरी';

  @override
  String get batteryAdaptive => 'अपने आप';

  @override
  String get batteryIdle => 'खाली';

  @override
  String get batteryCaptionAdaptive => 'जाँच की रफ़्तार आपके फ़ोन के हिसाब से बदलती है';

  @override
  String get batteryCaptionIdle => 'बैकग्राउंड में कुछ नहीं चल रहा';

  @override
  String get voiceAssistant => 'वॉइस असिस्टेंट';

  @override
  String get voiceAssistantSubtitle => 'अपने माहौल के बारे में पूछें';

  @override
  String get detectionResults => 'डिटेक्शन के नतीजे';

  @override
  String get noAlertsYet => 'अभी कोई अलर्ट नहीं';

  @override
  String recentAlertsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हाल के अलर्ट',
      one: '1 हाल का अलर्ट',
    );
    return '$_temp0';
  }

  @override
  String get helpSafety => 'मदद और सुरक्षा';

  @override
  String get helpSafetySubtitle => 'ऐप कैसे इस्तेमाल करें और इसकी सीमाएँ';

  @override
  String get settingsSubtitle => 'भाषा, आवाज़, अलर्ट और प्राइवेसी';

  @override
  String get safetyTitle => 'एक मददगार टूल, विकल्प नहीं';

  @override
  String get safetyBody => 'अपनी सफ़ेद छड़ी, गाइड डॉग और मोबिलिटी ट्रेनिंग का इस्तेमाल जारी रखें।';

  @override
  String get safetyLink => 'सुरक्षा गाइड पढ़ें';

  @override
  String get safetyLabel =>
      'सुरक्षा: यह एक मददगार टूल है। अपनी सफ़ेद छड़ी या गाइड डॉग इस्तेमाल करते रहें। सुरक्षा गाइड खोलता है।';

  @override
  String get liveDetection => 'लाइव डिटेक्शन';

  @override
  String get heroBody => 'सुनें आपके आसपास क्या है: चीज़ें, वे किस तरफ़ हैं, और रास्ते की संभावित रुकावटें।';

  @override
  String get heroReady => 'तैयार · बिना इंटरनेट चलता है';

  @override
  String get heroDetecting => 'देख रहा है';

  @override
  String get heroStarting => 'शुरू हो रहा है…';

  @override
  String get heroNeedsAttention => 'ध्यान दें';

  @override
  String detectionStatusLabel(String status) {
    return 'डिटेक्शन की स्थिति: $status';
  }

  @override
  String get startDetection => 'डिटेक्शन शुरू करें';

  @override
  String get stopDetection => 'डिटेक्शन बंद करें';

  @override
  String get openCameraView => 'कैमरा स्क्रीन खोलें';

  @override
  String get heroPrivacy => 'आपके फ़ोन पर चलता है। कैमरे की तस्वीरें कभी अपलोड नहीं होतीं।';

  @override
  String get camBack => 'होम पर वापस। डिटेक्शन चलता रहेगा।';

  @override
  String camStatus(String status) {
    return 'स्थिति: $status';
  }

  @override
  String get camNotRunning => 'नहीं चल रहा';

  @override
  String get camStopped => 'बंद';

  @override
  String camVoice(String language) {
    return 'आवाज़: $language';
  }

  @override
  String get camPreview => 'कैमरे का दृश्य';

  @override
  String get camStartingLabel => 'कैमरा शुरू हो रहा है';

  @override
  String get camStartingText => 'कैमरा शुरू हो रहा है…';

  @override
  String get camCouldNotStart => 'डिटेक्शन शुरू नहीं हो सका';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get tryAgain => 'फिर से कोशिश करें';

  @override
  String get backToHome => 'होम पर वापस';

  @override
  String get lastAlert => 'आख़िरी अलर्ट';

  @override
  String get allResults => 'सभी नतीजे';

  @override
  String get camListening => 'कैमरा देख रहा है…';

  @override
  String get camNothing => 'अभी कुछ पहचाना नहीं गया';

  @override
  String get pause => 'रोकें';

  @override
  String get resume => 'जारी रखें';

  @override
  String get ask => 'पूछें';

  @override
  String get stop => 'बंद';

  @override
  String hazardAlert(String text) {
    return 'ख़तरे का अलर्ट: $text';
  }

  @override
  String chipLabel(String label, String direction, int percent) {
    return '$label, $direction, $percent प्रतिशत भरोसा';
  }

  @override
  String get problemCameraDenied =>
      'चीज़ें पहचानने के लिए कैमरे की अनुमति चाहिए। अनुमति देने के लिए डिटेक्शन शुरू करें दबाएँ।';

  @override
  String get problemCameraBlocked => 'इस ऐप के लिए कैमरा बंद है। अनुमति देने के लिए सेटिंग्स खोलें।';

  @override
  String get problemCameraRestricted => 'इस डिवाइस पर कैमरे का इस्तेमाल सीमित है।';

  @override
  String get problemNoCamera => 'इस डिवाइस पर कोई इस्तेमाल करने लायक कैमरा नहीं मिला।';

  @override
  String get problemModelMissing => 'फ़ोन पर AI मॉडल इंस्टॉल नहीं है, इसलिए डिटेक्शन नहीं चल सकता।';

  @override
  String get problemDetectionFailed => 'AI मॉडल बार-बार फ़ेल हुआ, इसलिए डिटेक्शन बंद हो गया।';

  @override
  String get dirLeft => 'बाएँ';

  @override
  String get dirAhead => 'सामने';

  @override
  String get dirRight => 'दाएँ';

  @override
  String get catVehicle => 'गाड़ी';

  @override
  String get catPerson => 'व्यक्ति';

  @override
  String get catAnimal => 'जानवर';

  @override
  String get catObstacle => 'रुकावट';

  @override
  String get catTraffic => 'ट्रैफ़िक कंट्रोल';

  @override
  String get catObject => 'चीज़';

  @override
  String get levelHigh => 'ज़्यादा ज़रूरी';

  @override
  String get levelCaution => 'सावधानी';

  @override
  String get levelInfo => 'जानकारी';

  @override
  String get distanceNotMeasured =>
      'दूरी: नहीं मापी गई। कोई प्रमाणित डेप्थ सेंसर या मॉडल इंस्टॉल नहीं है, इसलिए दूरी कभी अंदाज़े से नहीं बताई जाती।';

  @override
  String get inViewNow => 'अभी नज़र में';

  @override
  String get recentAlerts => 'हाल के अलर्ट';

  @override
  String get noAlertsBody => 'डिटेक्शन चलने के दौरान अलर्ट यहाँ दिखते हैं। ये सिर्फ़ ऐप बंद होने तक रखे जाते हैं।';

  @override
  String get now => 'अभी';

  @override
  String secondsAgo(int n) {
    return '$n सेकंड पहले';
  }

  @override
  String minutesAgo(int n) {
    return '$n मिनट पहले';
  }

  @override
  String hoursAgo(int n) {
    return '$n घंटे पहले';
  }

  @override
  String confidence(int percent) {
    return '$percent% भरोसा';
  }

  @override
  String get detectionOn => 'डिटेक्शन चालू';

  @override
  String get detectionOff => 'डिटेक्शन बंद';

  @override
  String get tapToSpeak => 'बोलने के लिए दबाएँ';

  @override
  String get listeningCancel => 'सुन रहा है… रद्द करने के लिए दबाएँ';

  @override
  String get thinking => 'सोच रहा है…';

  @override
  String get speaking => 'बोल रहा है…';

  @override
  String get cancelListening => 'सुनना रद्द करें';

  @override
  String get speakCommand => 'कमांड बोलें';

  @override
  String get speakHint => 'जैसे पूछें, मेरे सामने क्या है';

  @override
  String get youSaid => 'आपने कहा';

  @override
  String get answer => 'जवाब';

  @override
  String get stopSpeaking => 'बोलना बंद करें';

  @override
  String get repeatAlert => 'अलर्ट दोहराएँ';

  @override
  String get trySaying => 'ऐसे कहकर देखें';

  @override
  String get runCommand => 'यह कमांड चलाएँ';

  @override
  String get assistantFooter =>
      'जवाब सिर्फ़ उसी पर होते हैं जो कैमरे ने पिछले कुछ सेकंड में देखा। वॉइस कमांड फ़ोन की अपनी स्पीच रिकग्निशन इस्तेमाल करते हैं, जो कुछ फ़ोन पर आवाज़ ऑनलाइन प्रोसेस कर सकती है।';

  @override
  String get micBlocked => 'इस ऐप के लिए माइक बंद है। अनुमति देने के लिए सेटिंग्स खोलें।';

  @override
  String get micNeeded => 'वॉइस कमांड के लिए माइक की अनुमति चाहिए।';

  @override
  String get listenUnavailable => 'इस फ़ोन पर स्पीच रिकग्निशन उपलब्ध नहीं है।';

  @override
  String get listenNoSpeech => 'मुझे कुछ सुनाई नहीं दिया।';

  @override
  String get listenNoMatch => 'मैं समझ नहीं पाया। फिर से कोशिश करें।';

  @override
  String get listenNetwork => 'इस फ़ोन पर स्पीच रिकग्निशन के लिए इंटरनेट चाहिए।';

  @override
  String get listenFailed => 'स्पीच रिकग्निशन फ़ेल हो गई। फिर से कोशिश करें।';

  @override
  String listenFallback(String requested, String used) {
    return 'इस फ़ोन पर $requested स्पीच रिकग्निशन उपलब्ध नहीं, इसलिए मैंने $used में सुना।';
  }

  @override
  String voiceFallbackWarning(String requested, String used) {
    return 'इस फ़ोन पर $requested आवाज़ इंस्टॉल नहीं है, इसलिए अलर्ट $used में हैं। आप फ़ोन की टेक्स्ट-टू-स्पीच सेटिंग्स में $requested आवाज़ जोड़ सकते हैं।';
  }

  @override
  String get sectionVoice => 'आवाज़';

  @override
  String get announcementLanguage => 'अलर्ट की भाषा';

  @override
  String get announcementLanguageCaption => 'बोले गए अलर्ट, जवाब और वॉइस कमांड के लिए।';

  @override
  String get speakingSpeed => 'बोलने की रफ़्तार';

  @override
  String get speedSlow => 'धीमी';

  @override
  String get speedNormal => 'सामान्य';

  @override
  String get speedFast => 'तेज़';

  @override
  String get voiceVolume => 'आवाज़ का वॉल्यूम';

  @override
  String get testVoice => 'आवाज़ आज़माएँ';

  @override
  String get sectionAlerts => 'अलर्ट';

  @override
  String get smartDetectionCaption => 'सिर्फ़ चलने के लिए ज़रूरी चीज़ें बताएँ, और सिर्फ़ जब कुछ बदले।';

  @override
  String get frequency => 'अलर्ट कितनी बार';

  @override
  String get frequencyCaption => 'एक ही चीज़ कितनी जल्दी दोबारा बताई जा सकती है।';

  @override
  String get freqLow => 'कम';

  @override
  String get freqNormal => 'सामान्य';

  @override
  String get freqHigh => 'ज़्यादा';

  @override
  String get sensitivity => 'अलर्ट संवेदनशीलता';

  @override
  String get sensitivityCaption =>
      'ज़्यादा संवेदनशीलता पर कम पक्की चीज़ें भी बताई जाती हैं, गलतियाँ भी ज़्यादा होती हैं।';

  @override
  String get sensLow => 'कम';

  @override
  String get sensNormal => 'सामान्य';

  @override
  String get sensHigh => 'ज़्यादा';

  @override
  String get sectionFeedback => 'फ़ीडबैक';

  @override
  String get haptics => 'वाइब्रेशन';

  @override
  String get hapticsCaption => 'बटन, शुरू और बंद पर हल्का वाइब्रेशन, और ज़रूरी अलर्ट पर तेज़।';

  @override
  String get sounds => 'साउंड इफ़ेक्ट';

  @override
  String get soundsCaption => 'डिटेक्शन शुरू, बंद या रोकने पर छोटी सी क्लिक।';

  @override
  String get sectionAppearance => 'दिखावट';

  @override
  String get theme => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get sectionLanguage => 'भाषा';

  @override
  String get appLanguage => 'ऐप की भाषा';

  @override
  String get appLanguageCaption => 'ऐप की स्क्रीनों की भाषा।';

  @override
  String get langSystem => 'फ़ोन';

  @override
  String get sectionPrivacy => 'प्राइवेसी';

  @override
  String get privacyFrames => 'कैमरे की तस्वीरें इसी फ़ोन पर प्रोसेस होती हैं। कोई तस्वीर अपलोड नहीं होती।';

  @override
  String get privacyMic =>
      'माइक सिर्फ़ वॉइस कमांड देते समय इस्तेमाल होता है। आवाज़ को फ़ोन का अपना रिकग्नाइज़र (Apple या Google) टेक्स्ट में बदलता है, जो कुछ फ़ोन पर ऑनलाइन काम करता है।';

  @override
  String get privacyNoAccount => 'न अकाउंट, न ट्रैकिंग, न विज्ञापन। सेटिंग्स सिर्फ़ इसी डिवाइस पर सेव हैं।';

  @override
  String get privacyPermissions => 'कैमरा और माइक की अनुमति कभी भी फ़ोन की सेटिंग्स में बदली जा सकती है।';

  @override
  String get sectionAbout => 'जानकारी';

  @override
  String get modelTitle => 'फ़ोन पर चलने वाला AI मॉडल';

  @override
  String modelBody(String name, String license) {
    return '$name, $license। बिना इंटरनेट 80 तरह की रोज़मर्रा की चीज़ें पहचानता है, जैसे लोग, गाड़ियाँ, कुर्सियाँ, मेज़ और जानवर। सीढ़ियाँ, गड्ढे, दरवाज़े, दीवारें और दूरी अभी शामिल नहीं।';
  }

  @override
  String aboutVersion(String version) {
    return 'AI Vision Assistant $version। एक मददगार टूल जो सफ़ेद छड़ी, गाइड डॉग या ओरिएंटेशन और मोबिलिटी ट्रेनिंग की जगह नहीं लेता।';
  }

  @override
  String get helpNoticeTitle => 'ज़रूरी सुरक्षा सूचना';

  @override
  String get helpNoticeBody =>
      'AI Vision Assistant एक मददगार टूल है। यह सफ़ेद छड़ी, गाइड डॉग या ओरिएंटेशन और मोबिलिटी ट्रेनिंग का विकल्प नहीं है। यह चीज़ें छोड़ सकता है, गलत पहचान सकता है या देर से जवाब दे सकता है। हमेशा अपनी मुख्य मोबिलिटी मदद पर भरोसा करें।';

  @override
  String get helpUseTitle => 'ऐप कैसे इस्तेमाल करें';

  @override
  String get helpUse1 => 'फ़ोन को सीने की ऊँचाई पर सीधा पकड़ें, पीछे का कैमरा सामने की ओर हो।';

  @override
  String get helpUse2 => 'धीरे चलें ताकि कैमरे को दृश्य समझने का समय मिले।';

  @override
  String get helpUse3 => 'शोर वाली जगहों पर हेडफ़ोन इस्तेमाल करें ताकि अलर्ट साफ़ सुनाई दें।';

  @override
  String get helpStartTitle => 'डिटेक्शन शुरू और बंद करना';

  @override
  String get helpStart1 => 'होम स्क्रीन पर बड़ा “डिटेक्शन शुरू करें” बटन दबाएँ। यह अभिवादन के बाद पहला बटन है।';

  @override
  String get helpStart2 =>
      'कैमरा सिर्फ़ डिटेक्शन शुरू करने पर चालू होता है, और बंद करने या ऐप से बाहर जाने पर बंद हो जाता है।';

  @override
  String get helpStart3 => '“रोकें” कैमरा खुला रखता है पर जाँचना और बोलना रोक देता है। “बंद” कैमरा बंद कर देता है।';

  @override
  String get helpVoiceTitle => 'वॉइस कमांड';

  @override
  String get helpVoice1 => 'वॉइस असिस्टेंट खोलकर माइक दबाएँ, या कैमरा स्क्रीन पर “पूछें” दबाएँ।';

  @override
  String get helpVoice2 =>
      'जैसे कहें: “मेरे सामने क्या है?”, “क्या रास्ता साफ़ है?”, “मेरे बाईं तरफ़ क्या है?”, “आसपास बताओ”।';

  @override
  String get helpVoice3 => '“चुप” और “दोबारा बताओ” कभी भी काम करते हैं।';

  @override
  String get helpVoice4 => 'कमांड उसी भाषा में काम करते हैं जो आपने सेटिंग्स में अलर्ट के लिए चुनी है।';

  @override
  String get helpCanTitle => 'ऐप क्या पहचान सकता है';

  @override
  String get helpCan1 =>
      '80 तरह की रोज़मर्रा की चीज़ें, जैसे लोग, कारें, बसें, साइकिलें, मोटरसाइकिलें, कुत्ते, कुर्सियाँ, बेंच, मेज़, ट्रैफ़िक सिग्नल और स्टॉप के निशान।';

  @override
  String get helpCan2 => 'चीज़ किस तरफ़ है: बाएँ, सामने या दाएँ।';

  @override
  String get helpCantTitle => 'इस वर्ज़न में शामिल नहीं';

  @override
  String get helpCant1 => 'सीढ़ियाँ, गड्ढे, दरवाज़े और दीवारें: इनके लिए अलग प्रमाणित मॉडल चाहिए जो इंस्टॉल नहीं हैं।';

  @override
  String get helpCant2 => 'ज़्यादातर ट्रैफ़िक निशान: सिर्फ़ स्टॉप का निशान और ट्रैफ़िक सिग्नल पहचाने जाते हैं।';

  @override
  String get helpCant3 => 'दूरी: ऐप कभी दूरी का अंदाज़ा नहीं लगाता। यह कभी नहीं कहेगा कि रास्ता पूरी तरह साफ़ है।';

  @override
  String get helpLimitsTitle => 'ज्ञात सीमाएँ';

  @override
  String get helpLimits1 => 'कम रोशनी, चमक, बारिश और तेज़ हलचल से सटीकता कम होती है।';

  @override
  String get helpLimits2 =>
      'बोली जाने वाली भाषाएँ फ़ोन पर इंस्टॉल आवाज़ों पर निर्भर हैं। आवाज़ न हो तो ऐप बता देता है और अंग्रेज़ी इस्तेमाल करता है।';

  @override
  String get helpPrivacyTitle => 'प्राइवेसी';

  @override
  String get helpPrivacy1 => 'कैमरे की तस्वीरें आपके फ़ोन पर प्रोसेस होती हैं और कभी अपलोड नहीं होतीं।';

  @override
  String get helpPrivacy2 => 'माइक सिर्फ़ वॉइस कमांड देते समय इस्तेमाल होता है।';

  @override
  String get helpPrivacy3 => 'न अकाउंट, न ट्रैकिंग, न विज्ञापन।';
}
