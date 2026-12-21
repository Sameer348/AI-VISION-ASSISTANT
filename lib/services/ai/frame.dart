import 'dart:typed_data';

enum PixelFormat { yuv420, bgra8888, rgba8888 }

class Plane {
  const Plane(this.bytes, {required this.rowStride, this.pixelStride = 1});
  final Uint8List bytes;
  final int rowStride;
  final int pixelStride;
}

/// A camera frame copied out of the camera plugin so it can be sent to a worker isolate.
class FrameData {
  const FrameData({required this.width, required this.height, required this.format, required this.planes});

  final int width;
  final int height;
  final PixelFormat format;
  final List<Plane> planes;
}

/// Converts a frame to a `size x size` RGB byte buffer (the model input),
/// rotating it upright by [rotation] degrees clockwise (the sensor orientation).
///
/// Nearest-neighbour sampling straight from the source planes: no full-size
/// RGB copy is ever made, so only size*size pixels are touched per frame.
Uint8List toModelInput(FrameData f, int size, {int rotation = 0}) {
  final out = Uint8List(size * size * 3);
  final rot = ((rotation % 360) + 360) % 360;
  final upW = rot == 90 || rot == 270 ? f.height : f.width;
  final upH = rot == 90 || rot == 270 ? f.width : f.height;

  var o = 0;
  for (var oy = 0; oy < size; oy++) {
    final uy = (oy * upH) ~/ size;
    for (var ox = 0; ox < size; ox++) {
      final ux = (ox * upW) ~/ size;
      // Map the upright pixel (ux, uy) back to sensor coordinates (sx, sy).
      final (sx, sy) = switch (rot) {
        90 => (uy, f.height - 1 - ux),
        180 => (f.width - 1 - ux, f.height - 1 - uy),
        270 => (f.width - 1 - uy, ux),
        _ => (ux, uy),
      };
      switch (f.format) {
        case PixelFormat.yuv420:
          _yuvToRgb(f, sx, sy, out, o);
        case PixelFormat.bgra8888:
          final p = f.planes[0];
          final i = sy * p.rowStride + sx * 4;
          out[o] = p.bytes[i + 2];
          out[o + 1] = p.bytes[i + 1];
          out[o + 2] = p.bytes[i];
        case PixelFormat.rgba8888:
          final p = f.planes[0];
          final i = sy * p.rowStride + sx * 4;
          out[o] = p.bytes[i];
          out[o + 1] = p.bytes[i + 1];
          out[o + 2] = p.bytes[i + 2];
      }
      o += 3;
    }
  }
  return out;
}

void _yuvToRgb(FrameData f, int x, int y, Uint8List out, int o) {
  final yp = f.planes[0];
  final yy = yp.bytes[y * yp.rowStride + x];
  int u, v;
  if (f.planes.length >= 3) {
    // I420 (pixelStride 1) or NV21/NV12 exposed as separate U/V planes (pixelStride 2).
    final up = f.planes[1], vp = f.planes[2];
    final cx = x >> 1, cy = y >> 1;
    u = up.bytes[cy * up.rowStride + cx * up.pixelStride];
    v = vp.bytes[cy * vp.rowStride + cx * vp.pixelStride];
  } else {
    // NV12: one interleaved UV plane.
    final uv = f.planes[1];
    final i = (y >> 1) * uv.rowStride + (x >> 1) * 2;
    u = uv.bytes[i];
    v = uv.bytes[i + 1];
  }
  // BT.601 full-range integer conversion.
  final c = yy, d = u - 128, e = v - 128;
  out[o] = _clamp(c + ((359 * e) >> 8));
  out[o + 1] = _clamp(c - ((88 * d + 183 * e) >> 8));
  out[o + 2] = _clamp(c + ((454 * d) >> 8));
}

int _clamp(int v) => v < 0 ? 0 : (v > 255 ? 255 : v);
