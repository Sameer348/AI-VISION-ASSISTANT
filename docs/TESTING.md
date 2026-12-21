# Testing

## Automated

```bash
flutter test
```

```bash
flutter test integration_test/model_test.dart -d <device-id>
```

| Area | File |
|---|---|
| Settings persistence, validation of corrupt values | `test/settings_test.dart` |
| Direction, hazard levels, SSD decoding + NMS, output layout, frame conversion and rotation | `test/ai_logic_test.dart` |
| Announcement priority, de-duplication, cooldowns, sensitivity, phrases in 4 languages, voice-command parsing (en/ur/hi/es) | `test/announcement_test.dart` |
| Camera lifecycle, permission failures, background stop, inference failures, voice assistant | `test/detection_controller_test.dart` |
| App flows, accessibility guidelines, 200 % text, RTL Urdu, every language without overflow | `test/app_flow_test.dart` |
| Real model on device: zebra photo, blank frame | `integration_test/model_test.dart` |

## Manual checks on a real phone (before every release)

The simulator has no camera, so these need a device.

### Detection
- [ ] Start Detection asks for camera permission once; denying shows a clear message and Try again.
- [ ] Deny twice / turn off in Settings → "Open Settings" button works.
- [ ] Point at a chair on the left: hear "Chair on your left" (and in Urdu, Hindi, Spanish).
- [ ] Walk towards a parked car: urgent alert interrupts other speech, red banner shows.
- [ ] Same object is not repeated every second; Settings → frequency changes this.
- [ ] Pause stops speech and analysis; Resume continues.
- [ ] Press Home during detection: the camera indicator turns off; on return, home shows the "stopped for privacy" notice.
- [ ] 30 minutes of detection: note battery drop and phone temperature (low-end Android too).

### Voice
- [ ] Each of the 4 voice languages: Test voice in Settings. Where a voice is missing, the warning appears and English is used.
- [ ] Voice commands in each language from the "Try saying" list, spoken aloud.
- [ ] "Stop speaking" silences immediately.
- [ ] With detection off, "What is in front of me?" answers that detection is off.

### Screen reader
- [ ] VoiceOver (iOS) and TalkBack (Android): every control has a spoken name; swipe order follows the screen;
      status changes ("Detecting", alerts) are announced.
- [ ] Largest accessibility text size: no clipped or overlapping text on any screen, in all four app languages.
- [ ] Urdu app language: layout is right-to-left and text is not cut off.

### Privacy
- [ ] No network traffic during detection (airplane mode: detection still works).
- [ ] Microphone indicator only appears while listening.
