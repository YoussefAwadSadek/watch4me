import 'package:flutter/material.dart';

/// watch4me palette: a velvet screening room lit by a warm blush
/// projector glow. One accent (blush); everything else is velvet tones.
///
/// Many names below are kept from earlier versions of the app (for example
/// `primaryYellow`) so existing screens keep compiling; they all point at
/// the watch4me palette now.
class AppColors {
  // ── Core palette ──────────────────────────────────────────────
  static const Color blush = Color(0xFFFFB4A2); // actions, focus, selection
  static const Color primaryDeep = Color(0xFFF28C7A); // pressed state
  static const Color onPrimary = Color(0xFF1A0B12); // text and icons on blush
  static const Color velvet = Color(0xFF1A0B12); // screen background
  static const Color surface = Color(0xFF26121B); // sheets, bars, cards
  static const Color field = Color(0xFF321A26); // inputs
  static const Color stroke = Color(0xFF4A2637); // borders and dividers
  static const Color ivory = Color(0xFFFBEFEA); // primary text
  static const Color muted = Color(0xFFB9939F); // secondary text
  static const Color error = Color(0xFFFF5C6C);

  // ── Accent (blush) ────────────────────────────────────────────
  static const Color primaryColor = blush;
  static const Color yellow = blush;
  static const Color primaryYellow = blush;
  static const Color primary = blush;
  static const Color kYellowColor = blush;
  static const Color amberYellow = blush;
  static const Color starYellow = blush; // rating stars
  static const Color circularProgressIndicator = blush;
  static const Color genreSelected = blush;

  // ── Backgrounds & surfaces ───────────────────────────────────
  static const Color white54 = Color(0x8AFBEFEA);
  static const Color navBarBackground = surface;
  static const Color iconInactive = ivory;
  static const Color scaffoldBackground = velvet;
  static const Color background = velvet;
  static const Color darkBackground = velvet;
  static const Color homeBackground = velvet;
  static const Color homeBackgroundTranslucent = Color(0xBB1A0B12);
  static const Color surfaceColor = surface;
  static const Color inputFill = field;
  static const Color fieldColor = field;

  // ── Text & hints ─────────────────────────────────────────────
  static const Color white = ivory;
  static const Color textWhite = ivory;
  static const Color hintColor = muted;

  // ── Basic & status colors ────────────────────────────────────
  static const Color black = Color(0xFF0E060A); // deepest velvet
  static const Color shadowBlack = Color(0x660E060A);
  static const Color red = error;
  static const Color green = Color(0xFF5FD3A0);
  static const Color teal = Color(0xFF5FC9C0);
  static const Color orange = Color(0xFFFFA36B);
  static const Color grey800 = stroke;
  static const Color darkGrey = surface;

  // ── Opacity variations ───────────────────────────────────────
  static const Color white70 = Color(0xB3FBEFEA);
  static const Color op70black = Color(0xB31A0B12);
  static const Color backgroundScrim = Color(0x8A1A0B12); // velvet 54%
  static const Color backgroundFade = Color(0xDE1A0B12); // velvet 87%
  static const Color transparent = Color(0x00000000);

  // ── Icons ────────────────────────────────────────────────────
  static const Color white38 = Color(0x61FBEFEA);
  static const Color grey = surface;
}
