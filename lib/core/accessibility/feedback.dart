import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/settings_controller.dart';

/// Light haptic tick for taps, respecting the user's haptics setting.
void tapHaptic(WidgetRef ref) {
  if (ref.read(settingsProvider).hapticsEnabled) HapticFeedback.selectionClick();
}

/// Speaks [message] through VoiceOver / TalkBack when a screen reader is on.
/// This is the screen-reader channel, separate from the app's own TTS voice.
void announce(BuildContext context, String message) {
  SemanticsService.sendAnnouncement(View.of(context), message, Directionality.of(context));
}
