import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/settings/settings_controller.dart';
import '../l10n/l10n.dart';
import 'routing/routes.dart';
import 'theme/app_theme.dart';

class VisionApp extends ConsumerWidget {
  const VisionApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(settingsProvider.select((s) => s.themeMode));
    final appLanguage = ref.watch(settingsProvider.select((s) => s.appLanguage));
    return MaterialApp(
      onGenerateTitle: (c) => c.l10n.appTitle,
      // null follows the phone; unsupported phone languages fall back to English.
      locale: appLanguage.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      // Screens without an AppBar (onboarding, home) need this, or iOS keeps the
      // splash's white status-bar text on a light background.
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: Theme(
          data: AppTheme.forScript(Theme.of(context), Localizations.localeOf(context).languageCode),
          child: child!,
        ),
      ),
      initialRoute: Routes.splash,
      routes: Routes.table,
    );
  }
}
