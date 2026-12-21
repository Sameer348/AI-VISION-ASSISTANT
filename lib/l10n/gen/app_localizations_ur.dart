// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'AI Vision Assistant';

  @override
  String get appShortName => 'AI Vision';

  @override
  String get splashTagline => 'آپ کا ماحول، صاف آواز میں';

  @override
  String get splashStarting => 'AI Vision Assistant شروع ہو رہا ہے';

  @override
  String get onbTitle1 => 'اپنے ماحول کو سمجھیں';

  @override
  String get onbBody1 =>
      'فون کو سامنے کی طرف رکھیں۔ فون پر چلنے والی AI کیمرے میں نظر آنے والی روزمرہ چیزوں کے بارے میں بتاتی ہے، جیسے لوگ، گاڑیاں، کرسیاں اور میزیں۔';

  @override
  String get onbTitle2 => 'رکاوٹوں کا پہلے سے پتا چلے';

  @override
  String get onbBody2 =>
      'راستے کی چیزیں پہلے بتائی جاتی ہیں، سمت کے ساتھ: بائیں، سامنے یا دائیں۔ ایپ کبھی ایسا فاصلہ نہیں بتاتی جو وہ ناپ نہ سکے۔';

  @override
  String get onbNote2 => 'یہ ایک مددگار ٹول ہے۔ اپنی سفید چھڑی، گائیڈ ڈاگ اور موبلٹی ٹریننگ کا استعمال جاری رکھیں۔';

  @override
  String get onbTitle3 => 'اپنی زبان میں بات کریں';

  @override
  String get onbBody3 =>
      'اردو، انگریزی، ہندی یا ہسپانوی میں پوچھیں: \"میرے سامنے کیا ہے؟\" جواب صرف اس پر ہوتا ہے جو کیمرے نے ابھی دیکھا ہو۔';

  @override
  String get onbTitle4 => 'پرائیویسی سب سے پہلے';

  @override
  String get onbBody4 =>
      'کیمرہ اور مائیک صرف تب چلتے ہیں جب آپ انہیں شروع کریں۔ تصاویر آپ کے فون پر ہی پروسیس ہوتی ہیں اور کبھی اپلوڈ نہیں ہوتیں۔';

  @override
  String get onbNote4 => 'کیمرہ اور مائیک کی اجازت ہم صرف تب مانگیں گے جب آپ پہلی بار وہ فیچر استعمال کریں گے۔';

  @override
  String get onbSkip => 'چھوڑیں';

  @override
  String get onbSkipLabel => 'تعارف چھوڑیں';

  @override
  String get onbNext => 'آگے';

  @override
  String get onbGetStarted => 'شروع کریں';

  @override
  String onbPageOf(int page, int total) {
    return 'صفحہ $page از $total';
  }

  @override
  String get greetingMorning => 'صبح بخیر';

  @override
  String get greetingAfternoon => 'سہ پہر بخیر';

  @override
  String get greetingEvening => 'شام بخیر';

  @override
  String get homeSubtitle => 'السلام علیکم۔ جب آپ تیار ہوں، ہم تیار ہیں۔';

  @override
  String get homeBackgroundStopped =>
      'آپ کی پرائیویسی کے لیے، ایپ سے باہر جانے پر ڈیٹیکشن بند ہو گئی۔ ضرورت ہو تو دوبارہ شروع کریں۔';

  @override
  String get dismiss => 'بند کریں';

  @override
  String get settings => 'سیٹنگز';

  @override
  String get sectionStatus => 'صورتحال';

  @override
  String get sectionQuickActions => 'فوری کام';

  @override
  String get statusCamera => 'کیمرہ';

  @override
  String get statusOn => 'آن';

  @override
  String get statusOff => 'بند';

  @override
  String get statusPaused => 'رکا ہوا';

  @override
  String get statusStarting => 'شروع ہو رہا ہے';

  @override
  String get cameraCaptionOn => 'آپ کے آس پاس دیکھ رہا ہے';

  @override
  String get cameraCaptionPaused => 'کیمرہ کھلا ہے، جانچ رکی ہوئی ہے';

  @override
  String get cameraCaptionStarting => 'کیمرہ کھل رہا ہے';

  @override
  String get cameraCaptionOff => 'صرف ڈیٹیکشن شروع کرنے پر آن ہوتا ہے';

  @override
  String get smartDetection => 'اسمارٹ ڈیٹیکشن';

  @override
  String get smartCaptionOn => 'صرف اہم تبدیلیاں بتائی جاتی ہیں';

  @override
  String get smartCaptionOff => 'پہچانی گئی ہر چیز بتائی جاتی ہے';

  @override
  String get voiceLanguage => 'آواز کی زبان';

  @override
  String get voiceCaption => 'الرٹ اور جوابات';

  @override
  String voiceNotInstalled(String language) {
    return '$language آواز انسٹال نہیں';
  }

  @override
  String get battery => 'بیٹری';

  @override
  String get batteryAdaptive => 'خودکار';

  @override
  String get batteryIdle => 'فارغ';

  @override
  String get batteryCaptionAdaptive => 'جانچ کی رفتار آپ کے فون کے مطابق بدلتی ہے';

  @override
  String get batteryCaptionIdle => 'پس منظر میں کچھ نہیں چل رہا';

  @override
  String get voiceAssistant => 'وائس اسسٹنٹ';

  @override
  String get voiceAssistantSubtitle => 'اپنے ماحول کے بارے میں پوچھیں';

  @override
  String get detectionResults => 'ڈیٹیکشن کے نتائج';

  @override
  String get noAlertsYet => 'ابھی کوئی الرٹ نہیں';

  @override
  String recentAlertsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count حالیہ الرٹ', one: '1 حالیہ الرٹ');
    return '$_temp0';
  }

  @override
  String get helpSafety => 'مدد اور حفاظت';

  @override
  String get helpSafetySubtitle => 'ایپ کیسے استعمال کریں اور اس کی حدود';

  @override
  String get settingsSubtitle => 'زبان، آواز، الرٹ اور پرائیویسی';

  @override
  String get safetyTitle => 'ایک مددگار ٹول، متبادل نہیں';

  @override
  String get safetyBody => 'اپنی سفید چھڑی، گائیڈ ڈاگ اور موبلٹی ٹریننگ کا استعمال جاری رکھیں۔';

  @override
  String get safetyLink => 'حفاظتی گائیڈ پڑھیں';

  @override
  String get safetyLabel =>
      'حفاظت: یہ ایک مددگار ٹول ہے۔ اپنی سفید چھڑی یا گائیڈ ڈاگ استعمال کرتے رہیں۔ حفاظتی گائیڈ کھولتا ہے۔';

  @override
  String get liveDetection => 'لائیو ڈیٹیکشن';

  @override
  String get heroBody => 'سنیں آپ کے آس پاس کیا ہے: چیزیں، وہ کس طرف ہیں، اور راستے کی ممکنہ رکاوٹیں۔';

  @override
  String get heroReady => 'تیار · بغیر انٹرنیٹ چلتی ہے';

  @override
  String get heroDetecting => 'دیکھ رہا ہے';

  @override
  String get heroStarting => 'شروع ہو رہا ہے…';

  @override
  String get heroNeedsAttention => 'توجہ درکار ہے';

  @override
  String detectionStatusLabel(String status) {
    return 'ڈیٹیکشن کی صورتحال: $status';
  }

  @override
  String get startDetection => 'ڈیٹیکشن شروع کریں';

  @override
  String get stopDetection => 'ڈیٹیکشن بند کریں';

  @override
  String get openCameraView => 'کیمرہ اسکرین کھولیں';

  @override
  String get heroPrivacy => 'آپ کے فون پر چلتی ہے۔ کیمرے کی تصاویر کبھی اپلوڈ نہیں ہوتیں۔';

  @override
  String get camBack => 'ہوم پر واپس۔ ڈیٹیکشن چلتی رہے گی۔';

  @override
  String camStatus(String status) {
    return 'صورتحال: $status';
  }

  @override
  String get camNotRunning => 'نہیں چل رہی';

  @override
  String get camStopped => 'بند';

  @override
  String camVoice(String language) {
    return 'آواز: $language';
  }

  @override
  String get camPreview => 'کیمرے کا منظر';

  @override
  String get camStartingLabel => 'کیمرہ شروع ہو رہا ہے';

  @override
  String get camStartingText => 'کیمرہ شروع ہو رہا ہے…';

  @override
  String get camCouldNotStart => 'ڈیٹیکشن شروع نہیں ہو سکی';

  @override
  String get openSettings => 'سیٹنگز کھولیں';

  @override
  String get tryAgain => 'دوبارہ کوشش کریں';

  @override
  String get backToHome => 'ہوم پر واپس';

  @override
  String get lastAlert => 'آخری الرٹ';

  @override
  String get allResults => 'تمام نتائج';

  @override
  String get camListening => 'کیمرہ دیکھ رہا ہے…';

  @override
  String get camNothing => 'ابھی کچھ پہچانا نہیں گیا';

  @override
  String get pause => 'روکیں';

  @override
  String get resume => 'جاری رکھیں';

  @override
  String get ask => 'پوچھیں';

  @override
  String get stop => 'بند';

  @override
  String hazardAlert(String text) {
    return 'خطرے کا الرٹ: $text';
  }

  @override
  String chipLabel(String label, String direction, int percent) {
    return '$label، $direction، $percent فیصد یقین';
  }

  @override
  String get problemCameraDenied =>
      'چیزیں پہچاننے کے لیے کیمرے کی اجازت چاہیے۔ اجازت دینے کے لیے ڈیٹیکشن شروع کریں دبائیں۔';

  @override
  String get problemCameraBlocked => 'اس ایپ کے لیے کیمرہ بند ہے۔ اجازت دینے کے لیے سیٹنگز کھولیں۔';

  @override
  String get problemCameraRestricted => 'اس ڈیوائس پر کیمرے کا استعمال محدود ہے۔';

  @override
  String get problemNoCamera => 'اس ڈیوائس پر کوئی قابلِ استعمال کیمرہ نہیں ملا۔';

  @override
  String get problemModelMissing => 'فون پر AI ماڈل انسٹال نہیں، اس لیے ڈیٹیکشن نہیں چل سکتی۔';

  @override
  String get problemDetectionFailed => 'AI ماڈل بار بار ناکام ہوا، اس لیے ڈیٹیکشن بند ہو گئی۔';

  @override
  String get dirLeft => 'بائیں';

  @override
  String get dirAhead => 'سامنے';

  @override
  String get dirRight => 'دائیں';

  @override
  String get catVehicle => 'گاڑی';

  @override
  String get catPerson => 'شخص';

  @override
  String get catAnimal => 'جانور';

  @override
  String get catObstacle => 'رکاوٹ';

  @override
  String get catTraffic => 'ٹریفک کنٹرول';

  @override
  String get catObject => 'چیز';

  @override
  String get levelHigh => 'زیادہ اہم';

  @override
  String get levelCaution => 'احتیاط';

  @override
  String get levelInfo => 'معلومات';

  @override
  String get distanceNotMeasured =>
      'فاصلہ: نہیں ناپا گیا۔ کوئی تصدیق شدہ ڈیپتھ سینسر یا ماڈل انسٹال نہیں، اس لیے فاصلہ کبھی اندازے سے نہیں بتایا جاتا۔';

  @override
  String get inViewNow => 'ابھی نظر میں';

  @override
  String get recentAlerts => 'حالیہ الرٹ';

  @override
  String get noAlertsBody => 'ڈیٹیکشن چلنے کے دوران الرٹ یہاں نظر آتے ہیں۔ یہ صرف ایپ بند ہونے تک رکھے جاتے ہیں۔';

  @override
  String get now => 'ابھی';

  @override
  String secondsAgo(int n) {
    return '$n سیکنڈ پہلے';
  }

  @override
  String minutesAgo(int n) {
    return '$n منٹ پہلے';
  }

  @override
  String hoursAgo(int n) {
    return '$n گھنٹے پہلے';
  }

  @override
  String confidence(int percent) {
    return '$percent% یقین';
  }

  @override
  String get detectionOn => 'ڈیٹیکشن آن';

  @override
  String get detectionOff => 'ڈیٹیکشن بند';

  @override
  String get tapToSpeak => 'بولنے کے لیے دبائیں';

  @override
  String get listeningCancel => 'سن رہا ہے… منسوخ کرنے کے لیے دبائیں';

  @override
  String get thinking => 'سوچ رہا ہے…';

  @override
  String get speaking => 'بول رہا ہے…';

  @override
  String get cancelListening => 'سننا منسوخ کریں';

  @override
  String get speakCommand => 'کمانڈ بولیں';

  @override
  String get speakHint => 'مثلاً پوچھیں، میرے سامنے کیا ہے';

  @override
  String get youSaid => 'آپ نے کہا';

  @override
  String get answer => 'جواب';

  @override
  String get stopSpeaking => 'بولنا بند کریں';

  @override
  String get repeatAlert => 'الرٹ دہرائیں';

  @override
  String get trySaying => 'یوں کہہ کر دیکھیں';

  @override
  String get runCommand => 'یہ کمانڈ چلائیں';

  @override
  String get assistantFooter =>
      'جواب صرف اس پر ہوتے ہیں جو کیمرے نے پچھلے چند سیکنڈ میں دیکھا۔ وائس کمانڈز فون کی اپنی اسپیچ ریکگنیشن استعمال کرتی ہیں، جو کچھ فونز پر آواز آن لائن پروسیس کر سکتی ہے۔';

  @override
  String get micBlocked => 'اس ایپ کے لیے مائیک بند ہے۔ اجازت دینے کے لیے سیٹنگز کھولیں۔';

  @override
  String get micNeeded => 'وائس کمانڈز کے لیے مائیک کی اجازت چاہیے۔';

  @override
  String get listenUnavailable => 'اس فون پر اسپیچ ریکگنیشن دستیاب نہیں۔';

  @override
  String get listenNoSpeech => 'مجھے کچھ سنائی نہیں دیا۔';

  @override
  String get listenNoMatch => 'میں سمجھ نہیں سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get listenNetwork => 'اس فون پر اسپیچ ریکگنیشن کے لیے انٹرنیٹ چاہیے۔';

  @override
  String get listenFailed => 'اسپیچ ریکگنیشن ناکام ہو گئی۔ دوبارہ کوشش کریں۔';

  @override
  String listenFallback(String requested, String used) {
    return 'اس فون پر $requested اسپیچ ریکگنیشن دستیاب نہیں، اس لیے میں نے $used میں سنا۔';
  }

  @override
  String voiceFallbackWarning(String requested, String used) {
    return 'اس فون پر $requested آواز انسٹال نہیں، اس لیے الرٹ $used میں ہیں۔ آپ فون کی ٹیکسٹ ٹو اسپیچ سیٹنگز میں $requested آواز شامل کر سکتے ہیں۔';
  }

  @override
  String get sectionVoice => 'آواز';

  @override
  String get announcementLanguage => 'الرٹ کی زبان';

  @override
  String get announcementLanguageCaption => 'بولے گئے الرٹ، جوابات اور وائس کمانڈز کے لیے۔';

  @override
  String get speakingSpeed => 'بولنے کی رفتار';

  @override
  String get speedSlow => 'آہستہ';

  @override
  String get speedNormal => 'عام';

  @override
  String get speedFast => 'تیز';

  @override
  String get voiceVolume => 'آواز کا والیوم';

  @override
  String get testVoice => 'آواز آزمائیں';

  @override
  String get sectionAlerts => 'الرٹ';

  @override
  String get smartDetectionCaption => 'صرف چلنے کے لیے اہم چیزیں بتائیں، اور صرف جب کچھ بدلے۔';

  @override
  String get frequency => 'الرٹ کتنی بار';

  @override
  String get frequencyCaption => 'ایک ہی چیز کتنی جلدی دوبارہ بتائی جا سکتی ہے۔';

  @override
  String get freqLow => 'کم';

  @override
  String get freqNormal => 'عام';

  @override
  String get freqHigh => 'زیادہ';

  @override
  String get sensitivity => 'الرٹ حساسیت';

  @override
  String get sensitivityCaption => 'زیادہ حساسیت پر کم یقینی چیزیں بھی بتائی جاتی ہیں، غلطیاں بھی زیادہ ہوتی ہیں۔';

  @override
  String get sensLow => 'کم';

  @override
  String get sensNormal => 'عام';

  @override
  String get sensHigh => 'زیادہ';

  @override
  String get sectionFeedback => 'فیڈبیک';

  @override
  String get haptics => 'وائبریشن';

  @override
  String get hapticsCaption => 'بٹن، شروع اور بند پر ہلکی وائبریشن، اور فوری الرٹ پر تیز۔';

  @override
  String get sounds => 'ساؤنڈ ایفیکٹس';

  @override
  String get soundsCaption => 'ڈیٹیکشن شروع، بند یا روکنے پر چھوٹی سی کلک۔';

  @override
  String get sectionAppearance => 'ظاہری شکل';

  @override
  String get theme => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'لائٹ';

  @override
  String get themeDark => 'ڈارک';

  @override
  String get sectionLanguage => 'زبان';

  @override
  String get appLanguage => 'ایپ کی زبان';

  @override
  String get appLanguageCaption => 'ایپ کی اسکرینوں کی زبان۔';

  @override
  String get langSystem => 'فون';

  @override
  String get sectionPrivacy => 'پرائیویسی';

  @override
  String get privacyFrames => 'کیمرے کی تصاویر اسی فون پر پروسیس ہوتی ہیں۔ کوئی تصویر اپلوڈ نہیں ہوتی۔';

  @override
  String get privacyMic =>
      'مائیک صرف وائس کمانڈ دیتے وقت استعمال ہوتا ہے۔ آواز کو فون کا اپنا ریکگنائزر (Apple یا Google) متن میں بدلتا ہے، جو کچھ فونز پر آن لائن کام کرتا ہے۔';

  @override
  String get privacyNoAccount => 'نہ اکاؤنٹ، نہ ٹریکنگ، نہ اشتہار۔ سیٹنگز صرف اسی ڈیوائس پر محفوظ ہیں۔';

  @override
  String get privacyPermissions => 'کیمرہ اور مائیک کی اجازت کسی بھی وقت فون کی سیٹنگز میں بدلی جا سکتی ہے۔';

  @override
  String get sectionAbout => 'تعارف';

  @override
  String get modelTitle => 'فون پر چلنے والا AI ماڈل';

  @override
  String modelBody(String name, String license) {
    return '$name، $license۔ بغیر انٹرنیٹ 80 قسم کی روزمرہ چیزیں پہچانتا ہے، جیسے لوگ، گاڑیاں، کرسیاں، میزیں اور جانور۔ سیڑھیاں، گڑھے، دروازے، دیواریں اور فاصلہ ابھی شامل نہیں۔';
  }

  @override
  String aboutVersion(String version) {
    return 'AI Vision Assistant $version۔ ایک مددگار ٹول جو سفید چھڑی، گائیڈ ڈاگ یا اورینٹیشن اور موبلٹی ٹریننگ کی جگہ نہیں لیتا۔';
  }

  @override
  String get helpNoticeTitle => 'اہم حفاظتی اطلاع';

  @override
  String get helpNoticeBody =>
      'AI Vision Assistant ایک مددگار ٹول ہے۔ یہ سفید چھڑی، گائیڈ ڈاگ یا اورینٹیشن اور موبلٹی ٹریننگ کا متبادل نہیں۔ یہ چیزیں چھوڑ سکتا ہے، غلط پہچان سکتا ہے یا دیر سے جواب دے سکتا ہے۔ ہمیشہ اپنی بنیادی موبلٹی مدد پر بھروسہ کریں۔';

  @override
  String get helpUseTitle => 'ایپ کیسے استعمال کریں';

  @override
  String get helpUse1 => 'فون کو سینے کی اونچائی پر سیدھا پکڑیں، پچھلا کیمرہ سامنے کی طرف ہو۔';

  @override
  String get helpUse2 => 'آہستہ چلیں تاکہ کیمرے کو منظر سمجھنے کا وقت ملے۔';

  @override
  String get helpUse3 => 'شور والی جگہوں پر ہیڈفون استعمال کریں تاکہ الرٹ صاف سنائی دیں۔';

  @override
  String get helpStartTitle => 'ڈیٹیکشن شروع اور بند کرنا';

  @override
  String get helpStart1 => 'ہوم اسکرین پر بڑا \"ڈیٹیکشن شروع کریں\" بٹن دبائیں۔ یہ سلام کے بعد پہلا بٹن ہے۔';

  @override
  String get helpStart2 =>
      'کیمرہ صرف ڈیٹیکشن شروع کرنے پر آن ہوتا ہے، اور بند کرنے یا ایپ سے باہر جانے پر بند ہو جاتا ہے۔';

  @override
  String get helpStart3 =>
      '\"روکیں\" کیمرہ کھلا رکھتا ہے مگر جانچنا اور بولنا روک دیتا ہے۔ \"بند\" کیمرہ بند کر دیتا ہے۔';

  @override
  String get helpVoiceTitle => 'وائس کمانڈز';

  @override
  String get helpVoice1 => 'وائس اسسٹنٹ کھول کر مائیک دبائیں، یا کیمرہ اسکرین پر \"پوچھیں\" دبائیں۔';

  @override
  String get helpVoice2 =>
      'مثلاً کہیں: \"میرے سامنے کیا ہے؟\"، \"کیا راستہ صاف ہے؟\"، \"میرے بائیں طرف کیا ہے؟\"، \"آس پاس بتاؤ\"۔';

  @override
  String get helpVoice3 => '\"خاموش\" اور \"دوبارہ بتاؤ\" کسی بھی وقت کام کرتے ہیں۔';

  @override
  String get helpVoice4 => 'کمانڈز اسی زبان میں کام کرتی ہیں جو آپ نے سیٹنگز میں الرٹ کے لیے چنی ہے۔';

  @override
  String get helpCanTitle => 'ایپ کیا پہچان سکتی ہے';

  @override
  String get helpCan1 =>
      '80 قسم کی روزمرہ چیزیں، جیسے لوگ، کاریں، بسیں، سائیکلیں، موٹرسائیکلیں، کتے، کرسیاں، بینچ، میزیں، ٹریفک سگنل اور اسٹاپ کے نشان۔';

  @override
  String get helpCan2 => 'چیز کس طرف ہے: بائیں، سامنے یا دائیں۔';

  @override
  String get helpCantTitle => 'اس ورژن میں شامل نہیں';

  @override
  String get helpCant1 => 'سیڑھیاں، گڑھے، دروازے اور دیواریں: ان کے لیے الگ تصدیق شدہ ماڈل چاہییں جو انسٹال نہیں۔';

  @override
  String get helpCant2 => 'زیادہ تر ٹریفک نشانات: صرف اسٹاپ کا نشان اور ٹریفک سگنل پہچانے جاتے ہیں۔';

  @override
  String get helpCant3 => 'فاصلہ: ایپ کبھی فاصلہ اندازے سے نہیں بتاتی۔ یہ کبھی نہیں کہے گی کہ راستہ بالکل صاف ہے۔';

  @override
  String get helpLimitsTitle => 'معلوم حدود';

  @override
  String get helpLimits1 => 'کم روشنی، چمک، بارش اور تیز حرکت سے درستگی کم ہوتی ہے۔';

  @override
  String get helpLimits2 =>
      'بولی جانے والی زبانیں فون پر انسٹال آوازوں پر منحصر ہیں۔ آواز نہ ہو تو ایپ بتا دیتی ہے اور انگریزی استعمال کرتی ہے۔';

  @override
  String get helpPrivacyTitle => 'پرائیویسی';

  @override
  String get helpPrivacy1 => 'کیمرے کی تصاویر آپ کے فون پر پروسیس ہوتی ہیں اور کبھی اپلوڈ نہیں ہوتیں۔';

  @override
  String get helpPrivacy2 => 'مائیک صرف وائس کمانڈ دیتے وقت استعمال ہوتا ہے۔';

  @override
  String get helpPrivacy3 => 'نہ اکاؤنٹ، نہ ٹریکنگ، نہ اشتہار۔';
}
