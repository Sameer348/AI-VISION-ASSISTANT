import 'dart:async';

import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../storage/settings_service.dart';

/// Why listening produced no text. Shown to the user in the app's UI language.
enum ListenError { unavailable, noSpeech, noMatch, network, permission, cancelled, failed }

class ListenResult {
  const ListenResult({this.text, this.error, required this.language});
  final String? text;
  final ListenError? error;

  /// The language recognition actually used (may fall back to English).
  final VoiceLanguage language;
}

abstract class SpeechRecognitionService {
  /// Listens once (push-to-talk) and returns the final transcript.
  /// The microphone is released as soon as this completes.
  Future<ListenResult> listenOnce(VoiceLanguage language);
  Future<void> cancel();
}

/// Uses the phone's built-in recogniser (Apple Speech / Google). Depending on
/// the device and language this may process audio on the vendor's servers:
/// this is disclosed in the privacy policy and the Settings screen.
class PlatformSpeechRecognitionService implements SpeechRecognitionService {
  final _stt = SpeechToText();
  bool _ready = false;
  Completer<ListenResult>? _active;
  VoiceLanguage _lang = VoiceLanguage.english;

  Future<bool> _init() async {
    if (_ready) return true;
    _ready = await _stt.initialize(
      onError: (e) => _finish(ListenResult(error: _describe(e.errorMsg), language: _lang)),
      onStatus: (s) {
        // 'done' without a final result means nothing was heard.
        if (s == SpeechToText.doneStatus) _finish(ListenResult(text: _stt.lastRecognizedWords, language: _lang));
      },
    );
    return _ready;
  }

  @override
  Future<ListenResult> listenOnce(VoiceLanguage language) async {
    if (!await _init()) {
      return ListenResult(error: ListenError.unavailable, language: language);
    }
    await cancel();
    final locales = await _stt.locales();
    String? find(String tag) {
      final want = tag.toLowerCase().replaceAll('_', '-');
      for (final l in locales) {
        if (l.localeId.toLowerCase().replaceAll('_', '-') == want) return l.localeId;
      }
      for (final l in locales) {
        if (l.localeId.toLowerCase().startsWith(want.split('-').first)) return l.localeId;
      }
      return null;
    }

    var localeId = find(language.locale);
    _lang = language;
    if (localeId == null) {
      localeId = find(VoiceLanguage.english.locale);
      _lang = VoiceLanguage.english;
    }
    final done = _active = Completer<ListenResult>();
    await _stt.listen(
      onResult: (SpeechRecognitionResult r) {
        if (r.finalResult) _finish(ListenResult(text: r.recognizedWords, language: _lang));
      },
      listenOptions: SpeechListenOptions(
        localeId: localeId,
        listenFor: const Duration(seconds: 8),
        pauseFor: const Duration(seconds: 2),
        partialResults: false,
        cancelOnError: true,
        listenMode: ListenMode.confirmation,
      ),
    );
    return done.future.timeout(
      const Duration(seconds: 12),
      onTimeout: () {
        _stt.cancel();
        return ListenResult(error: ListenError.noSpeech, language: _lang);
      },
    );
  }

  void _finish(ListenResult r) {
    final c = _active;
    if (c == null || c.isCompleted) return;
    _active = null;
    final empty = (r.text ?? '').trim().isEmpty && r.error == null;
    c.complete(empty ? ListenResult(error: ListenError.noSpeech, language: r.language) : r);
  }

  @override
  Future<void> cancel() async {
    _finish(ListenResult(error: ListenError.cancelled, language: _lang));
    if (_stt.isListening) await _stt.cancel();
  }

  static ListenError _describe(String code) => switch (code) {
    'error_no_match' || 'error_speech_timeout' => ListenError.noMatch,
    'error_network' || 'error_network_timeout' => ListenError.network,
    'error_permission' || 'error_insufficient_permissions' => ListenError.permission,
    _ => ListenError.failed,
  };
}
