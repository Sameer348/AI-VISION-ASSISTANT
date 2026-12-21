import 'package:ai_vision_assistant/features/settings/settings_controller.dart';
import 'package:ai_vision_assistant/services/storage/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SettingsService> serviceWith(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  return SettingsService(await SharedPreferences.getInstance());
}

void main() {
  test('fresh install loads safe defaults', () async {
    final s = (await serviceWith({})).load();
    expect(s, const AppSettings());
    expect(s.language, VoiceLanguage.urdu);
    expect(s.themeMode, ThemeMode.system);
    expect(s.onboardingComplete, isFalse);
  });

  test('saved settings round-trip', () async {
    final service = await serviceWith({});
    const changed = AppSettings(
      themeMode: ThemeMode.dark,
      language: VoiceLanguage.english,
      hapticsEnabled: false,
      smartDetection: false,
      onboardingComplete: true,
    );
    await service.save(changed);
    final reloaded = SettingsService(await SharedPreferences.getInstance()).load();
    expect(reloaded, changed);
  });

  test('corrupt or unknown stored values fall back to defaults', () async {
    final s = (await serviceWith({
      'settings.themeMode': 'purple',
      'settings.language': 'klingon',
      'settings.haptics': 'yes', // wrong type
    })).load();
    expect(s.themeMode, ThemeMode.system);
    expect(s.language, VoiceLanguage.urdu);
    expect(s.hapticsEnabled, isTrue);
  });

  test('controller updates state and persists', () async {
    final service = await serviceWith({});
    final container = ProviderContainer(overrides: [settingsServiceProvider.overrideWithValue(service)]);
    addTearDown(container.dispose);

    await container.read(settingsProvider.notifier).update((s) => s.copyWith(language: VoiceLanguage.english));

    expect(container.read(settingsProvider).language, VoiceLanguage.english);
    expect(service.load().language, VoiceLanguage.english);
  });
}
