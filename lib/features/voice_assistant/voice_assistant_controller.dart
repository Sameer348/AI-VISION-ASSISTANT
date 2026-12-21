import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/permissions/permission_service.dart';
import '../../services/ai/detection.dart';
import '../../services/announcements/phrases.dart';
import '../../services/providers.dart';
import '../../services/speech/command_parser.dart';
import '../../services/speech/speech_recognition_service.dart';
import '../../services/storage/settings_service.dart';
import '../detection/detection_controller.dart';
import '../settings/settings_controller.dart';

enum AssistantPhase { idle, listening, processing, speaking }

/// Problems shown on the assistant screen (worded by the UI, in its language).
enum AssistantError { micNeeded, micBlocked, listen }

class AssistantState {
  const AssistantState({
    this.phase = AssistantPhase.idle,
    this.heard,
    this.answer,
    this.error,
    this.listenError,
    this.notice,
  });

  final AssistantPhase phase;
  final String? heard;
  final String? answer;
  final AssistantError? error;

  /// Detail when [error] is [AssistantError.listen].
  final ListenError? listenError;

  /// Set when recognition fell back from the requested language: (requested, used).
  final (VoiceLanguage, VoiceLanguage)? notice;
}

final assistantProvider = NotifierProvider<VoiceAssistantController, AssistantState>(VoiceAssistantController.new);

/// Push-to-talk assistant. Answers come only from what the camera saw in the
/// last few seconds; with detection off it says so instead of guessing.
class VoiceAssistantController extends Notifier<AssistantState> {
  @override
  AssistantState build() {
    final speaking = ref.read(voiceServiceProvider).speaking;
    void sync() {
      if (!speaking.value && state.phase == AssistantPhase.speaking) {
        state = AssistantState(heard: state.heard, answer: state.answer, notice: state.notice);
      }
    }

    speaking.addListener(sync);
    ref.onDispose(() => speaking.removeListener(sync));
    return const AssistantState();
  }

  Future<void> listen() async {
    if (state.phase == AssistantPhase.listening) return cancel();
    await ref.read(voiceServiceProvider).stop(); // don't let our own voice be transcribed
    final permission = await ref.read(permissionServiceProvider).requestMicrophone();
    if (permission != PermissionResult.granted) {
      final blocked = permission == PermissionResult.permanentlyDenied || permission == PermissionResult.restricted;
      state = AssistantState(error: blocked ? AssistantError.micBlocked : AssistantError.micNeeded);
      return;
    }
    final requested = ref.read(settingsProvider).language;
    state = const AssistantState(phase: AssistantPhase.listening);
    final result = await ref.read(speechRecognitionProvider).listenOnce(requested);
    final notice = result.language != requested ? (requested, result.language) : null;
    if (result.error == ListenError.cancelled) return; // cancel() already reset the state
    if (result.error != null || result.text == null) {
      state = AssistantState(
        error: AssistantError.listen,
        listenError: result.error ?? ListenError.noSpeech,
        notice: notice,
      );
      return;
    }
    await handle(result.text!, notice: notice);
  }

  Future<void> cancel() async {
    await ref.read(speechRecognitionProvider).cancel();
    state = const AssistantState();
  }

  /// Runs a command from recognised speech or a tapped example.
  Future<void> handle(String text, {(VoiceLanguage, VoiceLanguage)? notice}) async {
    state = AssistantState(phase: AssistantPhase.processing, heard: text, notice: notice);
    final intent = parseCommand(text);
    final detection = ref.read(detectionProvider.notifier);
    final active = ref.read(detectionProvider).status == DetectionStatus.running;
    final phrases = await _phrases();
    List<Detection> recent() => detection.recentDetections();

    String? answer;
    switch (intent) {
      case VoiceIntent.stopSpeaking:
        await detection.stopSpeaking();
        state = AssistantState(heard: text, answer: phrases.stoppedSpeaking, notice: notice);
        return;
      case VoiceIntent.repeatLast:
        state = AssistantState(
          phase: AssistantPhase.speaking,
          heard: text,
          answer: ref.read(detectionProvider).lastAnnouncement?.text ?? phrases.nothingToRepeat,
          notice: notice,
        );
        await detection.repeatLast();
        return;
      case VoiceIntent.startDetection:
        state = AssistantState(heard: text, answer: phrases.starting, notice: notice);
        await detection.start();
        return;
      case VoiceIntent.stopDetection:
        state = AssistantState(heard: text, answer: phrases.stopping, notice: notice);
        await detection.stop();
        return;
      case VoiceIntent.unknown:
        answer = phrases.notUnderstood;
      case _ when !active:
        answer = phrases.detectionOff;
      case VoiceIntent.whatAhead:
        answer = phrases.whatIs(Direction.center, recent());
      case VoiceIntent.whatLeft:
        answer = phrases.whatIs(Direction.left, recent());
      case VoiceIntent.whatRight:
        answer = phrases.whatIs(Direction.right, recent());
      case VoiceIntent.pathCheck:
        answer = phrases.pathCheck(recent());
      case VoiceIntent.describe:
        answer = phrases.describe(recent());
    }
    state = AssistantState(phase: AssistantPhase.speaking, heard: text, answer: answer, notice: notice);
    try {
      await ref.read(voiceSupportProvider.future);
      await ref.read(voiceServiceProvider).speak(answer, interrupt: true);
    } catch (e) {
      FlutterError.reportError(FlutterErrorDetails(exception: e, library: 'voice'));
      state = AssistantState(heard: text, answer: answer, notice: notice);
    }
  }

  Future<Phrases> _phrases() async {
    try {
      return Phrases((await ref.read(voiceSupportProvider.future)).effective);
    } catch (_) {
      return Phrases(ref.read(settingsProvider).language);
    }
  }
}
