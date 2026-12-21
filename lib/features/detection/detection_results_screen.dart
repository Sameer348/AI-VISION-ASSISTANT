import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../services/ai/detection.dart';
import '../../services/providers.dart';
import '../../shared/widgets/detection_widgets.dart';
import '../../shared/widgets/surfaces.dart';
import 'detection_controller.dart';

/// Alerts from this session (kept in memory only), with direction,
/// confidence, hazard category and time. Distance is shown as not measured.
class DetectionResultsScreen extends ConsumerWidget {
  const DetectionResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(detectionProvider);
    final now = ref.read(clockProvider)();
    final text = Theme.of(context).textTheme;
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.detectionResults)),
      body: SafeArea(
        top: false,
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
                AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExcludeSemantics(child: Icon(Icons.straighten_rounded, color: AppColors.of(context).accent)),
                      const SizedBox(width: Space.md),
                      Expanded(child: Text(l.distanceNotMeasured, style: text.bodyMedium)),
                    ],
                  ),
                ),
                if (s.latest.isNotEmpty) ...[
                  SectionHeader(l.inViewNow),
                  for (final d in s.latest) ...[_ResultTile(d: d), const SizedBox(height: Space.sm)],
                ],
                SectionHeader(l.recentAlerts),
                if (s.log.isEmpty)
                  AppCard(
                    padding: const EdgeInsets.all(Space.xl),
                    child: Column(
                      children: [
                        ExcludeSemantics(
                          child: Icon(Icons.notifications_none_rounded, size: 40, color: text.bodyMedium?.color),
                        ),
                        const SizedBox(height: Space.md),
                        Text(l.noAlertsYet, style: text.titleMedium),
                        const SizedBox(height: Space.xs),
                        Text(l.noAlertsBody, style: text.bodyMedium, textAlign: TextAlign.center),
                      ],
                    ),
                  )
                else
                  for (final e in s.log) ...[
                    _ResultTile(d: e.detection, ago: now.difference(e.at)),
                    const SizedBox(height: Space.sm),
                  ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultTile extends StatelessWidget {
  const _ResultTile({required this.d, this.ago});
  final Detection d;
  final Duration? ago;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final color = hazardColor(context, d.level);
    final pct = (d.score * 100).round();
    final l = context.l10n;
    final level = l.level(d.level);
    final name = l.object(d.label);
    final when = ago == null ? l.now : l.ago(ago!);
    return Semantics(
      container: true,
      label: '$name. ${l.direction(d.direction)}. ${l.confidence(pct)}. ${l.category(d.category)}. $level. $when.',
      excludeSemantics: true,
      child: AppCard(
        child: Row(
          children: [
            IconBadge(categoryIcon(d.category), color: color),
            const SizedBox(width: Space.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: text.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    '${l.direction(d.direction)} · ${l.confidence(pct)} · ${l.category(d.category)}',
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: Space.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                StatusPill(label: level, color: color),
                const SizedBox(height: Space.xs),
                Text(when, style: text.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
