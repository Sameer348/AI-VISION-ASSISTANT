import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../app/routing/routes.dart';
import '../../app/theme/tokens.dart';
import '../../shared/widgets/brand_mark.dart';
import '../settings/settings_controller.dart';

/// Continues the native navy launch screen, then routes to onboarding or home.
/// Kept short: a long splash costs screen-reader users time for nothing.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: Motion.slow);
  late final _curve = CurvedAnimation(parent: _controller, curve: Motion.enter);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final reduceMotion = MediaQuery.disableAnimationsOf(context);
      if (reduceMotion) {
        _controller.value = 1;
      } else {
        await _controller.forward();
        await Future<void>.delayed(const Duration(milliseconds: 350));
      }
      if (!mounted) return;
      final done = ref.read(settingsProvider).onboardingComplete;
      Navigator.of(context).pushReplacementNamed(done ? Routes.home : Routes.onboarding);
    });
  }

  @override
  void dispose() {
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Palette.navy,
        body: Semantics(
          container: true,
          label: l.splashStarting,
          liveRegion: true,
          child: Center(
            // Scrollable so the column never overflows at 200%+ text on small phones.
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Space.xl),
              child: FadeTransition(
                opacity: _curve,
                child: ScaleTransition(
                  scale: Tween(begin: 0.88, end: 1.0).animate(_curve),
                  child: ExcludeSemantics(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const BrandMark(size: 112),
                        const SizedBox(height: Space.xl),
                        Text(l.appTitle, style: text.headlineSmall?.copyWith(color: Colors.white)),
                        const SizedBox(height: Space.sm),
                        Text(l.splashTagline, style: text.bodyMedium?.copyWith(color: Colors.white70)),
                        const SizedBox(height: Space.xxl),
                        SizedBox(
                          width: 96,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(Radii.pill),
                            child: const LinearProgressIndicator(
                              minHeight: 4,
                              color: Palette.tealBright,
                              backgroundColor: Color(0x33FFFFFF),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
