import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../app/routing/routes.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../core/accessibility/feedback.dart';
import '../settings/settings_controller.dart';

class _Page {
  const _Page(this.icon, this.title, this.body, {this.note});
  final IconData icon;
  final String title;
  final String body;
  final String? note;
}

List<_Page> _pagesFor(AppLocalizations l) => [
  _Page(Icons.visibility_rounded, l.onbTitle1, l.onbBody1),
  _Page(Icons.warning_amber_rounded, l.onbTitle2, l.onbBody2, note: l.onbNote2),
  _Page(Icons.record_voice_over_rounded, l.onbTitle3, l.onbBody3),
  _Page(Icons.lock_rounded, l.onbTitle4, l.onbBody4, note: l.onbNote4),
];
const _pageCount = 4;

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pageCount - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    tapHaptic(ref);
    await ref.read(settingsProvider.notifier).update((s) => s.copyWith(onboardingComplete: true));
    if (mounted) Navigator.of(context).pushReplacementNamed(Routes.home);
  }

  void _next() {
    tapHaptic(ref);
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce) {
      _controller.jumpToPage(_index + 1);
    } else {
      _controller.nextPage(duration: Motion.normal, curve: Motion.enter);
    }
  }

  void _onPageChanged(int i) {
    setState(() => _index = i);
    final l = context.l10n;
    announce(context, '${l.onbPageOf(i + 1, _pageCount)}. ${_pagesFor(l)[i].title}');
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l = context.l10n;
    final pages = _pagesFor(l);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Space.sm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AnimatedOpacity(
                        opacity: _isLast ? 0 : 1,
                        duration: Motion.fast,
                        child: TextButton(
                          onPressed: _isLast ? null : _finish,
                          child: Semantics(label: l.onbSkipLabel, excludeSemantics: true, child: Text(l.onbSkip)),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: pages.length,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (_, i) => _OnboardingPage(page: pages[i], index: i),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.xl, Space.lg, Space.xl, Space.xl),
                  child: Column(
                    children: [
                      Semantics(
                        container: true,
                        label: l.onbPageOf(_index + 1, pages.length),
                        excludeSemantics: true,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var i = 0; i < pages.length; i++)
                              AnimatedContainer(
                                duration: Motion.normal,
                                curve: Motion.enter,
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                width: i == _index ? 28 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: i == _index ? AppColors.of(context).accent : scheme.outlineVariant,
                                  borderRadius: BorderRadius.circular(Radii.pill),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: Space.xl),
                      FilledButton(
                        onPressed: _isLast ? _finish : _next,
                        child: Text(_isLast ? l.onbGetStarted : l.onbNext),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.page, required this.index});

  final _Page page;
  final int index;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: Space.xl),
      child: Column(
        children: [
          const SizedBox(height: Space.xl),
          _Illustration(icon: page.icon, warning: index == 1),
          const SizedBox(height: Space.xxl),
          Semantics(
            container: true,
            header: true,
            child: Text(page.title, style: text.headlineMedium, textAlign: TextAlign.center),
          ),
          const SizedBox(height: Space.md),
          Text(
            page.body,
            style: text.bodyLarge?.copyWith(color: text.bodyMedium?.color),
            textAlign: TextAlign.center,
          ),
          if (page.note case final note?) ...[
            const SizedBox(height: Space.xl),
            Container(
              padding: const EdgeInsets.all(Space.lg),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(Radii.md),
                border: Border.all(color: colors.cardBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, color: colors.accent),
                  const SizedBox(width: Space.md),
                  Expanded(child: Text(note, style: text.bodyMedium)),
                ],
              ),
            ),
          ],
          const SizedBox(height: Space.xl),
        ],
      ),
    );
  }
}

/// Simple vector illustration: soft concentric rings around a navy medallion.
class _Illustration extends StatelessWidget {
  const _Illustration({required this.icon, required this.warning});

  final IconData icon;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ring = dark ? Palette.softBlueDark : Palette.softBlue;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: 220,
        child: Stack(
          alignment: Alignment.center,
          children: [
            for (final (size, alpha) in [(220.0, 0.06), (172.0, 0.10), (128.0, 0.16)])
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ring.withValues(alpha: alpha),
                ),
              ),
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Palette.navyLight, Palette.navy],
                ),
                boxShadow: [
                  BoxShadow(color: Palette.navy.withValues(alpha: 0.3), blurRadius: 24, offset: const Offset(0, 10)),
                ],
              ),
              child: Icon(icon, size: 44, color: warning ? Palette.warningDark : Palette.tealBright),
            ),
          ],
        ),
      ),
    );
  }
}
