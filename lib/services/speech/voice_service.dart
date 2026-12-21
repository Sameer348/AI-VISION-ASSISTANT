import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../storage/settings_service.dart';

/// What the device can actually speak for the chosen language.
class VoiceSupport {
  const VoiceSupport({required this.requested, required this.effective});
  final VoiceLanguage requested;

  /// The language really used. Differs from [requested] when its voice is missing.
  final VoiceLanguage effective;

  bool get isFallback => requested != effective;
}

abstract class VoiceService {
  /// Applies language, rate and volume. Checks the language really exists
  /// instead of silently pretending it works.
  Future<VoiceSupport> configure(VoiceLanguage language, {required double rate, required double volume});

  /// [interrupt] cuts off current speech (critical alerts, user commands).
  /// Otherwise, while speaking, only the newest pending message is kept.
  Future<void> speak(String text, {bool interrupt = false});
  Future<void> stop();
  ValueListenable<bool> get speaking;
}

class FlutterTtsVoiceService implements VoiceService {
  FlutterTtsVoiceService() {
    _tts.setStartHandler(() => _speaking.value = true);
    _tts.setCompletionHandler(_onDone);
    _tts.setCancelHandler(_onDone);
    _tts.setErrorHandler((_) => _onDone());
  }

  final _tts = FlutterTts();
  final _speaking = ValueNotifier(false);
  String? _pending;
  bool _iosAudioSet = false;

  @override
  ValueListenable<bool> get speaking => _speaking;

  void _onDone() {
    _speaking.value = false;
    final next = _pending;
    _pending = null;
    if (next != null) _say(next);
  }

  @override
  Future<VoiceSupport> configure(VoiceLanguage language, {required double rate, required double volume}) async {
    if (Platform.isIOS && !_iosAudioSet) {
      // Playback category: alerts are heard even with the silent switch on; other audio ducks.
      await _tts.setIosAudioCategory(IosTextToSpeechAudioCategory.playback, [
        IosTextToSpeechAudioCategoryOptions.duckOthers,
        IosTextToSpeechAudioCategoryOptions.interruptSpokenAudioAndMixWithOthers,
      ], IosTextToSpeechAudioMode.voicePrompt);
      _iosAudioSet = true;
    }
    var effective = language;
    if (!await _available(language.locale)) {
      effective = VoiceLanguage.english;
      if (!await _available(effective.locale)) effective = language; // nothing better; let the engine decide
    }
    await _tts.setLanguage(effective.locale);
    await _tts.setSpeechRate(rate);
    await _tts.setVolume(volume);
    return VoiceSupport(requested: language, effective: effective);
  }

  Future<bool> _available(String locale) async {
    try {
      final r = await _tts.isLanguageAvailable(locale);
      return r == true || r == 1;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> speak(String text, {bool interrupt = false}) async {
    if (interrupt) {
      _pending = null;
      await _tts.stop();
      _speaking.value = false;
    } else if (_speaking.value) {
      _pending = text; // newest wins; stale alerts are dropped
      return;
    }
    await _say(text);
  }

  Future<void> _say(String text) async {
    _speaking.value = true;
    await _tts.speak(text);
  }

  @override
  Future<void> stop() async {
    _pending = null;
    await _tts.stop();
    _speaking.value = false;
  }
}
