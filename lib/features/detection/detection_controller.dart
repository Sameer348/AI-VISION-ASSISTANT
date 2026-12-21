import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/permissions/permission_service.dart';
import '../../services/ai/detection.dart';
import '../../services/ai/frame.dart';
import '../../services/ai/object_detector.dart';
import '../../services/announcements/announcement_manager.dart';
import '../../services/announcements/phrases.dart';
import '../../services/camera/camera_service.dart';
import '../../services/providers.dart';
import '../settings/settings_controller.dart';

enum DetectionStatus { idle, starting, running, paused, error }

enum DetectionProblem {
  cameraPermissionDenied,
  cameraPermissionBlocked,
  cameraRestricted,
  noCamera,
  modelMissing,
  detectionFailed,
}

class DetectionLogEntry {
  const DetectionLogEntry(this.detection, this.at);
  final Detection detection;
  final DateTime at;
}

class DetectionState {
  const DetectionState({
    this.status = DetectionStatus.idle,
    this.problem,
    this.latest = const [],
    this.log = const [],
    this.lastAnnouncement,
    this.stoppedInBackground = false,
  });

  final DetectionStatus status;
  final DetectionProblem? problem;

  /// Detections from the most recent processed frame.
  final List<Detection> latest;

  /// Newest first, in memory only (never stored or uploaded).
  final List<DetectionLogEntry> log;
  final Announcement? lastAnnouncement;

  /// True when the app was backgrounded mid-session and detection was stopped for privacy.
  final bool stoppedInBackground;

  bool get isActive => status == DetectionStatus.running || status == DetectionStatus.paused;

  DetectionState copyWith({
    DetectionStatus? status,
    DetectionProblem? problem,
    bool clearProblem = false,
    List<Detection>? latest,
    List<DetectionLogEntry>? log,
    Announcement? lastAnnouncement,
    bool? stoppedInBackground,
  }) => DetectionState(
    status: status ?? this.status,
    problem: clearProblem ? null : problem ?? this.problem,
    latest: latest ?? this.latest,
    log: log ?? this.log,
    lastAnnouncement: lastAnnouncement ?? this.lastAnnouncement,
    stoppedInBackground: stoppedInBackground ?? this.stoppedInBackground,
  );
}

final detectionProvider = NotifierProvider<DetectionController, DetectionState>(DetectionController.new);

/// Runs the camera → model → announcement pipeline, only after the user starts it.
class DetectionController extends Notifier<DetectionState> {
  static const baseInterval = Duration(milliseconds: 333); // ~3 inferences/s
  static const maxInterval = Duration(milliseconds: 1500);
  static const memoryWindow = Duration(seconds: 3);
  static const logLimit = 60;

  late final AnnouncementManager _manager;
  final _recent = <(DateTime, List<Detection>)>[];
  Duration _interval = baseInterval;
  DateTime _nextFrameAt = DateTime.fromMillisecondsSinceEpoch(0);
  bool _busy = false;
  int _failures = 0;

  CameraService get _camera => ref.read(cameraServiceProvider);
  ObjectDetector get _detector => ref.read(objectDetectorProvider);
  DateTime _now() => ref.read(clockProvider)();

  @override
  DetectionState build() {
    _manager = AnnouncementManager(settings: ref.read(settingsProvider));
    ref.listen(settingsProvider, (_, next) => _manager.settings = next);
    ref.listen(voiceSupportProvider, (_, next) => _manager.voice = next.value?.effective, fireImmediately: true);
    // Privacy: the camera never keeps running in the background.
    final lifecycle = AppLifecycleListener(onPause: _onBackgrounded);
    final camera = _camera; // ref can't be used inside onDispose
    ref.onDispose(() {
      lifecycle.dispose();
      camera.stop();
    });
    return const DetectionState();
  }

  Future<Phrases> _phrases() async {
    try {
      return Phrases((await ref.read(voiceSupportProvider.future)).effective);
    } catch (_) {
      return Phrases(ref.read(settingsProvider).language);
    }
  }

  Future<void> _say(String text, {bool interrupt = false}) async {
    try {
      await ref.read(voiceSupportProvider.future);
      await ref.read(voiceServiceProvider).speak(text, interrupt: interrupt);
    } catch (e) {
      FlutterError.reportError(FlutterErrorDetails(exception: e, library: 'voice'));
    }
  }

  void _feedback({bool strong = false}) {
    final s = ref.read(settingsProvider);
    if (s.hapticsEnabled) strong ? HapticFeedback.heavyImpact() : HapticFeedback.mediumImpact();
    if (s.soundEffects) SystemSound.play(SystemSoundType.click);
  }

  Future<void> start() async {
    if (state.isActive || state.status == DetectionStatus.starting) return;
    state = state.copyWith(status: DetectionStatus.starting, clearProblem: true, stoppedInBackground: false);

    final permission = await ref.read(permissionServiceProvider).requestCamera();
    if (permission != PermissionResult.granted) {
      return _fail(switch (permission) {
        PermissionResult.permanentlyDenied => DetectionProblem.cameraPermissionBlocked,
        PermissionResult.restricted => DetectionProblem.cameraRestricted,
        _ => DetectionProblem.cameraPermissionDenied,
      });
    }
    try {
      await _detector.load();
    } on ModelUnavailableException catch (e) {
      return _fail(DetectionProblem.modelMissing, e.message);
    }
    if (state.status != DetectionStatus.starting) return; // stopped while loading
    try {
      await _camera.start(_onFrame);
    } on CameraUnavailableException catch (e) {
      return _fail(DetectionProblem.noCamera, e.message);
    }
    if (state.status != DetectionStatus.starting) {
      await _camera.stop(); // stop() was called while the camera was opening
      return;
    }
    _manager.reset();
    _recent.clear();
    _failures = 0;
    _interval = baseInterval;
    state = state.copyWith(status: DetectionStatus.running, latest: const []);
    _feedback();
    await _say((await _phrases()).started, interrupt: true);
  }

  Future<void> stop({bool announce = true}) async {
    if (state.status == DetectionStatus.idle) return;
    state = state.copyWith(status: DetectionStatus.idle, latest: const []);
    await _camera.stop();
    if (announce) {
      _feedback();
      await _say((await _phrases()).stopped, interrupt: true);
    }
  }

  Future<void> pause() async {
    if (state.status != DetectionStatus.running) return;
    state = state.copyWith(status: DetectionStatus.paused, latest: const []);
    await _camera.pauseFrames();
    _feedback();
    await _say((await _phrases()).paused, interrupt: true);
  }

  Future<void> resume() async {
    if (state.status != DetectionStatus.paused) return;
    await _camera.resumeFrames(_onFrame);
    _manager.reset();
    state = state.copyWith(status: DetectionStatus.running);
    _feedback();
    await _say((await _phrases()).resumed, interrupt: true);
  }

  Future<void> repeatLast() async {
    final last = state.lastAnnouncement;
    await _say(last?.text ?? (await _phrases()).nothingToRepeat, interrupt: true);
  }

  Future<void> stopSpeaking() => ref.read(voiceServiceProvider).stop();

  void dismissBackgroundNotice() => state = state.copyWith(stoppedInBackground: false);

  /// Objects seen in the last few seconds, best score per label+direction.
  List<Detection> recentDetections() {
    final cutoff = _now().subtract(memoryWindow);
    final best = <String, Detection>{};
    for (final (at, ds) in _recent) {
      if (at.isBefore(cutoff)) continue;
      for (final d in ds) {
        final k = '${d.label}|${d.direction.name}';
        if (d.score >= ref.read(settingsProvider).sensitivity.minConfidence &&
            (best[k] == null || best[k]!.score < d.score)) {
          best[k] = d;
        }
      }
    }
    return best.values.toList()..sort((a, b) => b.score.compareTo(a.score));
  }

  Future<void> _fail(DetectionProblem problem, [String? detail]) async {
    // Technical detail goes to the log only; the user sees a translated message.
    if (detail != null) FlutterError.reportError(FlutterErrorDetails(exception: detail, library: 'detection'));
    state = state.copyWith(status: DetectionStatus.error, problem: problem);
    final p = await _phrases();
    await _say(switch (problem) {
      DetectionProblem.cameraPermissionDenied ||
      DetectionProblem.cameraPermissionBlocked ||
      DetectionProblem.cameraRestricted => p.cameraPermission,
      DetectionProblem.noCamera => p.cameraUnavailable,
      DetectionProblem.modelMissing || DetectionProblem.detectionFailed => p.detectionFailed,
    }, interrupt: true);
  }

  void _onBackgrounded() {
    if (!state.isActive && state.status != DetectionStatus.starting) return;
    stop(announce: false);
    state = state.copyWith(stoppedInBackground: true);
  }

  /// Called for every camera frame; drops frames while busy or before the next slot.
  Future<void> _onFrame(FrameData frame) async {
    final now = _now();
    if (state.status != DetectionStatus.running || _busy || now.isBefore(_nextFrameAt)) return;
    _busy = true;
    final watch = Stopwatch()..start();
    try {
      final detections = await _detector.detect(frame, rotation: _camera.sensorOrientation);
      watch.stop();
      _failures = 0;
      // Adaptive rate: slow devices (or thermal throttling) get a longer gap, never a backlog.
      final ms = watch.elapsedMilliseconds;
      _interval = Duration(
        milliseconds: math.min(maxInterval.inMilliseconds, math.max(baseInterval.inMilliseconds, (ms * 1.5).round())),
      );
      if (state.status != DetectionStatus.running) return;
      _handle(detections, ms);
    } catch (e, st) {
      FlutterError.reportError(FlutterErrorDetails(exception: e, stack: st, library: 'detection'));
      if (++_failures >= 3) {
        await stop(announce: false);
        await _fail(DetectionProblem.detectionFailed, '$e');
      }
    } finally {
      _busy = false;
      _nextFrameAt = _now().add(_interval);
    }
  }

  void _handle(List<Detection> detections, int ms) {
    final now = _now();
    _recent
      ..add((now, detections))
      ..removeWhere((e) => now.difference(e.$1) > memoryWindow);
    final announcement = _manager.consider(detections, now);
    final minScore = ref.read(settingsProvider).sensitivity.minConfidence;
    final shown = detections.where((d) => d.score >= minScore).toList();
    state = state.copyWith(
      latest: shown,
      lastAnnouncement: announcement,
      log: announcement == null
          ? state.log
          : [DetectionLogEntry(announcement.detection, now), ...state.log.take(logLimit - 1)],
    );
    if (announcement != null) {
      if (announcement.level == HazardLevel.critical) _feedback(strong: true);
      _say(announcement.text, interrupt: announcement.interrupts);
    }
  }
}
