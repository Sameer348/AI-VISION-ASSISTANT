import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../l10n/l10n.dart';
import '../../shared/widgets/surfaces.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.helpSafety)),
      body: SafeArea(
        top: false,
        bottom: false, // list scrolls under the home indicator; inset added to padding below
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
                Container(
                  padding: const EdgeInsets.all(Space.lg),
                  decoration: BoxDecoration(
                    color: colors.critical.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(Radii.lg),
                    border: Border.all(color: colors.critical.withValues(alpha: 0.5), width: 1.5),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExcludeSemantics(child: Icon(Icons.shield_rounded, color: colors.critical, size: 28)),
                      const SizedBox(width: Space.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Semantics(
                              container: true,
                              header: true,
                              child: Text(l.helpNoticeTitle, style: text.titleMedium),
                            ),
                            const SizedBox(height: Space.xs),
                            Text(l.helpNoticeBody, style: text.bodyLarge),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                _Section(title: l.helpUseTitle, lines: [l.helpUse1, l.helpUse2, l.helpUse3]),
                _Section(title: l.helpStartTitle, lines: [l.helpStart1, l.helpStart2, l.helpStart3]),
                _Section(title: l.helpVoiceTitle, lines: [l.helpVoice1, l.helpVoice2, l.helpVoice3, l.helpVoice4]),
                _Section(title: l.helpCanTitle, lines: [l.helpCan1, l.helpCan2]),
                _Section(title: l.helpCantTitle, lines: [l.helpCant1, l.helpCant2, l.helpCant3]),
                _Section(title: l.helpLimitsTitle, lines: [l.helpLimits1, l.helpLimits2]),
                _Section(title: l.helpPrivacyTitle, lines: [l.helpPrivacy1, l.helpPrivacy2, l.helpPrivacy3]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.lines});

  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final accent = AppColors.of(context).accent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < lines.length; i++) ...[
                if (i > 0) const SizedBox(height: Space.md),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExcludeSemantics(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 9),
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                        ),
                      ),
                    ),
                    const SizedBox(width: Space.md),
                    Expanded(child: Text(lines[i], style: text.bodyLarge)),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
