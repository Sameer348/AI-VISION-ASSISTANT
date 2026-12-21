import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../services/ai/detection.dart';

/// Text that may be Urdu: laid out right-to-left when it contains Arabic script.
class SpokenText extends StatelessWidget {
  const SpokenText(this.text, {super.key, this.style, this.maxLines});

  final String text;
  final TextStyle? style;
  final int? maxLines;

  static final _arabic = RegExp(r'[\u0600-\u06FF]');

  @override
  Widget build(BuildContext context) {
    final rtl = _arabic.hasMatch(text);
    return Text(
      text,
      style: style,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      textAlign: TextAlign.start,
    );
  }
}

Color hazardColor(BuildContext context, HazardLevel level) {
  final c = AppColors.of(context);
  return switch (level) {
    HazardLevel.critical => c.critical,
    HazardLevel.caution => c.warning,
    HazardLevel.info => c.accent,
  };
}

IconData categoryIcon(HazardCategory c) => switch (c) {
  HazardCategory.vehicle => Icons.directions_car_rounded,
  HazardCategory.person => Icons.person_rounded,
  HazardCategory.animal => Icons.pets_rounded,
  HazardCategory.obstacle => Icons.chair_rounded,
  HazardCategory.trafficControl => Icons.traffic_rounded,
  HazardCategory.object => Icons.category_rounded,
};

/// Compact "Chair · Left · 87%" chip for the live view.
class DetectionChip extends StatelessWidget {
  const DetectionChip(this.d, {super.key});
  final Detection d;

  @override
  Widget build(BuildContext context) {
    final color = hazardColor(context, d.level);
    final pct = (d.score * 100).round();
    final l = context.l10n;
    return Semantics(
      container: true,
      label: l.chipLabel(l.object(d.label), l.direction(d.direction), pct),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: Space.md),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(Radii.pill),
          border: Border.all(color: color.withValues(alpha: 0.6)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(categoryIcon(d.category), size: 18, color: color),
            const SizedBox(width: Space.xs + 2),
            Text(
              '${l.object(d.label)} · ${l.direction(d.direction)} · $pct%',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

/// High-contrast banner for critical hazards. Concise by design.
class HazardBanner extends StatelessWidget {
  const HazardBanner({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: context.l10n.hazardAlert(text),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(Space.lg),
        decoration: BoxDecoration(
          color: Palette.critical,
          borderRadius: BorderRadius.circular(Radii.md),
          boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 16)],
        ),
        child: Row(
          children: [
            const Icon(Icons.warning_rounded, color: Colors.white, size: 32),
            const SizedBox(width: Space.md),
            Expanded(
              child: SpokenText(
                text,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Draws model boxes over the camera preview (helps low-vision users and debugging).
class DetectionBoxesPainter extends CustomPainter {
  DetectionBoxesPainter(this.detections, this.nameOf);
  final List<Detection> detections;

  /// Label text in the UI language.
  final String Function(String label) nameOf;

  @override
  void paint(Canvas canvas, Size size) {
    for (final d in detections) {
      final color = switch (d.level) {
        HazardLevel.critical => Palette.criticalDark,
        HazardLevel.caution => Palette.warningDark,
        HazardLevel.info => Palette.tealBright,
      };
      final r = Rect.fromLTRB(
        d.box.left * size.width,
        d.box.top * size.height,
        d.box.right * size.width,
        d.box.bottom * size.height,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(10)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = color,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: ' ${nameOf(d.label)} ${(d.score * 100).round()}% ',
          style: TextStyle(color: Palette.navy, backgroundColor: color, fontSize: 14, fontWeight: FontWeight.w700),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: size.width);
      tp.paint(canvas, Offset(r.left, (r.top - tp.height).clamp(0, size.height - tp.height)));
      tp.dispose();
    }
  }

  @override
  bool shouldRepaint(DetectionBoxesPainter old) => old.detections != detections;
}
