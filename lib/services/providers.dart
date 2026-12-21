import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/permissions/permission_service.dart';
import '../features/settings/settings_controller.dart';
import 'ai/object_detector.dart';
import 'camera/camera_service.dart';
import 'speech/speech_recognition_service.dart';
import 'speech/voice_service.dart';

// Platform-backed services. Tests override these with fakes.
final permissionServiceProvider = Provider<PermissionService>((_) => const PlatformPermissionService());
final cameraServiceProvider = Provider<CameraService>((_) => PluginCameraService());
final speechRecognitionProvider = Provider<SpeechRecognitionService>((_) => PlatformSpeechRecognitionService());
final voiceServiceProvider = Provider<VoiceService>((_) => FlutterTtsVoiceService());
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);

final objectDetectorProvider = Provider<ObjectDetector>((ref) {
  final detector = LiteRtObjectDetector();
  ref.onDispose(detector.dispose);
  return detector;
});

/// The voice configured for the current settings, including whether the
/// requested language had to fall back. Re-runs when voice settings change.
final voiceSupportProvider = FutureProvider<VoiceSupport>((ref) {
  final (language, rate, volume) = ref.watch(settingsProvider.select((s) => (s.language, s.speechRate, s.volume)));
  return ref.watch(voiceServiceProvider).configure(language, rate: rate, volume: volume);
});
