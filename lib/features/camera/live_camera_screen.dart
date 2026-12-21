import 'package:camera/camera.dart' show CameraPreview;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../app/routing/routes.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../core/accessibility/feedback.dart';
import '../../services/ai/detection.dart';
import '../../services/providers.dart';
import '../../shared/widgets/brand_mark.dart';
import '../../shared/widgets/detection_widgets.dart';
import '../../shared/widgets/surfaces.dart';
import '../detection/detection_controller.dart';

/// Full-screen camera view. Opening it starts detection; leaving it keeps
/// detection running (the home screen shows a Stop button) so the user can
/// navigate the app without losing alerts.
class LiveCameraScreen extends ConsumerStatefulWidget {
  const LiveCameraScreen({super.key});

  @override
  ConsumerState<LiveCameraScreen> createState() => _LiveCameraScreenState();
}

class _LiveCameraScreenState extends ConsumerState<LiveCameraScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final s = ref.read(detectionProvider);
      if (!s.isActive && s.status != DetectionStatus.starting) ref.read(detectionProvider.notifier).start();
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(detectionProvider);
    final ctrl = ref.read(detectionProvider.notifier);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Theme(
        data: AppTheme.forScript(AppTheme.dark(), Localizations.localeOf(context).languageCode),
        child: Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                _TopBar(status: s.status),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Space.md),
                    child: s.status == DetectionStatus.error ? _ErrorPanel(state: s) : _PreviewArea(state: s),
                  ),
                ),
                if (s.status != DetectionStatus.error) _BottomPanel(state: s, controller: ctrl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends ConsumerWidget {
  const _TopBar({required this.status});
  final DetectionStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.of(context);
    final voice = ref.watch(voiceSupportProvider).value;
    final l = context.l10n;
    final (label, color) = switch (status) {
      DetectionStatus.running => (l.heroDetecting, colors.success),
      DetectionStatus.paused => (l.statusPaused, colors.warning),
      DetectionStatus.starting => (l.heroStarting, Palette.softBlueDark),
      DetectionStatus.error => (l.camNotRunning, colors.critical),
      DetectionStatus.idle => (l.camStopped, Colors.white70),
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.xs, Space.xs, Space.md, Space.sm),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            tooltip: l.camBack,
            iconSize: 28,
            constraints: const BoxConstraints.tightFor(width: Targets.min, height: Targets.min),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          ),
          Semantics(
            container: true,
            liveRegion: true,
            label: l.camStatus(label),
            excludeSemantics: true,
            child: StatusPill(label: label, color: color, onDark: true),
          ),
          const Spacer(),
          if (voice != null)
            Semantics(
              container: true,
              label: voice.isFallback
                  ? l.voiceFallbackWarning(voice.requested.nativeLabel, voice.effective.nativeLabel)
                  : l.camVoice(voice.effective.nativeLabel),
              excludeSemantics: true,
              child: StatusPill(
                label: voice.effective.nativeLabel,
                color: voice.isFallback ? colors.warning : Palette.tealBright,
                onDark: true,
              ),
            ),
        ],
      ),
    );
  }
}

class _PreviewArea extends ConsumerWidget {
  const _PreviewArea({required this.state});
  final DetectionState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(cameraServiceProvider).controller;
    final last = state.lastAnnouncement;
    final critical =
        last != null &&
        last.level == HazardLevel.critical &&
        ref.read(clockProvider)().difference(last.at) < const Duration(seconds: 4) &&
        state.status == DetectionStatus.running;

    return ClipRRect(
      borderRadius: BorderRadius.circular(Radii.lg),
      child: ColoredBox(
        color: const Color(0xFF0A0C10),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (controller != null && controller.value.isInitialized)
              Semantics(
                label: context.l10n.camPreview,
                image: true,
                excludeSemantics: true,
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1 / controller.value.aspectRatio,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CameraPreview(controller),
                        CustomPaint(painter: DetectionBoxesPainter(state.latest, context.l10n.object)),
                      ],
                    ),
                  ),
                ),
              )
            else
              const _Starting(),
            if (state.status == DetectionStatus.paused)
              Container(
                color: Colors.black54,
                alignment: Alignment.center,
                child: Text(context.l10n.statusPaused, style: Theme.of(context).textTheme.headlineMedium),
              ),
            if (critical)
              Positioned(
                left: Space.md,
                right: Space.md,
                top: Space.md,
                child: HazardBanner(text: last.text),
              ),
          ],
        ),
      ),
    );
  }
}

class _Starting extends StatelessWidget {
  const _Starting();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.camStartingLabel,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const BrandMark(size: 72),
          const SizedBox(height: Space.lg),
          Text(context.l10n.camStartingText, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: Space.md),
          const SizedBox(width: 96, child: LinearProgressIndicator(color: Palette.tealBright)),
        ],
      ),
    );
  }
}

class _ErrorPanel extends ConsumerWidget {
  const _ErrorPanel({required this.state});
  final DetectionState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final problem = state.problem!;
    final blocked = problem == DetectionProblem.cameraPermissionBlocked;
    final l = context.l10n;
    return Center(
      child: SingleChildScrollView(
        child: AppCard(
          padding: const EdgeInsets.all(Space.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.videocam_off_rounded, size: 48, color: AppColors.of(context).warning),
              const SizedBox(height: Space.lg),
              Semantics(
                container: true,
                header: true,
                child: Text(l.camCouldNotStart, style: text.headlineSmall, textAlign: TextAlign.center),
              ),
              const SizedBox(height: Space.md),
              Text(l.problem(problem), style: text.bodyLarge, textAlign: TextAlign.center),
              const SizedBox(height: Space.xl),
              if (blocked)
                FilledButton(
                  onPressed: () => ref.read(permissionServiceProvider).openSettings(),
                  child: Text(l.openSettings),
                )
              else if (problem != DetectionProblem.noCamera && problem != DetectionProblem.cameraRestricted)
                FilledButton(onPressed: () => ref.read(detectionProvider.notifier).start(), child: Text(l.tryAgain)),
              const SizedBox(height: Space.sm),
              TextButton(onPressed: () => Navigator.of(context).maybePop(), child: Text(l.backToHome)),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomPanel extends ConsumerWidget {
  const _BottomPanel({required this.state, required this.controller});
  final DetectionState state;
  final DetectionController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final running = state.status == DetectionStatus.running;
    final paused = state.status == DetectionStatus.paused;
    final last = state.lastAnnouncement;
    final l = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.lg, Space.md, Space.lg, Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.lastAlert, style: text.labelMedium)),
              TextButton(onPressed: () => Navigator.of(context).pushNamed(Routes.results), child: Text(l.allResults)),
            ],
          ),
          SpokenText(last?.text ?? (running ? l.camListening : '—'), style: text.titleLarge, maxLines: 2),
          const SizedBox(height: Space.sm),
          SizedBox(
            height: 44,
            child: state.latest.isEmpty
                ? Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(running ? l.camNothing : '', style: text.bodyMedium),
                  )
                : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.latest.length.clamp(0, 6),
                    separatorBuilder: (_, _) => const SizedBox(width: Space.sm),
                    itemBuilder: (_, i) => DetectionChip(state.latest[i]),
                  ),
          ),
          const SizedBox(height: Space.md),
          Row(
            children: [
              Expanded(
                child: _RoundAction(
                  // Idle happens after the app went to the background: offer Start here too.
                  icon: running ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  label: running ? l.pause : (paused ? l.resume : l.startDetection),
                  color: Palette.tealBright,
                  foreground: Palette.navy,
                  onPressed: state.status == DetectionStatus.starting
                      ? null
                      : () {
                          tapHaptic(ref);
                          if (running) {
                            controller.pause();
                          } else if (paused) {
                            controller.resume();
                          } else {
                            controller.start();
                          }
                        },
                ),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: _RoundAction(
                  icon: Icons.mic_rounded,
                  label: l.ask,
                  color: Palette.navyLight,
                  foreground: Colors.white,
                  onPressed: () => Navigator.of(context).pushNamed(Routes.assistant, arguments: true),
                ),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: _RoundAction(
                  icon: Icons.stop_rounded,
                  label: l.stop,
                  color: colors.critical,
                  foreground: Colors.black,
                  onPressed: () async {
                    tapHaptic(ref);
                    await controller.stop();
                    if (context.mounted) Navigator.of(context).maybePop();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.foreground,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color foreground;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: color,
        foregroundColor: foreground,
        minimumSize: const Size.fromHeight(Targets.hero),
        padding: const EdgeInsets.symmetric(vertical: Space.sm),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.lg)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 30),
          Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: foreground)),
        ],
      ),
    );
  }
}
