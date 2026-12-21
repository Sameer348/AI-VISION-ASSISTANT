# Models

## Installed: EfficientDet-Lite0 (int8, COCO)

| | |
|---|---|
| File | `assets/models/efficientdet_lite0.tflite` |
| Source | `https://storage.googleapis.com/mediapipe-models/object_detector/efficientdet_lite0/int8/latest/efficientdet_lite0.tflite` |
| SHA-256 | `0720bf247bd76e6594ea28fa9c6f7c5242be774818997dbbeffc4da460c723bb` |
| Licence | Apache 2.0 |
| Input | uint8 RGB, 320 × 320 |
| Outputs | raw SSD: box encodings `[1, 19206, 4]`, class scores `[1, 19206, 90]` |
| Labels | `efficientdet_lite0_labels.txt`, 90 lines, `???` marks unused COCO ids |
| Anchors | `efficientdet_lite0_anchors.bin`, 19206 × (x, y, w, h) float32 |

The model has no built-in post-processing. Anchors and decoding settings come
from the model's own `DETECTOR_METADATA`; `tool/extract_anchors.py` writes
the anchors file. Decoding (`decodeSsd` in `lib/services/ai/object_detector.dart`):
centre offsets scaled by anchor size, exponential width/height, scores used as
probabilities, then class-aware non-max suppression (IoU 0.5, top 10).

**Checked on the iOS Simulator** (`integration_test/model_test.dart`): a zebra
photo gives `zebra 96 %` in about 40 ms; a blank frame gives nothing above 50 %.

If you replace the model, rerun:

```bash
python3 tool/extract_anchors.py assets/models/<model>.tflite assets/models/<model>_anchors.bin
```

then update `ModelSpec` and run the integration test on a device.

## What it can and cannot do

Recognises the 80 COCO classes, e.g. person, bicycle, car, motorcycle, bus,
truck, traffic light, stop sign, bench, dog, cat, chair, couch, bed, dining
table, potted plant, bottle, cup, cell phone.

Does **not** detect, and the app says so in Help and Settings:

- stairs and steps
- potholes and kerbs
- doors and walls
- traffic signs other than stop signs and traffic lights
- distance: no depth sensor or depth model is used, so distance is never
  estimated. "May block your path" is based only on box size and position.

## Directions and hazards

- Direction: the frame is split into thirds by the box centre (left / ahead / right).
- Critical: a vehicle that is in the path and large.
- Caution: other vehicles, animals in the path, large people or obstacles in the path.
- Only critical alerts interrupt speech. Each object/direction pair needs two
  consecutive frames before it is announced, which cuts flicker.

## Specialist hazard models (future)

Stairs, potholes and doors each need their own trained **and validated**
model. Requirements before adding one:

1. Licence compatible with app-store distribution (Apache/MIT/BSD; not AGPL).
2. Measured precision and recall on real street footage from the target
   cities, in daylight, low light and rain.
3. A false-negative rate the safety review accepts, plus wording that says
   "may" rather than stating certainty.
4. Integration as a separate `Capability` that flips to available only when
   the model file is present and its integration test passes.
