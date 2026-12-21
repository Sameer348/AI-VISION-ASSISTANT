import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'package:ai_vision_assistant/services/ai/detection.dart';
import 'package:ai_vision_assistant/services/ai/labels.dart';
import 'package:ai_vision_assistant/services/ai/frame.dart';
import 'package:ai_vision_assistant/services/ai/object_detector.dart';
import 'package:flutter_test/flutter_test.dart';

Detection det(String label, double l, double t, double r, double b, {double score = 0.9}) =>
    Detection(label: label, score: score, box: Rect.fromLTRB(l, t, r, b));

void main() {
  group('direction', () {
    test('splits the frame into thirds by box centre', () {
      expect(det('chair', 0.0, 0, 0.3, 1).direction, Direction.left);
      expect(det('chair', 0.35, 0, 0.65, 1).direction, Direction.center);
      expect(det('chair', 0.7, 0, 1.0, 1).direction, Direction.right);
    });

    test('boundaries: exactly one third is center, just under is left', () {
      expect(Direction.fromBox(const Rect.fromLTRB(0.3, 0, 0.3666, 1)), Direction.left);
      expect(Direction.fromBox(const Rect.fromLTRB(0.3, 0, 0.3667, 1)), Direction.center);
    });
  });

  group('hazard level', () {
    test('a large vehicle in the path is critical; a small or side one is caution', () {
      expect(det('car', 0.3, 0.2, 0.8, 0.7).level, HazardLevel.critical);
      expect(det('car', 0.45, 0.45, 0.55, 0.55).level, HazardLevel.caution);
      expect(det('car', 0.8, 0.2, 1.0, 0.9).level, HazardLevel.caution);
    });

    test('large obstacle in path may block it; small or side ones do not', () {
      expect(det('chair', 0.25, 0.3, 0.75, 0.8).mayBlockPath, isTrue);
      expect(det('chair', 0.45, 0.45, 0.55, 0.55).mayBlockPath, isFalse);
      expect(det('chair', 0.7, 0.0, 1.0, 1.0).mayBlockPath, isFalse);
    });

    test('everyday objects are only informational and not navigation relevant', () {
      expect(det('cup', 0.3, 0.3, 0.7, 0.7).level, HazardLevel.info);
      expect(isNavigationRelevant('cup'), isFalse);
      expect(isNavigationRelevant('person'), isTrue);
    });

    test('every model label has an Urdu name', () {
      for (final l in ['person', 'car', 'chair', 'dog', 'stop sign', 'toothbrush']) {
        expect(urduLabels[l], isNotNull, reason: l);
      }
    });
  });

  group('decodeSsd', () {
    final labels = ['person', '???', 'car'];
    // Two anchors (x_center, y_center, w, h).
    final anchors = Float32List.fromList([0.25, 0.5, 0.2, 0.4, 0.75, 0.5, 0.2, 0.2]);

    test('decodes anchor-relative boxes with exponential size and keeps the best class', () {
      final out = decodeSsd(
        // anchor 0: shifted right by half its width, double height; anchor 1: unchanged
        boxes: Float32List.fromList([0, 0.5, math.log(2), 0, 0, 0, 0, 0]),
        scores: Float32List.fromList([0.9, 0.95, 0.1, 0.2, 0.1, 0.6]),
        anchors: anchors,
        numClasses: 3,
        labels: labels,
      );
      // anchor 0's top score is the '???' class, so 'person' (0.9) is used instead
      expect(out.map((d) => d.label), ['person', 'car']);
      final b = out.first.box;
      expect(
        [b.left, b.top, b.right, b.bottom],
        [
          for (final v in [0.25, 0.1, 0.45, 0.9]) closeTo(v, 1e-5),
        ],
      );
    });

    test('drops low scores and NaN, clamps boxes into the frame', () {
      final out = decodeSsd(
        boxes: Float32List.fromList([0, 0, 3, 3, 0, 0, 0, 0]),
        scores: Float32List.fromList([0.9, 0, 0, double.nan, 0, 0.2]),
        anchors: anchors,
        numClasses: 3,
        labels: labels,
      );
      expect(out, hasLength(1));
      expect(out.single.box, const Rect.fromLTRB(0, 0, 1, 1));
    });

    test('non-max suppression merges overlapping boxes of one class, keeps other classes', () {
      final same = Float32List.fromList([0.5, 0.5, 0.4, 0.4, 0.52, 0.5, 0.4, 0.4]);
      final out = decodeSsd(
        boxes: Float32List(8),
        scores: Float32List.fromList([0.8, 0, 0, 0.7, 0, 0]),
        anchors: same,
        numClasses: 3,
        labels: labels,
      );
      expect(out, hasLength(1));
      expect(out.single.score, closeTo(0.8, 1e-6));

      final mixed = decodeSsd(
        boxes: Float32List(8),
        scores: Float32List.fromList([0.8, 0, 0, 0, 0, 0.7]),
        anchors: same,
        numClasses: 3,
        labels: labels,
      );
      expect(mixed.map((d) => d.label), ['person', 'car']);
    });

    test('output layout finds box and score tensors by shape', () {
      final l = OutputLayout.resolve([
        (shape: [1, 19206, 90]),
        (shape: [1, 19206, 4]),
      ], anchorCount: 19206);
      expect([l.boxes, l.scores, l.numClasses], [1, 0, 90]);
    });

    test('outputs that do not match the anchors are rejected, not guessed', () {
      expect(
        () => OutputLayout.resolve([
          (shape: [1, 25, 4]),
          (shape: [1, 25]),
        ], anchorCount: 19206),
        throwsA(isA<ModelUnavailableException>()),
      );
    });
  });

  group('frame conversion', () {
    // 4x2 BGRA test image: left half red, right half blue.
    FrameData bgra() {
      final b = Uint8List(4 * 2 * 4);
      for (var y = 0; y < 2; y++) {
        for (var x = 0; x < 4; x++) {
          final i = (y * 4 + x) * 4;
          if (x < 2) {
            b[i + 2] = 255; // R
          } else {
            b[i] = 255; // B
          }
          b[i + 3] = 255;
        }
      }
      return FrameData(width: 4, height: 2, format: PixelFormat.bgra8888, planes: [Plane(b, rowStride: 16)]);
    }

    List<int> px(Uint8List rgb, int size, int x, int y) => rgb.sublist((y * size + x) * 3, (y * size + x) * 3 + 3);

    test('BGRA is swapped to RGB and resized', () {
      final out = toModelInput(bgra(), 4);
      expect(px(out, 4, 0, 0), [255, 0, 0]);
      expect(px(out, 4, 3, 3), [0, 0, 255]);
    });

    test('rotation 90 turns the sensor left half into the top half', () {
      final out = toModelInput(bgra(), 4, rotation: 90);
      expect(px(out, 4, 0, 0), [255, 0, 0]); // top
      expect(px(out, 4, 0, 3), [0, 0, 255]); // bottom
    });

    test('YUV420 with padded rows and NV21-style interleaved chroma', () {
      // 2x2 mid-grey Y (128) with neutral chroma (128) -> grey RGB; rowStride padded to 8.
      final y = Uint8List(16)..fillRange(0, 16, 128);
      final u = Uint8List(8)..fillRange(0, 8, 128);
      final v = Uint8List(8)..fillRange(0, 8, 128);
      final f = FrameData(
        width: 2,
        height: 2,
        format: PixelFormat.yuv420,
        planes: [
          Plane(y, rowStride: 8),
          Plane(u, rowStride: 8, pixelStride: 2),
          Plane(v, rowStride: 8, pixelStride: 2),
        ],
      );
      expect(px(toModelInput(f, 2), 2, 1, 1), [128, 128, 128]);
    });

    test('YUV: strong V gives red, strong U gives blue', () {
      FrameData f(int u, int v) => FrameData(
        width: 2,
        height: 2,
        format: PixelFormat.yuv420,
        planes: [
          Plane(Uint8List(4)..fillRange(0, 4, 128), rowStride: 2),
          Plane(Uint8List.fromList([u]), rowStride: 1),
          Plane(Uint8List.fromList([v]), rowStride: 1),
        ],
      );
      final red = px(toModelInput(f(128, 255), 2), 2, 0, 0);
      expect(red[0], greaterThan(200));
      final blue = px(toModelInput(f(255, 128), 2), 2, 0, 0);
      expect(blue[2], greaterThan(200));
    });
  });
}
