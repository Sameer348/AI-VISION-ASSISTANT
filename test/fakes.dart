import 'dart:async';

import 'package:ai_vision_assistant/core/permissions/permission_service.dart';
import 'package:ai_vision_assistant/features/settings/settings_controller.dart';
import 'package:ai_vision_assistant/services/ai/detection.dart';
import 'package:ai_vision_assistant/services/ai/frame.dart';
import 'package:ai_vision_assistant/services/ai/object_detector.dart';
import 'package:ai_vision_assistant/services/camera/camera_service.dart';
import 'package:ai_vision_assistant/services/providers.dart';
import 'package:ai_vision_assistant/services/speech/speech_recognition_service.dart';
import 'package:ai_vision_assistant/services/speech/voice_service.dart';
import 'package:ai_vision_assistant/services/storage/settings_service.dart';
import 'package:camera/camera.dart' show CameraController;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

class FakePermissions implements PermissionService {
  PermissionResult camera = PermissionResult.granted;
  PermissionResult microphone = PermissionResult.granted;
  int cameraRequests = 0;

  @override
  Future<PermissionResult> requestCamera() async {
    cameraRequests++;
    return camera;
  }

  @override
  Future<PermissionResult> requestMicrophone() async => microphone;

  @override
  Future<bool> openSettings() async => true;
}

class FakeCamera implements CameraService {
  bool open = false, streaming = false;
  int starts = 0, stops = 0;
  Object? failWith;
  FrameHandler? onFrame;

  @override
  CameraController? get controller => null;
  @override
  int get sensorOrientation => 90;
  @override
  bool get isOpen => open;

  @override
  Future<void> start(FrameHandler onFrame) async {
    starts++;
    if (failWith != null) throw failWith!;
    open = streaming = true;
    this.onFrame = onFrame;
  }

  @override
  Future<void> pauseFrames() async => streaming = false;

  @override
  Future<void> resumeFrames(FrameHandler onFrame) async {
    streaming = true;
    this.onFrame = onFrame;
  }

  @override
  Future<void> stop() async {
    stops++;
    open = streaming = false;
  }

  /// Delivers a frame like the camera plugin would and waits for processing.
  Future<void> emit() async {
    if (streaming) await onFrame!(blankFrame);
  }
}

final blankFrame = FrameData(
  width: 2,
  height: 2,
  format: PixelFormat.bgra8888,
  planes: [Plane(Uint8List(16), rowStride: 8)],
);

class FakeDetector implements ObjectDetector {
  List<Detection> next = const [];
  bool missing = false, failing = false;
  int loads = 0, runs = 0;

  @override
  ModelSpec get spec => ModelSpec.efficientDetLite0;
  @override
  bool get isReady => loads > 0 && !missing;
  @override
  List<String> get supportedLabels => const ['person', 'car', 'chair'];

  @override
  Future<void> load() async {
    loads++;
    if (missing) throw const ModelUnavailableException('Model file is not installed.');
  }

  @override
  Future<List<Detection>> detect(FrameData frame, {int rotation = 0}) async {
    runs++;
    if (failing) throw StateError('inference failed');
    return next;
  }

  @override
  Future<void> dispose() async {}
}

class FakeVoice implements VoiceService {
  final spoken = <String>[];
  final interrupts = <bool>[];
  VoiceLanguage? available; // null = every language available
  int stops = 0;
  final _speaking = ValueNotifier(false);

  @override
  ValueListenable<bool> get speaking => _speaking;

  @override
  Future<VoiceSupport> configure(VoiceLanguage language, {required double rate, required double volume}) async =>
      VoiceSupport(requested: language, effective: available ?? language);

  @override
  Future<void> speak(String text, {bool interrupt = false}) async {
    spoken.add(text);
    interrupts.add(interrupt);
  }

  @override
  Future<void> stop() async => stops++;
}

class FakeSpeech implements SpeechRecognitionService {
  ListenResult? next;
  int listens = 0;
  @override
  Future<ListenResult> listenOnce(VoiceLanguage language) async {
    listens++;
    return next ?? ListenResult(error: ListenError.noSpeech, language: language);
  }

  @override
  Future<void> cancel() async {}
}

/// A controllable clock so cooldowns and frame throttling are deterministic.
class FakeClock {
  DateTime now = DateTime(2026, 1, 1, 12);
  void advance(Duration d) => now = now.add(d);
}

class Fakes {
  final permissions = FakePermissions();
  final camera = FakeCamera();
  final detector = FakeDetector();
  final voice = FakeVoice();
  final speech = FakeSpeech();
  final clock = FakeClock();

  Future<List<Override>> overrides([Map<String, Object> prefs = const {'settings.onboardingComplete': true}]) async {
    SharedPreferences.setMockInitialValues(prefs);
    final service = SettingsService(await SharedPreferences.getInstance());
    return [
      settingsServiceProvider.overrideWithValue(service),
      permissionServiceProvider.overrideWithValue(permissions),
      cameraServiceProvider.overrideWithValue(camera),
      objectDetectorProvider.overrideWithValue(detector),
      voiceServiceProvider.overrideWithValue(voice),
      speechRecognitionProvider.overrideWithValue(speech),
      clockProvider.overrideWithValue(() => clock.now),
    ];
  }
}
