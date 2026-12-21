import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum VoiceLanguage {
  urdu('اردو', 'ur-PK'),
  english('English', 'en-US'),
  hindi('हिन्दी', 'hi-IN'),
  spanish('Español', 'es-ES');

  const VoiceLanguage(this.nativeLabel, this.locale);
  final String nativeLabel;

  /// BCP-47 tag used for text-to-speech and speech recognition.
  final String locale;

  /// ISO 639-1 code, also used to pick the app's UI language.
  String get code => locale.substring(0, 2);
}

/// Language of the app's screens. [system] follows the phone (English if unsupported).
enum AppLanguage {
  system(null, 'System'),
  english('en', 'English'),
  urdu('ur', 'اردو'),
  hindi('hi', 'हिन्दी'),
  spanish('es', 'Español');

  const AppLanguage(this.code, this.nativeLabel);
  final String? code;
  final String nativeLabel;

  Locale? get locale => code == null ? null : Locale(code!);
}

/// How often the same thing may be repeated, and the minimum gap between any two announcements.
enum AnnouncementFrequency {
  low(repeatAfter: Duration(seconds: 12), minGap: Duration(milliseconds: 4000)),
  normal(repeatAfter: Duration(seconds: 7), minGap: Duration(milliseconds: 2500)),
  high(repeatAfter: Duration(seconds: 4), minGap: Duration(milliseconds: 1500));

  const AnnouncementFrequency({required this.repeatAfter, required this.minGap});
  final Duration repeatAfter;
  final Duration minGap;
}

/// Minimum model confidence before something is announced.
/// Higher sensitivity = lower threshold = more (and less certain) alerts.
enum AlertSensitivity {
  low(0.6),
  normal(0.5),
  high(0.4);

  const AlertSensitivity(this.minConfidence);
  final double minConfidence;
}

@immutable
class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.language = VoiceLanguage.urdu,
    this.appLanguage = AppLanguage.system,
    this.hapticsEnabled = true,
    this.soundEffects = true,
    this.smartDetection = true,
    this.speechRate = 0.5,
    this.volume = 1.0,
    this.frequency = AnnouncementFrequency.normal,
    this.sensitivity = AlertSensitivity.normal,
    this.onboardingComplete = false,
  });

  static const minRate = 0.3, maxRate = 0.7;

  final ThemeMode themeMode;
  final VoiceLanguage language;
  final AppLanguage appLanguage;
  final bool hapticsEnabled;
  final bool soundEffects;
  final bool smartDetection;

  /// flutter_tts scale: 0.5 is the platform's normal speaking rate.
  final double speechRate;
  final double volume;
  final AnnouncementFrequency frequency;
  final AlertSensitivity sensitivity;
  final bool onboardingComplete;

  AppSettings copyWith({
    ThemeMode? themeMode,
    VoiceLanguage? language,
    AppLanguage? appLanguage,
    bool? hapticsEnabled,
    bool? soundEffects,
    bool? smartDetection,
    double? speechRate,
    double? volume,
    AnnouncementFrequency? frequency,
    AlertSensitivity? sensitivity,
    bool? onboardingComplete,
  }) => AppSettings(
    themeMode: themeMode ?? this.themeMode,
    language: language ?? this.language,
    appLanguage: appLanguage ?? this.appLanguage,
    hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    soundEffects: soundEffects ?? this.soundEffects,
    smartDetection: smartDetection ?? this.smartDetection,
    speechRate: (speechRate ?? this.speechRate).clamp(minRate, maxRate),
    volume: (volume ?? this.volume).clamp(0.0, 1.0),
    frequency: frequency ?? this.frequency,
    sensitivity: sensitivity ?? this.sensitivity,
    onboardingComplete: onboardingComplete ?? this.onboardingComplete,
  );

  List<Object> get _props => [
    themeMode,
    language,
    appLanguage,
    hapticsEnabled,
    soundEffects,
    smartDetection,
    speechRate,
    volume,
    frequency,
    sensitivity,
    onboardingComplete,
  ];

  @override
  bool operator ==(Object other) => other is AppSettings && _listEq(other._props, _props);

  @override
  int get hashCode => Object.hashAll(_props);

  static bool _listEq(List<Object> a, List<Object> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// Persists [AppSettings] locally. Unknown, corrupt or out-of-range stored
/// values fall back to defaults instead of crashing (e.g. after a downgrade).
class SettingsService {
  SettingsService(this._prefs);

  final SharedPreferences _prefs;

  static const _theme = 'settings.themeMode';
  static const _language = 'settings.language';
  static const _appLanguage = 'settings.appLanguage';
  static const _haptics = 'settings.haptics';
  static const _sounds = 'settings.soundEffects';
  static const _smart = 'settings.smartDetection';
  static const _rate = 'settings.speechRate';
  static const _volume = 'settings.volume';
  static const _frequency = 'settings.frequency';
  static const _sensitivity = 'settings.sensitivity';
  static const _onboarding = 'settings.onboardingComplete';

  AppSettings load() {
    const d = AppSettings();
    return d.copyWith(
      themeMode: _enum(ThemeMode.values, _prefs.get(_theme)),
      language: _enum(VoiceLanguage.values, _prefs.get(_language)),
      appLanguage: _enum(AppLanguage.values, _prefs.get(_appLanguage)),
      hapticsEnabled: _typed<bool>(_haptics),
      soundEffects: _typed<bool>(_sounds),
      smartDetection: _typed<bool>(_smart),
      speechRate: _double(_rate, AppSettings.minRate, AppSettings.maxRate),
      volume: _double(_volume, 0, 1),
      frequency: _enum(AnnouncementFrequency.values, _prefs.get(_frequency)),
      sensitivity: _enum(AlertSensitivity.values, _prefs.get(_sensitivity)),
      onboardingComplete: _typed<bool>(_onboarding),
    );
  }

  Future<void> save(AppSettings s) async {
    await Future.wait([
      _prefs.setString(_theme, s.themeMode.name),
      _prefs.setString(_language, s.language.name),
      _prefs.setString(_appLanguage, s.appLanguage.name),
      _prefs.setBool(_haptics, s.hapticsEnabled),
      _prefs.setBool(_sounds, s.soundEffects),
      _prefs.setBool(_smart, s.smartDetection),
      _prefs.setDouble(_rate, s.speechRate),
      _prefs.setDouble(_volume, s.volume),
      _prefs.setString(_frequency, s.frequency.name),
      _prefs.setString(_sensitivity, s.sensitivity.name),
      _prefs.setBool(_onboarding, s.onboardingComplete),
    ]);
  }

  T? _typed<T>(String key) {
    final v = _prefs.get(key);
    return v is T ? v : null;
  }

  double? _double(String key, double min, double max) {
    final v = _prefs.get(key);
    return v is double && v.isFinite && v >= min && v <= max ? v : null;
  }

  static T? _enum<T extends Enum>(List<T> values, Object? name) {
    for (final v in values) {
      if (v.name == name) return v;
    }
    return null;
  }
}
