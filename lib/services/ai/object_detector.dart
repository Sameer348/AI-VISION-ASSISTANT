import 'dart:math' as math;
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_litert/flutter_litert.dart' show Interpreter, InterpreterOptions, TensorType;

import 'detection.dart';
import 'frame.dart';

/// Describes a bundled detection model. To swap the model, replace the two
/// asset files and update this spec (see docs/MODELS.md).
class ModelSpec {
  const ModelSpec({
    required this.name,
    required this.modelAsset,
    required this.labelsAsset,
    required this.anchorsAsset,
    required this.license,
  });

  final String name;
  final String modelAsset;
  final String labelsAsset;

  /// float32 (x_center, y_center, w, h) per anchor, from tool/extract_anchors.py.
  final String anchorsAsset;
  final String license;

  static const efficientDetLite0 = ModelSpec(
    name: 'EfficientDet-Lite0 (COCO, int8)',
    modelAsset: 'assets/models/efficientdet_lite0.tflite',
    labelsAsset: 'assets/models/efficientdet_lite0_labels.txt',
    anchorsAsset: 'assets/models/efficientdet_lite0_anchors.bin',
    license: 'Apache 2.0',
  );
}

class ModelUnavailableException implements Exception {
  const ModelUnavailableException(this.message);
  final String message;
  @override
  String toString() => message;
}

abstract class ObjectDetector {
  ModelSpec get spec;
  bool get isReady;

  /// Classes the loaded model can actually report (empty until [load]).
  List<String> get supportedLabels;

  /// Throws [ModelUnavailableException] if the model asset is missing or invalid.
  Future<void> load();

  /// Runs on a worker isolate; the UI thread only waits for the result.
  Future<List<Detection>> detect(FrameData frame, {int rotation = 0});

  Future<void> dispose();
}

/// Where the raw SSD outputs are and how to read them.
class OutputLayout {
  const OutputLayout({required this.boxes, required this.scores, required this.numClasses});

  /// Output indices: box encodings [1, N, 4] and class scores [1, N, C].
  final int boxes, scores;
  final int numClasses;

  /// Finds the box and score tensors and checks they match [anchorCount].
  static OutputLayout resolve(List<({List<int> shape})> outputs, {required int anchorCount}) {
    int? boxes, scores;
    for (var i = 0; i < outputs.length; i++) {
      final s = outputs[i].shape;
      if (s.length != 3 || s[1] != anchorCount) continue;
      if (s[2] == 4) {
        boxes = i;
      } else {
        scores = i;
      }
    }
    if (boxes == null || scores == null) {
      throw ModelUnavailableException('Model outputs are not SSD box/score tensors for $anchorCount anchors: $outputs');
    }
    return OutputLayout(boxes: boxes, scores: scores, numClasses: outputs[scores].shape[2]);
  }
}

/// Decodes raw SSD outputs (MediaPipe EfficientDet export) into [Detection]s.
///
/// Per the model's DETECTOR_METADATA: box encodings are (dy, dx, dh, dw)
/// relative to each anchor, sizes are exponential, all scales are 1, and
/// scores are already probabilities. Then a class-aware non-max suppression.
List<Detection> decodeSsd({
  required Float32List boxes,
  required Float32List scores,
  required Float32List anchors,
  required int numClasses,
  required List<String> labels,
  double minScore = 0.3,
  double iouThreshold = 0.5,
  int maxResults = 10,
}) {
  final n = anchors.length ~/ 4;
  final candidates = <Detection>[];
  for (var i = 0; i < n; i++) {
    var best = -1;
    var bestScore = minScore;
    final row = i * numClasses;
    for (var c = 0; c < numClasses; c++) {
      final v = scores[row + c];
      if (v >= bestScore && c < labels.length && labels[c] != '???' && labels[c].isNotEmpty) {
        bestScore = v;
        best = c;
      }
    }
    if (best < 0 || !bestScore.isFinite) continue;
    final ax = anchors[i * 4], ay = anchors[i * 4 + 1], aw = anchors[i * 4 + 2], ah = anchors[i * 4 + 3];
    final yc = boxes[i * 4] * ah + ay;
    final xc = boxes[i * 4 + 1] * aw + ax;
    final h = math.exp(boxes[i * 4 + 2]) * ah;
    final w = math.exp(boxes[i * 4 + 3]) * aw;
    double clamp(double v) => v.isFinite ? v.clamp(0.0, 1.0) : 0;
    final r = Rect.fromLTRB(clamp(xc - w / 2), clamp(yc - h / 2), clamp(xc + w / 2), clamp(yc + h / 2));
    if (r.width <= 0 || r.height <= 0) continue;
    candidates.add(Detection(label: labels[best], score: bestScore, box: r));
  }
  candidates.sort((a, b) => b.score.compareTo(a.score));

  final kept = <Detection>[];
  for (final d in candidates) {
    if (kept.length == maxResults) break;
    if (kept.any((k) => k.label == d.label && _iou(k.box, d.box) > iouThreshold)) continue;
    kept.add(d);
  }
  return kept;
}

double _iou(Rect a, Rect b) {
  final i = a.intersect(b);
  if (i.width <= 0 || i.height <= 0) return 0;
  final inter = i.width * i.height;
  return inter / (a.width * a.height + b.width * b.height - inter);
}

/// On-device detector backed by LiteRT (flutter_litert). Pre-processing and
/// inference both run in a short-lived worker isolate that borrows the
/// interpreter by address, so a frame never blocks the UI thread.
class LiteRtObjectDetector implements ObjectDetector {
  LiteRtObjectDetector({this.spec = ModelSpec.efficientDetLite0});

  @override
  final ModelSpec spec;

  Interpreter? _interpreter;
  late List<String> _labels;
  late Float32List _anchors;
  late int _inputSize;
  late bool _floatInput;
  late OutputLayout _layout;
  Future<List<Detection>>? _inFlight;

  @override
  bool get isReady => _interpreter != null;

  @override
  List<String> get supportedLabels =>
      isReady ? _labels.where((l) => l.isNotEmpty && l != '???').toSet().toList() : const [];

  @override
  Future<void> load() async {
    if (isReady) return;
    final Uint8List bytes;
    final String labelsText;
    final Float32List anchors;
    try {
      bytes = (await rootBundle.load(spec.modelAsset)).buffer.asUint8List();
      labelsText = await rootBundle.loadString(spec.labelsAsset);
      final a = await rootBundle.load(spec.anchorsAsset);
      anchors = Uint8List.fromList(a.buffer.asUint8List(a.offsetInBytes, a.lengthInBytes)).buffer.asFloat32List();
    } catch (_) {
      throw ModelUnavailableException('Model file ${spec.modelAsset} is not installed.');
    }
    final interpreter = Interpreter.fromBuffer(bytes, options: InterpreterOptions()..threads = 2);
    try {
      final input = interpreter.getInputTensor(0);
      final shape = input.shape; // [1, h, w, 3]
      if (shape.length != 4 || shape[1] != shape[2] || shape[3] != 3) {
        throw const ModelUnavailableException('Model input must be a square RGB image.');
      }
      _inputSize = shape[1];
      _floatInput = input.type == TensorType.float32;
      _layout = OutputLayout.resolve([
        for (final t in interpreter.getOutputTensors()) (shape: t.shape),
      ], anchorCount: anchors.length ~/ 4);
      _labels = labelsText.split('\n').map((l) => l.trim()).toList();
      _anchors = anchors;
      _interpreter = interpreter;
    } catch (_) {
      interpreter.close();
      rethrow;
    }
  }

  @override
  Future<List<Detection>> detect(FrameData frame, {int rotation = 0}) {
    final interpreter = _interpreter;
    if (interpreter == null) throw const ModelUnavailableException('Model is not loaded.');
    if (_inFlight != null) throw StateError('detect() called while a frame is still being processed');
    final job = _Job(
      address: interpreter.address,
      frame: frame,
      rotation: rotation,
      inputSize: _inputSize,
      floatInput: _floatInput,
      layout: _layout,
      labels: _labels,
      anchors: _anchors,
    );
    final future = Isolate.run(() => _runJob(job));
    _inFlight = future;
    return future.whenComplete(() => _inFlight = null);
  }

  @override
  Future<void> dispose() async {
    // Never free the interpreter while a worker is still using it.
    await _inFlight?.catchError((_) => <Detection>[]);
    _interpreter?.close();
    _interpreter = null;
  }
}

class _Job {
  const _Job({
    required this.address,
    required this.frame,
    required this.rotation,
    required this.inputSize,
    required this.floatInput,
    required this.layout,
    required this.labels,
    required this.anchors,
  });
  final int address;
  final FrameData frame;
  final int rotation;
  final int inputSize;
  final bool floatInput;
  final OutputLayout layout;
  final List<String> labels;
  final Float32List anchors;
}

List<Detection> _runJob(_Job job) {
  final rgb = toModelInput(job.frame, job.inputSize, rotation: job.rotation);
  return runInference(
    Interpreter.fromAddress(job.address),
    rgb,
    floatInput: job.floatInput,
    layout: job.layout,
    labels: job.labels,
    anchors: job.anchors,
  );
}

/// Shared by the worker and the integration test: feeds one RGB image and decodes the outputs.
List<Detection> runInference(
  Interpreter interpreter,
  Uint8List rgb, {
  required bool floatInput,
  required OutputLayout layout,
  required List<String> labels,
  required Float32List anchors,
}) {
  final input = interpreter.getInputTensor(0);
  if (floatInput) {
    final f = Float32List(rgb.length);
    for (var i = 0; i < rgb.length; i++) {
      f[i] = rgb[i] / 255.0;
    }
    input.data = f.buffer.asUint8List();
  } else {
    input.data = rgb;
  }
  interpreter.invoke();
  Float32List read(int i) {
    final t = interpreter.getOutputTensor(i);
    final bytes = t.data;
    if (t.type == TensorType.float32) {
      // Copy first: the tensor view may not be 4-byte aligned.
      return Uint8List.fromList(bytes).buffer.asFloat32List();
    }
    // Quantized output: real = (q - zeroPoint) * scale.
    final q = t.params;
    final List<int> raw = t.type == TensorType.int8 ? Int8List.fromList(bytes) : bytes;
    return Float32List.fromList([for (final v in raw) (v - q.zeroPoint) * q.scale]);
  }

  return decodeSsd(
    boxes: read(layout.boxes),
    scores: read(layout.scores),
    anchors: anchors,
    numClasses: layout.numClasses,
    labels: labels,
  );
}
