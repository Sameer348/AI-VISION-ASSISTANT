import 'dart:ui';

import 'package:ai_vision_assistant/core/permissions/permission_service.dart';
import 'package:ai_vision_assistant/features/detection/detection_controller.dart';
import 'package:ai_vision_assistant/features/voice_assistant/voice_assistant_controller.dart';
import 'package:ai_vision_assistant/services/ai/detection.dart';
import 'package:ai_vision_assistant/services/announcements/phrases.dart';
import 'package:ai_vision_assistant/services/camera/camera_service.dart';
import 'package:ai_vision_assistant/services/speech/speech_recognition_service.dart';
import 'package:ai_vision_assistant/services/storage/settings_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

const englishPrefs = <String, Object>{'settings.onboardingComplete': true, 'settings.language': 'english'};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Fakes f;
  late ProviderContainer c;
  DetectionController ctrl() => c.read(detectionProvider.notifier);
  DetectionState st() => c.read(detectionProvider);

  /// One processed frame, spaced past the throttle interval.
  Future<void> frame(List<Detection> ds) async {
    f.detector.next = ds;
    f.clock.advance(const Duration(milliseconds: 400));
    await f.camera.emit();
    await pumpEventQueue(); // announcements are spoken asynchronously
  }

  setUp(() async {
    f = Fakes();
    c = ProviderContainer(overrides: await f.overrides(englishPrefs));
    c.listen(detectionProvider, (_, _) {}); // keep alive
  });
  tearDown(() => c.dispose());

  group('camera lifecycle', () {
    test('start opens camera after permission, speaks confirmation; stop releases it', () async {
      await ctrl().start();
      expect(st().status, DetectionStatus.running);
      expect(f.camera.open, isTrue);
      expect(f.voice.spoken.last, 'Detection started.');

      await ctrl().stop();
      expect(st().status, DetectionStatus.idle);
      expect(f.camera.open, isFalse);
      expect(f.camera.stops, 1);
      expect(f.voice.spoken.last, 'Detection stopped.');
    });

    test('pause stops frame processing, resume restarts it', () async {
      await ctrl().start();
      await ctrl().pause();
      expect(st().status, DetectionStatus.paused);
      expect(f.camera.streaming, isFalse);
      final runs = f.detector.runs;
      await frame(const []);
      expect(f.detector.runs, runs, reason: 'no inference while paused');

      await ctrl().resume();
      await frame(const []);
      expect(f.detector.runs, runs + 1);
    });

    test('going to the background stops the camera (no hidden recording)', () async {
      await ctrl().start();
      final binding = TestWidgetsFlutterBinding.instance;
      binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await Future<void>.delayed(Duration.zero);
      expect(f.camera.open, isFalse);
      expect(st().status, DetectionStatus.idle);
      expect(st().stoppedInBackground, isTrue);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      expect(f.camera.open, isFalse, reason: 'never restarts without the user');
    });

    test('frames are throttled: a frame inside the interval is dropped', () async {
      await ctrl().start();
      await frame(const []);
      final runs = f.detector.runs;
      f.clock.advance(const Duration(milliseconds: 50));
      await f.camera.emit();
      expect(f.detector.runs, runs);
    });
  });

  group('permission and setup failures', () {
    test('denied camera permission: clear error, camera never opened', () async {
      f.permissions.camera = PermissionResult.denied;
      await ctrl().start();
      expect(st().status, DetectionStatus.error);
      expect(st().problem, DetectionProblem.cameraPermissionDenied);
      expect(f.camera.starts, 0);
      expect(f.voice.spoken.last, const Phrases(VoiceLanguage.english).cameraPermission);
    });

    test('permanently denied maps to the open-Settings problem', () async {
      f.permissions.camera = PermissionResult.permanentlyDenied;
      await ctrl().start();
      expect(st().problem, DetectionProblem.cameraPermissionBlocked);
    });

    test('missing model is reported honestly and the camera is not opened', () async {
      f.detector.missing = true;
      await ctrl().start();
      expect(st().problem, DetectionProblem.modelMissing);
      expect(f.camera.starts, 0);
    });

    test('no camera on device', () async {
      f.camera.failWith = const CameraUnavailableException('This device has no camera available.');
      await ctrl().start();
      expect(st().problem, DetectionProblem.noCamera);
    });

    test('a retry after a failure works once the cause is fixed', () async {
      f.permissions.camera = PermissionResult.denied;
      await ctrl().start();
      f.permissions.camera = PermissionResult.granted;
      await ctrl().start();
      expect(st().status, DetectionStatus.running);
      expect(st().problem, isNull);
    });

    test('repeated inference failures stop detection with an error', () async {
      await ctrl().start();
      f.detector.failing = true;
      for (var i = 0; i < 3; i++) {
        await frame(const []);
      }
      expect(st().status, DetectionStatus.error);
      expect(st().problem, DetectionProblem.detectionFailed);
      expect(f.camera.open, isFalse);
    });
  });

  group('announcements through the pipeline', () {
    final chair = Detection(label: 'chair', score: 0.9, box: const Rect.fromLTRB(0, 0.4, 0.25, 0.6));
    final car = Detection(label: 'car', score: 0.9, box: const Rect.fromLTRB(0.25, 0.2, 0.8, 0.8));

    test('stable detection is spoken once and logged; critical interrupts', () async {
      await ctrl().start();
      await frame([chair]);
      await frame([chair]);
      await frame([chair]);
      expect(f.voice.spoken.where((s) => s == 'Chair on your left.'), hasLength(1));
      expect(st().log.single.detection.label, 'chair');

      f.clock.advance(const Duration(seconds: 3));
      await frame([car]);
      await frame([car]);
      expect(f.voice.spoken.last, 'Caution! Car ahead.');
      expect(f.voice.interrupts.last, isTrue);
    });

    test('repeat last alert re-speaks it', () async {
      await ctrl().start();
      await frame([chair]);
      await frame([chair]);
      await ctrl().repeatLast();
      expect(f.voice.spoken.last, 'Chair on your left.');
    });

    test('Urdu falls back to English phrases when no Urdu voice exists', () async {
      c.dispose();
      f = Fakes()..voice.available = VoiceLanguage.english;
      c = ProviderContainer(overrides: await f.overrides({'settings.onboardingComplete': true}));
      c.listen(detectionProvider, (_, _) {});
      await ctrl().start();
      expect(f.voice.spoken.last, 'Detection started.');
      // Alerts too: an English voice reading Urdu script is silent or garbled.
      await frame([chair]);
      await frame([chair]);
      expect(f.voice.spoken.last, 'Chair on your left.');
      expect(st().lastAnnouncement?.text, 'Chair on your left.'); // the on-screen "Last alert"
    });
  });

  group('voice assistant', () {
    VoiceAssistantController va() => c.read(assistantProvider.notifier);
    setUp(() => c.listen(assistantProvider, (_, _) {}));

    test('with detection off it says so instead of guessing', () async {
      await va().handle('What is in front of me?');
      expect(c.read(assistantProvider).answer, 'Detection is off. Start detection first so I can look.');
    });

    test('answers from recent detections only', () async {
      await ctrl().start();
      await frame([Detection(label: 'person', score: 0.8, box: const Rect.fromLTRB(0.4, 0.2, 0.6, 0.9))]);
      await va().handle('Mere saamne kya hai?');
      expect(c.read(assistantProvider).answer, 'Ahead: person.');
      await va().handle('What is on my left?');
      expect(c.read(assistantProvider).answer, "I can't clearly identify anything there.");

      f.clock.advance(const Duration(seconds: 5)); // memory window passed
      await va().handle('Mere saamne kya hai?');
      expect(c.read(assistantProvider).answer, "I can't clearly identify anything there.");
    });

    test('stop speaking stops the voice', () async {
      await va().handle('Stop speaking');
      expect(f.voice.stops, greaterThan(0));
    });

    test('voice command can start detection', () async {
      await va().handle('Start detection');
      expect(st().status, DetectionStatus.running);
    });

    test('microphone denied gives a clear error and never listens', () async {
      f.permissions.microphone = PermissionResult.denied;
      await va().listen();
      expect(c.read(assistantProvider).error, AssistantError.micNeeded);
      expect(f.speech.listens, 0);
    });

    test('recognition fallback language is reported', () async {
      c.dispose();
      f = Fakes();
      c = ProviderContainer(overrides: await f.overrides({'settings.onboardingComplete': true}));
      c.listen(assistantProvider, (_, _) {});
      f.speech.next = const ListenResult(text: 'describe my surroundings', language: VoiceLanguage.english);
      await va().listen();
      expect(c.read(assistantProvider).notice, (VoiceLanguage.urdu, VoiceLanguage.english));
      expect(c.read(assistantProvider).heard, 'describe my surroundings');
    });
  });
}
