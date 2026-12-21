import 'package:flutter/material.dart';

/// Raw brand palette. Components read colors from [Theme] / [AppColors],
/// never from here directly, so light and dark stay consistent.
///
/// Every text-bearing pair below meets WCAG AA (>= 4.5:1) on its background.
abstract final class Palette {
  static const navy = Color(0xFF0B1F3A); // primary, launch background
  static const navyLight = Color(0xFF1B3B6B); // gradient top
  static const softBlue = Color(0xFF4F7CEB);
  static const softBlueDark = Color(0xFF9DB8FF);
  static const teal = Color(0xFF0F766E); // accent on light (5.4:1 on white)
  static const tealBright = Color(0xFF2DD4BF); // accent on dark / on navy

  static const offWhite = Color(0xFFF5F6FA);
  static const charcoal = Color(0xFF111316);
  static const charcoalRaised = Color(0xFF1B1E23);

  static const success = Color(0xFF15803D);
  static const successDark = Color(0xFF4ADE80);
  static const warning = Color(0xFFB45309);
  static const warningDark = Color(0xFFFBBF24);
  static const critical = Color(0xFFC81E1E);
  static const criticalDark = Color(0xFFFF7A7A);
}

/// 4pt spacing scale.
abstract final class Space {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
}

abstract final class Radii {
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const pill = 999.0;
}

abstract final class Motion {
  static const fast = Duration(milliseconds: 160);
  static const normal = Duration(milliseconds: 280);
  static const slow = Duration(milliseconds: 600);
  static const enter = Curves.easeOutCubic;
}

/// Accessibility sizing. Larger than the 48dp/44pt platform minimum on purpose:
/// the primary audience navigates by touch exploration.
abstract final class Targets {
  static const min = 56.0;
  static const hero = 72.0;
}
