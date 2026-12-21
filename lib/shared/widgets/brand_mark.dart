import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

/// The app's logo: a camera lens whose light becomes sound waves ("sight, spoken").
/// Geometry mirrors tool/make_icon.py so the launcher icon and in-app mark match.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 40, this.showTile = true});

  final double size;
  final bool showTile;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: DecoratedBox(
          decoration: showTile
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(size * 0.225),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Palette.navyLight, Palette.navy],
                  ),
                )
              : const BoxDecoration(),
          child: const CustomPaint(painter: _MarkPainter()),
        ),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  static const _cx = .38, _cy = .5;
  static const _lensR = .15, _lensW = .06, _coreR = .07;
  static const _sweep = 40 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final c = Offset(_cx * s, _cy * s);
    Paint stroke(Color color, double w) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * s
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(c, _lensR * s, stroke(Colors.white, _lensW));
    canvas.drawCircle(c, _coreR * s, Paint()..color = Palette.tealBright);
    canvas.drawCircle(c + Offset(.028 * s, -.028 * s), .02 * s, Paint()..color = Colors.white);
    for (final (r, color) in [(.28, Palette.tealBright), (.38, Colors.white)]) {
      canvas.drawArc(Rect.fromCircle(center: c, radius: r * s), -_sweep, 2 * _sweep, false, stroke(color, .055));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
