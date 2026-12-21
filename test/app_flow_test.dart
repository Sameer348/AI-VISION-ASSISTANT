import 'package:ai_vision_assistant/l10n/l10n.dart';
import 'package:ai_vision_assistant/app/app.dart';
import 'package:ai_vision_assistant/core/permissions/permission_service.dart';
import 'package:ai_vision_assistant/features/camera/live_camera_screen.dart';
import 'package:ai_vision_assistant/features/home/home_screen.dart';
import 'package:ai_vision_assistant/services/storage/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

Future<SettingsService> pumpApp(
  WidgetTester tester, {
  Map<String, Object> prefs = const {},
  double textScale = 1,
  Size size = const Size(390, 844),
}) async {
  final overrides = await Fakes().overrides(prefs);
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(ProviderScope(overrides: overrides, child: const VisionApp()));
  await tester.pumpAndSettle();
  return SettingsService(await SharedPreferences.getInstance());
}

const onboarded = {'settings.onboardingComplete': true};

void main() {
  test('greeting follows the time of day', () {
    final l = lookupAppLocalizations(const Locale('en'));
    expect(l.greeting(DateTime(2026, 1, 1, 7)), 'Good morning');
    expect(l.greeting(DateTime(2026, 1, 1, 13)), 'Good afternoon');
    expect(l.greeting(DateTime(2026, 1, 1, 21)), 'Good evening');
    expect(l.greeting(DateTime(2026, 1, 1, 2)), 'Good evening');
  });

  testWidgets('first launch: splash -> onboarding -> Get Started -> home, and it is remembered', (tester) async {
    final service = await pumpApp(tester);
    expect(find.text('Understand your surroundings'), findsOneWidget);

    for (var i = 0; i < 3; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Private by design'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Start Detection'), findsOneWidget);
    expect(service.load().onboardingComplete, isTrue);
  });

  testWidgets('Skip goes straight to home', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.bySemanticsLabel('Skip introduction'));
    await tester.pumpAndSettle();
    expect(find.text('Start Detection'), findsOneWidget);
  });

  testWidgets('returning user skips onboarding', (tester) async {
    await pumpApp(tester, prefs: onboarded);
    expect(find.text('Understand your surroundings'), findsNothing);
    expect(find.text('Start Detection'), findsOneWidget);
  });

  testWidgets('Start Detection opens the camera screen and really starts; Stop returns home', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpApp(tester, prefs: onboarded);
    expect(find.bySemanticsLabel('Start Detection'), findsOneWidget, reason: 'primary control needs a label');
    await tester.tap(find.text('Start Detection'));
    // The fake camera has no preview, so the screen keeps its progress indicator: pump, don't settle.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(LiveCameraScreen), findsOneWidget);
    expect(find.bySemanticsLabel('Status: Detecting'), findsOneWidget);

    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Start Detection'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('denied camera permission shows a clear problem with a retry', (tester) async {
    final f = Fakes()..permissions.camera = PermissionResult.denied;
    SharedPreferences.setMockInitialValues(onboarded);
    await tester.pumpWidget(ProviderScope(overrides: await f.overrides(onboarded), child: const VisionApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Detection'));
    await tester.pumpAndSettle();
    expect(find.text('Detection could not start'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(f.camera.starts, 0);
  });

  testWidgets('Voice Assistant opens from home and runs an example command', (tester) async {
    await pumpApp(tester, prefs: {...onboarded, 'settings.language': 'english'});
    final tile = find.text('Voice Assistant');
    await tester.scrollUntilVisible(tile, 300, scrollable: find.byType(Scrollable).first);
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Is the path clear?'));
    await tester.pumpAndSettle();
    // Detection is off, so the assistant must say so instead of guessing.
    expect(find.textContaining('Detection is off'), findsOneWidget);
  });

  testWidgets('home meets Android tap-target and contrast guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpApp(tester, prefs: onboarded);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });

  testWidgets('voice language change persists and shows on home', (tester) async {
    final service = await pumpApp(tester, prefs: onboarded);
    expect(find.text('اردو'), findsOneWidget);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    final english = find.widgetWithText(RadioListTile<VoiceLanguage>, 'English');
    await tester.scrollUntilVisible(english, 200, scrollable: find.byType(Scrollable).first);
    await tester.tap(english);
    await tester.pumpAndSettle();
    expect(service.load().language, VoiceLanguage.english);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('English'), findsOneWidget);
  });

  for (final (lang, settingsTooltip, rtl) in [
    ('urdu', 'سیٹنگز', true),
    ('hindi', 'सेटिंग्स', false),
    ('spanish', 'Ajustes', false),
  ]) {
    testWidgets('app language $lang translates the UI (rtl: $rtl) without overflow', (tester) async {
      final service = await pumpApp(
        tester,
        prefs: {...onboarded, 'settings.appLanguage': lang},
        textScale: 1.5,
        size: const Size(320, 568),
      );
      expect(find.byTooltip(settingsTooltip), findsOneWidget);
      final context = tester.element(find.byType(HomeScreen));
      expect(Directionality.of(context), rtl ? TextDirection.rtl : TextDirection.ltr);
      expect(service.load().appLanguage.name, lang);
      for (final route in ['/settings', '/help', '/assistant', '/results']) {
        Navigator.of(context).pushNamed(route);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: route);
        Navigator.of(context).pop();
        await tester.pumpAndSettle();
      }
    });
  }

  testWidgets('dark theme setting applies', (tester) async {
    await pumpApp(tester, prefs: {...onboarded, 'settings.themeMode': 'dark'});
    final context = tester.element(find.byType(HomeScreen));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  for (final (name, size) in [('small phone', Size(320, 568)), ('tablet', Size(1024, 1366))]) {
    testWidgets('no overflow at 200% text on $name', (tester) async {
      await pumpApp(tester, prefs: onboarded, textScale: 2, size: size);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Help & Safety'), 300, scrollable: find.byType(Scrollable).first);
      await tester.ensureVisible(find.text('Help & Safety'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Help & Safety'));
      await tester.pumpAndSettle();
      expect(find.text('Important safety notice'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('onboarding has no overflow at 200% text on a small phone', (tester) async {
    await pumpApp(tester, textScale: 2, size: const Size(320, 568));
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
