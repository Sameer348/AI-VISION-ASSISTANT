import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../app/routing/routes.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../core/accessibility/feedback.dart';
import '../../shared/widgets/brand_mark.dart';
import '../../shared/widgets/surfaces.dart';
import '../../services/providers.dart';
import '../detection/detection_controller.dart';
import '../settings/settings_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final detection = ref.watch(detectionProvider);
    final voice = ref.watch(voiceSupportProvider).value;
    final text = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final scheme = Theme.of(context).colorScheme;
    final l = context.l10n;

    void open(String route) {
      tapHaptic(ref);
      Navigator.of(context).pushNamed(route);
    }

    final (cameraValue, cameraCaption, cameraIcon, cameraColor) = switch (detection.status) {
      DetectionStatus.running => (l.statusOn, l.cameraCaptionOn, Icons.videocam_rounded, colors.success),
      DetectionStatus.paused => (l.statusPaused, l.cameraCaptionPaused, Icons.pause_circle_rounded, colors.warning),
      DetectionStatus.starting => (l.statusStarting, l.cameraCaptionStarting, Icons.videocam_rounded, colors.accent),
      _ => (l.statusOff, l.cameraCaptionOff, Icons.videocam_off_rounded, scheme.onSurfaceVariant),
    };

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                Space.lg,
                Space.sm,
                Space.lg,
                Space.xxl + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                Row(
                  children: [
                    const BrandMark(size: 36),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: ExcludeSemantics(child: Text(l.appShortName, style: text.titleMedium)),
                    ),
                    IconButton(
                      onPressed: () => open(Routes.settings),
                      tooltip: l.settings,
                      iconSize: 28,
                      constraints: const BoxConstraints.tightFor(width: Targets.min, height: Targets.min),
                      icon: const Icon(Icons.settings_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: Space.lg),
                Semantics(
                  container: true,
                  header: true,
                  child: Text(l.greeting(DateTime.now()), style: text.displaySmall),
                ),
                const SizedBox(height: Space.xs),
                Text(l.homeSubtitle, style: text.bodyLarge?.copyWith(color: text.bodyMedium?.color)),
                if (detection.stoppedInBackground) ...[
                  const SizedBox(height: Space.lg),
                  _Banner(
                    text: l.homeBackgroundStopped,
                    onDismiss: () => ref.read(detectionProvider.notifier).dismissBackgroundNotice(),
                  ),
                ],
                const SizedBox(height: Space.xl),
                const _DetectionHero(),
                SectionHeader(l.sectionStatus),
                _StatusGrid(
                  tiles: [
                    _StatusTile(
                      icon: cameraIcon,
                      label: l.statusCamera,
                      value: cameraValue,
                      caption: cameraCaption,
                      color: cameraColor,
                    ),
                    _StatusTile(
                      icon: Icons.auto_awesome_rounded,
                      label: l.smartDetection,
                      value: settings.smartDetection ? l.statusOn : l.statusOff,
                      caption: settings.smartDetection ? l.smartCaptionOn : l.smartCaptionOff,
                      color: settings.smartDetection ? colors.accent : scheme.onSurfaceVariant,
                    ),
                    _StatusTile(
                      icon: Icons.record_voice_over_rounded,
                      label: l.voiceLanguage,
                      value: (voice?.effective ?? settings.language).nativeLabel,
                      caption: voice?.isFallback ?? false
                          ? l.voiceNotInstalled(settings.language.nativeLabel)
                          : l.voiceCaption,
                      color: voice?.isFallback ?? false ? colors.warning : scheme.secondary,
                    ),
                    _StatusTile(
                      icon: Icons.eco_rounded,
                      label: l.battery,
                      value: detection.status == DetectionStatus.running ? l.batteryAdaptive : l.batteryIdle,
                      caption: detection.status == DetectionStatus.running
                          ? l.batteryCaptionAdaptive
                          : l.batteryCaptionIdle,
                      color: colors.success,
                    ),
                  ],
                ),
                SectionHeader(l.sectionQuickActions),
                ActionTile(
                  icon: Icons.mic_rounded,
                  title: l.voiceAssistant,
                  subtitle: l.voiceAssistantSubtitle,
                  color: colors.accent,
                  onTap: () => open(Routes.assistant),
                ),
                const SizedBox(height: Space.md),
                ActionTile(
                  icon: Icons.list_alt_rounded,
                  title: l.detectionResults,
                  subtitle: detection.log.isEmpty ? l.noAlertsYet : l.recentAlertsCount(detection.log.length),
                  color: scheme.secondary,
                  onTap: () => open(Routes.results),
                ),
                const SizedBox(height: Space.md),
                ActionTile(
                  icon: Icons.health_and_safety_rounded,
                  title: l.helpSafety,
                  subtitle: l.helpSafetySubtitle,
                  color: colors.success,
                  onTap: () => open(Routes.help),
                ),
                const SizedBox(height: Space.md),
                ActionTile(
                  icon: Icons.tune_rounded,
                  title: l.settings,
                  subtitle: l.settingsSubtitle,
                  color: scheme.onSurfaceVariant,
                  onTap: () => open(Routes.settings),
                ),
                const SizedBox(height: Space.xl),
                _SafetyNote(onTap: () => open(Routes.help)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.text, required this.onDismiss});
  final String text;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AppCard(
      padding: const EdgeInsets.fromLTRB(Space.lg, Space.sm, Space.xs, Space.sm),
      child: Row(
        children: [
          ExcludeSemantics(child: Icon(Icons.privacy_tip_rounded, color: colors.accent)),
          const SizedBox(width: Space.md),
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
          IconButton(
            onPressed: onDismiss,
            tooltip: context.l10n.dismiss,
            constraints: const BoxConstraints.tightFor(width: Targets.min, height: Targets.min),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
    );
  }
}

/// The most prominent element on the screen: start, or control, detection.
class _DetectionHero extends ConsumerWidget {
  const _DetectionHero();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(detectionProvider);
    final text = Theme.of(context).textTheme;
    final l = context.l10n;
    final active = s.isActive || s.status == DetectionStatus.starting;
    final (pill, pillColor) = switch (s.status) {
      DetectionStatus.running => (l.heroDetecting, Palette.successDark),
      DetectionStatus.paused => (l.statusPaused, Palette.warningDark),
      DetectionStatus.starting => (l.heroStarting, Palette.softBlueDark),
      DetectionStatus.error => (l.heroNeedsAttention, Palette.criticalDark),
      DetectionStatus.idle => (l.heroReady, Palette.tealBright),
    };

    void openCamera() {
      tapHaptic(ref);
      Navigator.of(context).pushNamed(Routes.camera);
    }

    return Container(
      padding: const EdgeInsets.all(Space.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Palette.navyLight, Palette.navy],
        ),
        boxShadow: [
          BoxShadow(color: Palette.navy.withValues(alpha: 0.28), blurRadius: 32, offset: const Offset(0, 14)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            container: true,
            liveRegion: true,
            label: l.detectionStatusLabel(pill),
            excludeSemantics: true,
            child: StatusPill(label: pill, color: pillColor, onDark: true),
          ),
          const SizedBox(height: Space.lg),
          Semantics(
            container: true,
            header: true,
            child: Text(l.liveDetection, style: text.headlineSmall?.copyWith(color: Colors.white)),
          ),
          const SizedBox(height: Space.sm),
          Text(
            s.status == DetectionStatus.error ? l.problem(s.problem!) : l.heroBody,
            style: text.bodyLarge?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
          ),
          const SizedBox(height: Space.xl),
          if (!active)
            _HeroButton(
              label: l.startDetection,
              icon: Icons.play_arrow_rounded,
              background: Palette.tealBright,
              foreground: Palette.navy,
              onPressed: openCamera,
            )
          else ...[
            _HeroButton(
              label: l.stopDetection,
              icon: Icons.stop_rounded,
              background: Palette.criticalDark,
              foreground: Colors.black,
              onPressed: () {
                tapHaptic(ref);
                ref.read(detectionProvider.notifier).stop();
              },
            ),
            const SizedBox(height: Space.md),
            OutlinedButton.icon(
              onPressed: openCamera,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white54),
                minimumSize: const Size.fromHeight(Targets.min),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md)),
                textStyle: text.labelLarge,
              ),
              icon: const Icon(Icons.videocam_rounded),
              label: Text(l.openCameraView),
            ),
          ],
          const SizedBox(height: Space.md),
          ExcludeSemantics(
            child: Text(l.heroPrivacy, style: text.bodySmall?.copyWith(color: Colors.white.withValues(alpha: 0.72))),
          ),
        ],
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        minimumSize: const Size.fromHeight(Targets.hero),
        padding: const EdgeInsets.symmetric(horizontal: Space.xl, vertical: Space.lg),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        textStyle: Theme.of(context).textTheme.titleLarge,
      ),
      icon: Icon(icon, size: 32),
      label: Text(label),
    );
  }
}

class _StatusTile {
  const _StatusTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.caption,
    required this.color,
  });
  final IconData icon;
  final String label;
  final String value;
  final String caption;
  final Color color;
}

/// Two columns when there is room, one column at large text sizes.
class _StatusGrid extends StatelessWidget {
  const _StatusGrid({required this.tiles});

  final List<_StatusTile> tiles;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final scale = MediaQuery.textScalerOf(context).scale(1);
        final cols = c.maxWidth / scale >= 320 ? 2 : 1;
        final rows = <Widget>[];
        for (var i = 0; i < tiles.length; i += cols) {
          final group = tiles.skip(i).take(cols).toList();
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var j = 0; j < group.length; j++) ...[
                    if (j > 0) const SizedBox(width: Space.md),
                    Expanded(child: _StatusCard(tile: group[j])),
                  ],
                ],
              ),
            ),
          );
          if (i + cols < tiles.length) rows.add(const SizedBox(height: Space.md));
        }
        return Column(children: rows);
      },
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.tile});

  final _StatusTile tile;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Semantics(
      container: true,
      label: '${tile.label}: ${tile.value}. ${tile.caption}',
      excludeSemantics: true,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconBadge(tile.icon, color: tile.color, size: 40),
            const SizedBox(height: Space.md),
            Text(tile.label, style: text.labelMedium),
            const SizedBox(height: 2),
            Text(tile.value, style: text.titleLarge),
            const SizedBox(height: Space.xs),
            Text(tile.caption, style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _SafetyNote extends StatelessWidget {
  const _SafetyNote({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final l = context.l10n;
    return Semantics(
      container: true,
      button: true,
      label: l.safetyLabel,
      excludeSemantics: true,
      child: AppCard(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.shield_outlined, color: colors.warning),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.safetyTitle, style: text.titleMedium),
                  const SizedBox(height: Space.xs),
                  Text(l.safetyBody, style: text.bodyMedium),
                  const SizedBox(height: Space.sm),
                  Text(l.safetyLink, style: text.labelLarge?.copyWith(color: colors.accent)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
