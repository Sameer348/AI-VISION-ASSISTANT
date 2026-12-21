# AI Vision Assistant

An assistive Flutter app (iOS + Android) for blind and visually impaired people.
The camera looks ahead, an on-device AI model recognises everyday objects, and
the app speaks what it sees and which side it is on: left, ahead or right.

It is an aid, **not** a replacement for a white cane, a guide dog or
orientation and mobility training.

<p>
  <img src="store/ios/screenshots/iphone_6.9/01.png" width="150" alt="Home: Start Detection">
  <img src="store/ios/screenshots/iphone_6.9/02.png" width="150" alt="Voice assistant">
  <img src="store/ios/screenshots/iphone_6.9/03.png" width="150" alt="Language settings">
  <img src="store/ios/screenshots/iphone_6.9/04.png" width="150" alt="Urdu home screen">
  <img src="store/ios/screenshots/iphone_6.9/05.png" width="150" alt="Obstacles first">
  <img src="store/ios/screenshots/iphone_6.9/06.png" width="150" alt="Help and safety">
</p>

## Download

| | |
|---|---|
| Android APK (install on a phone) | [Releases → AIVisionAssistant-1.0.0.apk](https://github.com/Sameer348/AI-VISION-ASSISTANT/releases/latest) |
| Android App Bundle (Google Play) | [Releases → AIVisionAssistant-1.0.0.aab](https://github.com/Sameer348/AI-VISION-ASSISTANT/releases/latest) |
| Package / bundle id | `com.aivision.blindassist.objectdetector` |
| Privacy policy | https://sameer348.github.io/AI-VISION-ASSISTANT/ |

Tested in release mode on a Samsung Galaxy S10 (Android 12): onboarding,
live camera preview and on-device detection.

## What it does

- **Live detection**, fully offline. EfficientDet-Lite0 (80 COCO object types:
  people, vehicles, chairs, tables, animals, traffic lights and more) runs on the phone.
- **Direction**: each object is placed left, ahead or right of the user.
- **Hazard priority**: vehicles in the path are urgent and interrupt other speech.
  Large people or obstacles in the path are announced as "may block your path".
- **Honest limits**: the app never claims a path is clear and never gives a
  distance. Stairs, potholes, doors, walls and most traffic signs are marked
  as unsupported (see [docs/MODELS.md](docs/MODELS.md)).
- **Voice**: alerts and answers in **Urdu, English, Hindi or Spanish**. If the
  phone has no voice for the chosen language, the app says so and uses English.
- **Voice commands** (push-to-talk): "What is in front of me?", "Is the path
  clear?", "What is on my left/right?", "Describe my surroundings",
  "Repeat last alert", "Stop speaking", "Start/stop detection", in all four languages.
- **App language**: screens in English, Urdu (right-to-left), Hindi or Spanish,
  or the phone's language.
- **Accessibility**: VoiceOver/TalkBack labels, live regions, 56–72 pt targets,
  Dynamic Type up to 200 %, haptics, high contrast, light/dark themes.
- **Privacy**: camera only while detection runs, microphone only during a voice
  command, camera stops when the app leaves the screen, nothing uploaded, no
  account, no analytics, no ads. See [docs/PRIVACY_POLICY.md](docs/PRIVACY_POLICY.md).

## No paid AI

Every dependency is free and open source, with no API key and no subscription.
The model is bundled in the app. Full table: [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md).

## Project layout

```
lib/
  app/            theme, routes, MaterialApp
  core/           permissions, accessibility feedback
  features/       splash, onboarding, home, camera, detection results,
                  voice assistant, settings, help (screens + Riverpod controllers)
  services/
    ai/           frame conversion, LiteRT detector + SSD decoding, directions,
                  hazard levels, object names per language
    announcements/ what to say and when (priority, de-duplication, cooldowns)
    camera/ speech/ storage/
  l10n/           ARB translations (en, ur, hi, es); code is generated
assets/models/    EfficientDet-Lite0 model, labels, anchors
tool/             icon generator, anchor extractor
```

## Run

```bash
flutter pub get
flutter run
```

The iOS Simulator has no camera: detection shows "No usable camera". Use a
real iPhone or Android phone to try live detection.

## Test

```bash
flutter test
```

```bash
flutter test integration_test/model_test.dart -d <device-id>
```

The integration test runs the real model on a device or simulator and checks
that a zebra photo is recognised and a blank frame gives no confident detections.
Manual device checks: [docs/TESTING.md](docs/TESTING.md).

## Release

Signing, store checklists, TestFlight and closed testing: [docs/RELEASE.md](docs/RELEASE.md).
Store text, data-safety answers and captioned screenshots: [store/STORE_LISTING.md](store/STORE_LISTING.md).
