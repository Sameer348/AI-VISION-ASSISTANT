import 'package:ai_vision_assistant/app/app.dart';
import 'package:ai_vision_assistant/app/routing/routes.dart';
import 'package:ai_vision_assistant/features/settings/settings_controller.dart';
import 'package:ai_vision_assistant/services/storage/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Opens each store screen and prints `SHOT:<name>`, then holds still so
/// `tool/capture_store_shots.sh` can grab the simulator screen. Not part of CI.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('store screens', (tester) async {
    final prefs = await SharedPreferences.getInstance();

    Future<void> wait(int seconds) => tester.runAsync(() => Future<void>.delayed(Duration(seconds: seconds)));
    Future<void> settle([int frames = 12]) async {
      for (var i = 0; i < frames; i++) {
        await tester.pump(const Duration(milliseconds: 150));
      }
    }

    Future<void> shot(String name) async {
      await settle();
      // ignore: avoid_print
      print('SHOT:$name');
      await wait(5);
    }

    Future<void> launch({required String appLanguage, required bool onboarded}) async {
      await tester.pumpWidget(const SizedBox());
      await prefs.clear();
      await prefs.setString('settings.themeMode', 'dark');
      await prefs.setString('settings.language', 'english');
      await prefs.setString('settings.appLanguage', appLanguage);
      await prefs.setBool('settings.onboardingComplete', onboarded);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [settingsServiceProvider.overrideWithValue(SettingsService(prefs))],
          child: const VisionApp(),
        ),
      );
      await wait(3); // splash
      await settle(20);
    }

    NavigatorState nav() => tester.state<NavigatorState>(find.byType(Navigator).first);

    await launch(appLanguage: 'english', onboarded: false);
    await tester.tap(find.text('Next'));
    await shot('05_obstacles');

    await launch(appLanguage: 'english', onboarded: true);
    await shot('01_home');
    nav().pushNamed(Routes.assistant);
    await shot('02_assistant');
    nav().pop();
    nav().pushNamed(Routes.settings);
    await shot('03_settings');
    nav().pop();
    nav().pushNamed(Routes.help);
    await shot('06_help');

    await launch(appLanguage: 'urdu', onboarded: true);
    await shot('04_urdu');

    await prefs.setString('settings.appLanguage', 'system');
  });
}
