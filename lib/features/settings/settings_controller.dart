import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/storage/settings_service.dart';

/// Overridden in `main()` with the real instance once SharedPreferences loads.
final settingsServiceProvider = Provider<SettingsService>(
  (ref) => throw StateError('settingsServiceProvider must be overridden in ProviderScope'),
);

final settingsProvider = NotifierProvider<SettingsController, AppSettings>(SettingsController.new);

class SettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(settingsServiceProvider).load();

  /// Updates in memory immediately so the UI responds, then persists.
  Future<void> update(AppSettings Function(AppSettings) change) async {
    state = change(state);
    try {
      await ref.read(settingsServiceProvider).save(state);
    } catch (e, st) {
      // Settings still apply for this session; only persistence failed.
      FlutterError.reportError(FlutterErrorDetails(exception: e, stack: st, library: 'settings'));
    }
  }
}
