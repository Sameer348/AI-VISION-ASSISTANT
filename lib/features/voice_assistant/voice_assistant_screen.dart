import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../settings/settings_controller.dart';
import '../../services/speech/speech_recognition_service.dart';
import '../../services/speech/command_parser.dart';
import '../../services/announcements/phrases.dart';
import '../../l10n/l10n.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../core/accessibility/feedback.dart';
import '../../services/providers.dart';
import '../../shared/widgets/detection_widgets.dart';
import '../../shared/widgets/surfaces.dart';
import '../detection/detection_controller.dart';
import 'voice_assistant_controller.dart';

/// Push-to-talk voice assistant. Opened with `arguments: true` it starts listening at once.
class VoiceAssistantScreen extends ConsumerStatefulWidget {
  const VoiceAssistantScreen({super.key, this.listenOnOpen = false});
  final bool listenOnOpen;

  @override
  ConsumerState<VoiceAssistantScreen> createState() => _VoiceAssistantScreenState();
}

class _VoiceAssistantScreenState extends ConsumerState<VoiceAssistantScreen> with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

  @override
  void initState() {
    super.initState();
    if (widget.listenOnOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(assistantProvider.notifier).listen());
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(assistantProvider);
    final ctrl = ref.read(assistantProvider.notifier);
    final detection = ref.watch(detectionProvider);
    final voice = ref.watch(voiceSupportProvider).value;
    final text = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final l = context.l10n;
    final examples = Phrases(voice?.effective ?? ref.watch(settingsProvider).language).examples;
    String command(VoiceIntent i) => examples.firstWhere((e) => parseCommand(e) == i);

    final listening = s.phase == AssistantPhase.listening;
    if (listening && !MediaQuery.disableAnimationsOf(context)) {
      if (!_pulse.isAnimating) _pulse.repeat();
    } else if (_pulse.isAnimating) {
      _pulse.stop();
      _pulse.value = 0;
    }

    final phaseLabel = switch (s.phase) {
      AssistantPhase.idle => l.tapToSpeak,
      AssistantPhase.listening => l.listeningCancel,
      AssistantPhase.processing => l.thinking,
      AssistantPhase.speaking => l.speaking,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l.voiceAssistant)),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.xxl + MediaQuery.paddingOf(context).bottom),
              children: [
                Wrap(
                  spacing: Space.sm,
                  runSpacing: Space.sm,
                  children: [
                    StatusPill(
                      label: detection.status == DetectionStatus.running ? l.detectionOn : l.detectionOff,
                      color: detection.status == DetectionStatus.running ? colors.success : colors.warning,
                    ),
                    if (voice != null)
                      StatusPill(
                        label: l.camVoice(voice.effective.nativeLabel),
                        color: voice.isFallback ? colors.warning : colors.accent,
                      ),
                  ],
                ),
                const SizedBox(height: Space.xxl),
                Center(
                  child: Semantics(
                    button: true,
                    label: listening ? l.cancelListening : l.speakCommand,
                    hint: listening ? null : l.speakHint,
                    excludeSemantics: true,
                    child: GestureDetector(
                      onTap: s.phase == AssistantPhase.processing
                          ? null
                          : () {
                              tapHaptic(ref);
                              ctrl.listen();
                            },
                      child: AnimatedBuilder(
                        animation: _pulse,
                        builder: (context, child) =>
                            CustomPaint(painter: _PulsePainter(_pulse.value, colors.accent), child: child),
                        child: AnimatedContainer(
                          duration: Motion.normal,
                          width: 148,
                          height: 148,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: listening
                                  ? [Palette.tealBright, Palette.teal]
                                  : [Palette.navyLight, Palette.navy],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Palette.navy.withValues(alpha: 0.35),
                                blurRadius: 28,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Icon(
                            listening ? Icons.graphic_eq_rounded : Icons.mic_rounded,
                            size: 64,
                            color: listening ? Palette.navy : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: Space.lg),
                Semantics(
                  container: true,
                  liveRegion: true,
                  child: Text(phaseLabel, style: text.titleMedium, textAlign: TextAlign.center),
                ),
                const SizedBox(height: Space.xl),
                if (s.notice != null) ...[
                  _Note(
                    icon: Icons.info_outline_rounded,
                    color: colors.warning,
                    text: l.listenFallback(s.notice!.$1.nativeLabel, s.notice!.$2.nativeLabel),
                  ),
                  const SizedBox(height: Space.md),
                ],
                if (s.error != null) ...[
                  _Note(icon: Icons.error_outline_rounded, color: colors.critical, text: _errorText(l, s)),
                  if (s.error == AssistantError.micBlocked) ...[
                    const SizedBox(height: Space.sm),
                    FilledButton(
                      onPressed: () => ref.read(permissionServiceProvider).openSettings(),
                      child: Text(l.openSettings),
                    ),
                  ],
                  const SizedBox(height: Space.md),
                ],
                if (s.heard != null || s.answer != null)
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (s.heard != null) ...[
                          Text(l.youSaid, style: text.labelMedium),
                          const SizedBox(height: 2),
                          SpokenText('“${s.heard}”', style: text.bodyLarge),
                          const SizedBox(height: Space.md),
                        ],
                        if (s.answer != null) ...[
                          Text(l.answer, style: text.labelMedium),
                          const SizedBox(height: 2),
                          SpokenText(s.answer!, style: text.titleLarge),
                        ],
                      ],
                    ),
                  ),
                const SizedBox(height: Space.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(Targets.min)),
                        onPressed: () => ctrl.handle(command(VoiceIntent.stopSpeaking)),
                        icon: const Icon(Icons.volume_off_rounded),
                        label: Text(l.stopSpeaking),
                      ),
                    ),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(Targets.min)),
                        onPressed: () => ctrl.handle(command(VoiceIntent.repeatLast)),
                        icon: const Icon(Icons.replay_rounded),
                        label: Text(l.repeatAlert),
                      ),
                    ),
                  ],
                ),
                SectionHeader(l.trySaying),
                Wrap(
                  spacing: Space.sm,
                  runSpacing: Space.sm,
                  children: [
                    for (final e in examples)
                      ActionChip(
                        label: Text(e),
                        labelStyle: text.bodyLarge,
                        padding: const EdgeInsets.symmetric(horizontal: Space.sm, vertical: Space.sm),
                        tooltip: l.runCommand,
                        onPressed: () {
                          tapHaptic(ref);
                          ctrl.handle(e);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: Space.lg),
                Text(l.assistantFooter, style: text.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _errorText(AppLocalizations l, AssistantState s) => switch (s.error!) {
  AssistantError.micNeeded => l.micNeeded,
  AssistantError.micBlocked => l.micBlocked,
  AssistantError.listen => switch (s.listenError) {
    ListenError.unavailable => l.listenUnavailable,
    ListenError.noMatch => l.listenNoMatch,
    ListenError.network => l.listenNetwork,
    ListenError.permission => l.micBlocked,
    ListenError.failed || ListenError.cancelled => l.listenFailed,
    ListenError.noSpeech || null => l.listenNoSpeech,
  },
};

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.color, required this.text});
  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Space.lg),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(Radii.md),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(child: Icon(icon, color: color)),
          const SizedBox(width: Space.md),
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyLarge)),
        ],
      ),
    );
  }
}

class _PulsePainter extends CustomPainter {
  _PulsePainter(this.t, this.color);
  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (t == 0) return;
    final c = size.center(Offset.zero);
    final base = size.width / 2;
    for (final phase in [0.0, 0.5]) {
      final p = (t + phase) % 1;
      canvas.drawCircle(c, base + p * 36, Paint()..color = color.withValues(alpha: (1 - p) * 0.35));
    }
  }

  @override
  bool shouldRepaint(_PulsePainter old) => old.t != t;
}
