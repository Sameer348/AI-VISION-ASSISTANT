import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../app/routing/routes.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../core/accessibility/feedback.dart';
import '../../services/ai/object_detector.dart';
import '../../services/announcements/phrases.dart';
import '../../services/providers.dart';
import '../../services/storage/settings_service.dart';
import '../../shared/widgets/surfaces.dart';
import 'settings_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final controller = ref.read(settingsProvider.notifier);
    final text = Theme.of(context).textTheme;
    final voice = ref.watch(voiceSupportProvider).value;
    final l = context.l10n;

    void set(AppSettings Function(AppSettings) change) {
      tapHaptic(ref);
      controller.update(change);
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: SafeArea(
        top: false,
        bottom: false, // list scrolls under the home indicator; inset added to padding below
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.xxl + MediaQuery.paddingOf(context).bottom),
              children: [
                SectionHeader(l.sectionLanguage),
                AppCard(
                  child: _Labeled(
                    title: l.appLanguage,
                    caption: l.appLanguageCaption,
                    child: _Choices<AppLanguage>(
                      value: s.appLanguage,
                      options: {for (final a in AppLanguage.values) a: a.code == null ? l.langSystem : a.nativeLabel},
                      onChanged: (v) => set((x) => x.copyWith(appLanguage: v)),
                    ),
                  ),
                ),
                SectionHeader(l.sectionVoice),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Labeled(
                        title: l.announcementLanguage,
                        caption: l.announcementLanguageCaption,
                        child: _Choices<VoiceLanguage>(
                          value: s.language,
                          options: {for (final v in VoiceLanguage.values) v: v.nativeLabel},
                          onChanged: (v) => set((x) => x.copyWith(language: v)),
                        ),
                      ),
                      if (voice != null && voice.isFallback) ...[
                        const SizedBox(height: Space.md),
                        _InfoLine(
                          icon: Icons.warning_amber_rounded,
                          text: l.voiceFallbackWarning(voice.requested.nativeLabel, voice.effective.nativeLabel),
                          color: AppColors.of(context).warning,
                        ),
                      ],
                      const SizedBox(height: Space.xl),
                      _SliderRow(
                        title: l.speakingSpeed,
                        valueLabel: s.speechRate < 0.42
                            ? l.speedSlow
                            : (s.speechRate > 0.58 ? l.speedFast : l.speedNormal),
                        value: s.speechRate,
                        min: AppSettings.minRate,
                        max: AppSettings.maxRate,
                        divisions: 8,
                        onChanged: (v) => controller.update((x) => x.copyWith(speechRate: v)),
                      ),
                      const SizedBox(height: Space.md),
                      _SliderRow(
                        title: l.voiceVolume,
                        valueLabel: '${(s.volume * 100).round()}%',
                        value: s.volume,
                        min: 0.2,
                        max: 1,
                        divisions: 8,
                        onChanged: (v) => controller.update((x) => x.copyWith(volume: v)),
                      ),
                      const SizedBox(height: Space.md),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(Targets.min)),
                        onPressed: () async {
                          tapHaptic(ref);
                          final support = await ref.read(voiceSupportProvider.future);
                          await ref
                              .read(voiceServiceProvider)
                              .speak(Phrases(support.effective).sample, interrupt: true);
                        },
                        icon: const Icon(Icons.volume_up_rounded),
                        label: Text(l.testVoice),
                      ),
                    ],
                  ),
                ),
                SectionHeader(l.sectionAlerts),
                AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _SwitchRow(
                        title: l.smartDetection,
                        caption: l.smartDetectionCaption,
                        value: s.smartDetection,
                        onChanged: (v) => set((x) => x.copyWith(smartDetection: v)),
                      ),
                      const Divider(indent: Space.lg, endIndent: Space.lg),
                      Padding(
                        padding: const EdgeInsets.all(Space.lg),
                        child: _Labeled(
                          title: l.frequency,
                          caption: l.frequencyCaption,
                          child: SegmentedButton<AnnouncementFrequency>(
                            showSelectedIcon: false,
                            segments: [
                              for (final f in AnnouncementFrequency.values)
                                ButtonSegment(
                                  value: f,
                                  label: Text(l.frequencyName(f), textAlign: TextAlign.center),
                                ),
                            ],
                            selected: {s.frequency},
                            onSelectionChanged: (v) => set((x) => x.copyWith(frequency: v.first)),
                          ),
                        ),
                      ),
                      const Divider(indent: Space.lg, endIndent: Space.lg),
                      Padding(
                        padding: const EdgeInsets.all(Space.lg),
                        child: _Labeled(
                          title: l.sensitivity,
                          caption: l.sensitivityCaption,
                          child: SegmentedButton<AlertSensitivity>(
                            showSelectedIcon: false,
                            segments: [
                              for (final a in AlertSensitivity.values)
                                ButtonSegment(value: a, label: Text(l.sensitivityName(a))),
                            ],
                            selected: {s.sensitivity},
                            onSelectionChanged: (v) => set((x) => x.copyWith(sensitivity: v.first)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SectionHeader(l.sectionFeedback),
                AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _SwitchRow(
                        title: l.haptics,
                        caption: l.hapticsCaption,
                        value: s.hapticsEnabled,
                        onChanged: (v) => set((x) => x.copyWith(hapticsEnabled: v)),
                      ),
                      const Divider(indent: Space.lg, endIndent: Space.lg),
                      _SwitchRow(
                        title: l.sounds,
                        caption: l.soundsCaption,
                        value: s.soundEffects,
                        onChanged: (v) => set((x) => x.copyWith(soundEffects: v)),
                      ),
                    ],
                  ),
                ),
                SectionHeader(l.sectionAppearance),
                AppCard(
                  child: _Labeled(
                    title: l.theme,
                    child: SegmentedButton<ThemeMode>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(value: ThemeMode.system, label: Text(l.themeSystem)),
                        ButtonSegment(value: ThemeMode.light, label: Text(l.themeLight)),
                        ButtonSegment(value: ThemeMode.dark, label: Text(l.themeDark)),
                      ],
                      selected: {s.themeMode},
                      onSelectionChanged: (v) => set((x) => x.copyWith(themeMode: v.first)),
                    ),
                  ),
                ),
                SectionHeader(l.sectionPrivacy),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoLine(icon: Icons.phone_iphone_rounded, text: l.privacyFrames),
                      const SizedBox(height: Space.md),
                      _InfoLine(icon: Icons.no_accounts_rounded, text: l.privacyNoAccount),
                      const SizedBox(height: Space.md),
                      _InfoLine(icon: Icons.mic_rounded, text: l.privacyMic),
                      const SizedBox(height: Space.md),
                      _InfoLine(icon: Icons.admin_panel_settings_rounded, text: l.privacyPermissions),
                    ],
                  ),
                ),
                SectionHeader(l.sectionAbout),
                ActionTile(
                  icon: Icons.health_and_safety_rounded,
                  title: l.helpSafety,
                  subtitle: l.helpSafetySubtitle,
                  color: AppColors.of(context).success,
                  onTap: () {
                    tapHaptic(ref);
                    Navigator.of(context).pushNamed(Routes.help);
                  },
                ),
                const SizedBox(height: Space.md),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.modelTitle, style: text.titleMedium),
                      const SizedBox(height: Space.xs),
                      Text(
                        l.modelBody(ModelSpec.efficientDetLite0.name, ModelSpec.efficientDetLite0.license),
                        style: text.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Space.md),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Space.xs),
                  child: Text(l.aboutVersion('1.0.0'), style: text.bodySmall),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.title, this.caption, required this.child});

  final String title;
  final String? caption;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: text.titleMedium),
        if (caption != null) ...[const SizedBox(height: 2), Text(caption!, style: text.bodyMedium)],
        const SizedBox(height: Space.md),
        child,
      ],
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({required this.title, required this.caption, required this.value, required this.onChanged});

  final String title;
  final String caption;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // MergeSemantics: TalkBack/VoiceOver read title, caption and state as one switch.
    return MergeSemantics(
      child: InkWell(
        onTap: () => onChanged(!value),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: text.titleMedium),
                    const SizedBox(height: 2),
                    Text(caption, style: text.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(width: Space.md),
              Switch.adaptive(value: value, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text, this.color});

  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: Icon(icon, color: color ?? AppColors.of(context).accent)),
        const SizedBox(width: Space.md),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
      ],
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.title,
    required this.valueLabel,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String title;
  final String valueLabel;
  final double value, min, max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Row(
            children: [
              Expanded(child: Text(title, style: text.titleMedium)),
              Text(valueLabel, style: text.titleSmall),
            ],
          ),
        ),
        Semantics(
          label: title,
          value: valueLabel,
          child: Slider.adaptive(
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            label: valueLabel,
            activeColor: AppColors.of(context).accent,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

/// Vertical radio list: stays readable at large text sizes, unlike a wide segmented control.
class _Choices<T> extends StatelessWidget {
  const _Choices({required this.value, required this.options, required this.onChanged});

  final T value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<T>(
      groupValue: value,
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
      child: Column(
        children: [
          for (final MapEntry(:key, value: label) in options.entries)
            RadioListTile<T>(
              value: key,
              title: Text(label),
              contentPadding: EdgeInsets.zero,
              minTileHeight: Targets.min,
              activeColor: AppColors.of(context).accent,
            ),
        ],
      ),
    );
  }
}
