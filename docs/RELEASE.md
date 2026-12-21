# Release guide

Nothing here has been submitted. Store approval is never guaranteed; an
assistive app for blind users will get careful review of its safety claims.

## Identity

| | |
|---|---|
| Name on device | AI Vision |
| Store name | AI Vision Assistant (check availability) |
| iOS bundle id | `com.aivision.blindassist.objectdetector` |
| Android application id | `com.aivision.blindassist.objectdetector` |
| Version | `pubspec.yaml` → `version: 1.0.0+1` (raise the `+build` for every upload) |
| Minimum OS | iOS 15, Android per Flutter default (API 24) |
| Orientation | Portrait only (directions assume an upright phone) |

## Android signing

1. Create a keystore once and back it up somewhere safe (losing it means you
   can never update the app):

   ```bash
   keytool -genkey -v -keystore ~/ai-vision-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```

2. Create `android/key.properties` (git-ignored):

   ```
   storeFile=/Users/<you>/ai-vision-upload.jks
   storePassword=...
   keyAlias=upload
   keyPassword=...
   ```

3. Build: `flutter build appbundle --release` → `build/app/outputs/bundle/release/app-release.aab`.
   Without `key.properties` the build falls back to debug keys, which Play rejects.

R8 keep rules for LiteRT are in `android/app/proguard-rules.pro`. Test the
release build on a phone before uploading: start detection and confirm alerts.

## iOS signing and archive

1. Register the bundle id in the Apple Developer portal.
2. Open `ios/Runner.xcworkspace`, select the Runner target → Signing &
   Capabilities → your team, automatic signing.
3. `flutter build ipa --release`, or Xcode → Product → Archive → Distribute → App Store Connect.

## App Store Connect checklist

- [ ] App record created; primary language English; also add Urdu, Hindi and Spanish localizations of the listing (texts in store/STORE_LISTING.md).
- [ ] Category: Utilities (primary), Navigation (secondary). Play: Tools.
- [ ] Age rating: 4+.
- [ ] **Availability: exclude China mainland.**
- [ ] Privacy policy URL (host `docs/PRIVACY_POLICY.md`, e.g. on GitHub Pages) and a support URL.
- [ ] App Privacy: "Data Not Collected". Note that speech recognition is performed by Apple.
- [ ] Encryption: `ITSAppUsesNonExemptEncryption = NO` is already in Info.plist.
- [ ] Screenshots for 6.9" and 6.5" iPhone, and 13" iPad (ready in store/ios/screenshots).
- [ ] Review notes: explain that the app needs a real camera; give two
      voice commands to try; state that it is an assistive aid and never claims
      a path is clear.
- [ ] Accessibility Nutrition Labels: VoiceOver, Larger Text, Dark Interface,
      Sufficient Contrast, Reduced Motion (all supported; verify on device first).

## Google Play checklist

- [ ] App created; default language English; add ur, hi and es store listings.
- [ ] Data safety: no data collected or shared. The microphone is used for voice commands processed by the device's speech service.
- [ ] Permissions declaration: CAMERA (core feature), RECORD_AUDIO (voice commands).
- [ ] Content rating questionnaire (expect "Everyone").
- [ ] Target audience: 18+ (not designed for children).
- [ ] Privacy policy URL.
- [ ] Feature graphic 1024×500 and phone screenshots.
- [ ] Health apps declaration: answer honestly. It is an accessibility aid, not a medical device.

## TestFlight plan (iOS)

1. Internal testing: the developer plus 1 or 2 sighted testers check every
   screen in all 4 languages and with VoiceOver on.
2. External testing (needs Beta App Review) with 5–10 blind or low-vision users,
   ideally through a local association for the blind:
   - Week 1: indoor use (home and office) with a sighted helper nearby.
   - Week 2: outdoor walks on known routes, always with a cane or guide dog.
   - Collect: missed or false alerts, spoken wording, voice speed, which
     language they used, battery drain per 30 minutes.
3. Fix, then upload a new build before submitting for review.

## Play closed testing plan (Android)

1. Internal testing track: developer devices, including one low-end phone (≤ 3 GB RAM).
2. Closed testing track: at least 12 testers for 14 days (Play's requirement for new
   personal accounts), the same tester groups as TestFlight, TalkBack on.
3. Check the pre-launch report for crashes, then promote to production.
