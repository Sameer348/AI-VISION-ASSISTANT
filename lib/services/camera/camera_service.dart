import 'dart:async';
import 'dart:io' show Platform;

import 'package:camera/camera.dart' hide Plane;
import 'package:wakelock_plus/wakelock_plus.dart';

import '../ai/frame.dart';

/// Frame callback; may return a Future so callers (and tests) can await processing.
typedef FrameHandler = FutureOr<void> Function(FrameData frame);

class CameraUnavailableException implements Exception {
  const CameraUnavailableException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Owns the back camera. Audio is never recorded (enableAudio: false).
abstract class CameraService {
  /// Set while the camera is open; used by the preview widget.
  CameraController? get controller;

  /// Degrees the sensor image must be rotated clockwise to be upright.
  int get sensorOrientation;

  bool get isOpen;

  /// Opens the back camera and starts delivering frames to [onFrame].
  /// Throws [CameraUnavailableException] when there is no usable camera.
  Future<void> start(FrameHandler onFrame);

  /// Stops frames but keeps the camera open (pause).
  Future<void> pauseFrames();
  Future<void> resumeFrames(FrameHandler onFrame);

  /// Stops frames and releases the camera completely.
  Future<void> stop();
}

class PluginCameraService implements CameraService {
  CameraController? _controller;
  int _orientation = 90;

  @override
  CameraController? get controller => _controller;

  @override
  int get sensorOrientation => _orientation;

  @override
  bool get isOpen => _controller?.value.isInitialized ?? false;

  @override
  Future<void> start(FrameHandler onFrame) async {
    if (isOpen) return;
    final List<CameraDescription> cameras;
    try {
      cameras = await availableCameras();
    } on CameraException catch (e) {
      throw CameraUnavailableException('Camera could not be listed: ${e.description ?? e.code}');
    }
    if (cameras.isEmpty) throw const CameraUnavailableException('This device has no camera available.');
    final back = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.back, orElse: () => cameras.first);
    _orientation = back.sensorOrientation;

    // Medium (~480p) is plenty: frames are downsampled to the model's 320px input anyway.
    final controller = CameraController(
      back,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.yuv420 : ImageFormatGroup.bgra8888,
    );
    try {
      await controller.initialize();
      await controller.startImageStream((img) => onFrame(_copy(img)));
    } on CameraException catch (e) {
      await controller.dispose();
      throw CameraUnavailableException(switch (e.code) {
        'CameraAccessDenied' || 'CameraAccessDeniedWithoutPrompt' => 'Camera permission is denied.',
        'CameraAccessRestricted' => 'Camera access is restricted on this device.',
        _ => 'The camera could not start: ${e.description ?? e.code}',
      });
    }
    _controller = controller;
    await WakelockPlus.enable(); // keep the screen on while monitoring
  }

  @override
  Future<void> pauseFrames() async {
    final c = _controller;
    if (c != null && c.value.isStreamingImages) await c.stopImageStream();
  }

  @override
  Future<void> resumeFrames(FrameHandler onFrame) async {
    final c = _controller;
    if (c != null && !c.value.isStreamingImages) await c.startImageStream((img) => onFrame(_copy(img)));
  }

  @override
  Future<void> stop() async {
    final c = _controller;
    _controller = null;
    await WakelockPlus.disable();
    if (c == null) return;
    try {
      if (c.value.isStreamingImages) await c.stopImageStream();
    } on CameraException {
      // Already stopped by the platform (e.g. interrupted); disposing below still releases it.
    }
    await c.dispose();
  }

  static FrameData _copy(CameraImage img) => FrameData(
    width: img.width,
    height: img.height,
    format: img.format.group == ImageFormatGroup.bgra8888 ? PixelFormat.bgra8888 : PixelFormat.yuv420,
    planes: [for (final p in img.planes) Plane(p.bytes, rowStride: p.bytesPerRow, pixelStride: p.bytesPerPixel ?? 1)],
  );
}
