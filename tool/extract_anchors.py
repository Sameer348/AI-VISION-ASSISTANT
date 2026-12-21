"""Extracts the SSD anchors that MediaPipe stores in an object-detector model's
DETECTOR_METADATA and writes them as little-endian float32
(x_center, y_center, width, height) per anchor, in model output order.

    python3 tool/extract_anchors.py assets/models/efficientdet_lite0.tflite \
        assets/models/efficientdet_lite0_anchors.bin

Standard library only. Rerun whenever the model file changes.
"""
import array
import struct
import sys


def main(model_path, out_path):
    d = open(model_path, 'rb').read()
    u32 = lambda b, o: struct.unpack_from('<I', b, o)[0]

    # The custom-metadata table holds {name: "DETECTOR_METADATA", data: [ubyte]}.
    name_len_pos = d.find(b'DETECTOR_METADATA') - 4
    ref = next(p for p in range(0, len(d) - 4, 4) if p + u32(d, p) == name_len_pos)
    data = ref - 4 + u32(d, ref - 4)
    blob = d[data + 4:data + 4 + u32(d, data)]

    b = blob
    i32 = lambda o: struct.unpack_from('<i', b, o)[0]
    u16 = lambda o: struct.unpack_from('<H', b, o)[0]
    f32 = lambda o: struct.unpack_from('<f', b, o)[0]
    deref = lambda p: p + u32(b, p)

    def fields(t):
        vt = t - i32(t)
        return [(t + u16(vt + 4 + 2 * k)) if u16(vt + 4 + 2 * k) else None for k in range((u16(vt) - 4) // 2)]

    # ObjectDetectorOptions{1: ssd_anchors_options{0: fixed_anchors_schema{0: [FixedAnchor]}}}
    root = u32(b, 0)
    ssd = deref(fields(root)[1])
    schema = deref(fields(ssd)[0])
    vec = deref(fields(schema)[0])
    out = array.array('f')
    for i in range(u32(b, vec)):
        anchor = deref(vec + 4 + 4 * i)
        out.extend(f32(p) if p is not None else 0.0 for p in (fields(anchor) + [None] * 4)[:4])
    if sys.byteorder != 'little':
        out.byteswap()
    open(out_path, 'wb').write(out.tobytes())
    print(f'{len(out) // 4} anchors -> {out_path}')


if __name__ == '__main__':
    main(*sys.argv[1:3])
