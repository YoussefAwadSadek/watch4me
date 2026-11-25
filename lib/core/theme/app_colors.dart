import 'package:flutter/material.dart';

/// watch4me palette: a velvet screening room lit by a warm blush
/// projector glow. One accent (blush); everything else is velvet tones.
class AppColors {
  // Accent
  // Blush: actions, focus, selection.
  static const Color primary = Color(0xffFFB4A2);
  static const Color primaryDeep = Color(0xffF28C7A); // pressed state
  static const Color onPrimary = Color(0xff1A0B12); // text and icons on blush

  // Surfaces, darkest to lightest
  static const Color background = Color(0xff1A0B12); // velvet
  static const Color surface = Color(0xff26121B); // sheets
  static const Color field = Color(0xff321A26); // inputs
  static const Color stroke = Color(0xff4A2637); // borders and dividers

  // Text
  static const Color white = Color(0xffFBEFEA); // ivory, primary text
  static const Color muted = Color(0xffB9939F); // secondary text
  static const Color black = Color(0xff0E060A);

  static const Color error = Color(0xffFF5C6C);
}
