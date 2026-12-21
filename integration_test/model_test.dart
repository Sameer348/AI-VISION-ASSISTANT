import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:ai_vision_assistant/services/ai/frame.dart';
import 'package:ai_vision_assistant/services/ai/object_detector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'zebra_fixture.dart';

/// Runs the real bundled EfficientDet-Lite0 model through LiteRT on a device or
/// simulator: proves the asset loads, the output tensors resolve, and a real
/// photo is recognised.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<FrameData> decode(String b64) async {
    final codec = await ui.instantiateImageCodec(base64Decode(b64));
    final image = (await codec.getNextFrame()).image;
    final rgba = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!.buffer.asUint8List();
    return FrameData(
      width: image.width,
      height: image.height,
      format: PixelFormat.rgba8888,
      planes: [Plane(rgba, rowStride: image.width * 4, pixelStride: 4)],
    );
  }

  testWidgets('real model recognises a zebra, on-device', (tester) async {
    final detector = LiteRtObjectDetector();
    await tester.runAsync(() async {
      await detector.load();
      expect(detector.isReady, isTrue);
      expect(detector.supportedLabels, contains('zebra'));

      final frame = await decode(zebraJpgBase64);
      final sw = Stopwatch()..start();
      final results = await detector.detect(frame);
      sw.stop();
      // ignore: avoid_print
      print('detections: $results in ${sw.elapsedMilliseconds} ms');

      expect(results, isNotEmpty);
      expect(results.first.label, 'zebra');
      expect(results.first.score, greaterThan(0.5));
      final box = results.first.box;
      expect(box.left, inInclusiveRange(0, 1));
      expect(box.right, greaterThan(box.left));

      // A blank frame must not produce confident detections (no hallucinated objects).
      final blank = FrameData(
        width: 64,
        height: 64,
        format: PixelFormat.rgba8888,
        planes: [Plane(Uint8List(64 * 64 * 4), rowStride: 64 * 4, pixelStride: 4)],
      );
      final none = await detector.detect(blank);
      expect(none.where((d) => d.score >= 0.5), isEmpty);
      await detector.dispose();
    });
  });
}
