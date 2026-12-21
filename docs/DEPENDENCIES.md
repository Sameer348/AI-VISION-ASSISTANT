# Dependencies

Rule for this project: no paid AI, no API keys, no subscriptions, no cloud
inference. Every package below is free and open source.

| Package | Purpose | Free/Paid | Open source (licence) | API key | Subscription | Notes |
|---|---|---|---|---|---|---|
| flutter_riverpod | State management | Free | Yes (MIT) | No | No | |
| shared_preferences | Saves settings on the device | Free | Yes (BSD-3) | No | No | |
| camera | Back camera preview and frames | Free | Yes (BSD-3) | No | No | Official Flutter plugin |
| permission_handler | Camera / microphone permission | Free | Yes (MIT) | No | No | Only camera, mic, speech compiled in on iOS |
| flutter_litert | On-device inference (LiteRT, formerly TensorFlow Lite) | Free | Yes (Apache 2.0) | No | No | Replaces the discontinued tflite_flutter |
| flutter_tts | Speaks alerts with the phone's own voices | Free | Yes (MIT) | No | No | Uses OS text-to-speech |
| speech_to_text | Voice commands | Free | Yes (BSD-3) | No | No | Uses the OS recogniser (Apple / Google); see privacy note |
| wakelock_plus | Keeps the screen on while detecting | Free | Yes (BSD-3) | No | No | |
| flutter_localizations, intl | UI translations | Free | Yes (BSD-3) | No | No | Flutter SDK |
| flutter_launcher_icons (dev) | Generates app icons | Free | Yes (MIT) | No | No | Build-time only |
| integration_test, flutter_test, flutter_lints (dev) | Tests and lints | Free | Yes (BSD-3) | No | No | Flutter SDK |

## AI model

| Model | Source | Licence | Size | Paid | API key |
|---|---|---|---|---|---|
| EfficientDet-Lite0, int8, COCO | Google MediaPipe model storage | Apache 2.0 | 4.6 MB | No | No |

Details, accuracy limits and how to swap models: [MODELS.md](MODELS.md).

## Free alternatives considered

- **Google ML Kit object detection**: free, but its base model knows only five
  coarse categories, not chairs, cars or people.
- **YOLO models (Ultralytics)**: AGPL-3.0, which would force the whole app to be
  open-sourced; avoided.
- **Cloud vision APIs**: paid and upload images; ruled out.
