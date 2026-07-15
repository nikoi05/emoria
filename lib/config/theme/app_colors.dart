import 'package:flutter/material.dart';

class AppColors {
 static const Color splashBackground = Color(0xFFE9C6DD);
 static const Color splashText = Color(0xFFD78989);
 static const Color appBackground =  Color(0xFFF8F4F2);

 static const LinearGradient landingGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFE9C6DD),
    Color(0xFFF3D4D4),
    Color(0xFFD78989), // Fixed the closing parenthesis typo here
  ], // Added the missing list bracket here
);

}


// 1. Sunset Hues ───────────────────────────────────────────────────────────────
class SunsetPalette {
  SunsetPalette._();

  static const Color lightPeach  = Color(0xFFF7C8A9);
  static const Color softCoral   = Color(0xFFF58F7C);
  static const Color mutedApricot = Color(0xFFF5AC6D);
  static const Color terraCotta  = Color(0xFFC0684C);

  static const LinearGradient gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [lightPeach, softCoral],
  );
}

// 2. Ocean Depths ──────────────────────────────────────────────────────────────
class OceanPalette {
  OceanPalette._();

  static const Color paleSky   = Color(0xFFA3D8F4);
  static const Color seafoam   = Color(0xFF98E1C8);
  static const Color teal      = Color(0xFF5A8F9B);
  static const Color deepNavy  = Color(0xFF475B6F);

  static const LinearGradient gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [paleSky, seafoam],
  );
}

// 3. Forest Floor ──────────────────────────────────────────────────────────────
class ForestPalette {
  ForestPalette._();

  static const Color softSage    = Color(0xFF94A790);
  static const Color mutedOlive  = Color(0xFFA6B986);
  static const Color forestGreen = Color(0xFF687D65);
  static const Color sandstone   = Color(0xFFD6C5AD);

  static const LinearGradient gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [softSage, mutedOlive],
  );
}

// ── Convenience list ──────────────────────────────────────────────────────────
// Useful for cycling through palettes when assigning colors to decks.
// Index 0 → Sunset, 1 → Ocean, 2 → Forest.

class CardPalettes {
  CardPalettes._();

  static const List<List<Color>> swatches = [
    [
      SunsetPalette.lightPeach,
      SunsetPalette.softCoral,
      SunsetPalette.mutedApricot,
      SunsetPalette.terraCotta,
    ],
    [
      OceanPalette.paleSky,
      OceanPalette.seafoam,
      OceanPalette.teal,
      OceanPalette.deepNavy,
    ],
    [
      ForestPalette.softSage,
      ForestPalette.mutedOlive,
      ForestPalette.forestGreen,
      ForestPalette.sandstone,
    ],
  ];

  static const List<LinearGradient> gradients = [
    SunsetPalette.gradient,
    OceanPalette.gradient,
    ForestPalette.gradient,
  ];

  /// Returns a palette index (0–2) derived from a deck name so the
  /// same deck always gets the same palette.
  static int indexForName(String name) =>
      name.isEmpty ? 0 : name.codeUnitAt(0) % swatches.length;

  /// Returns the accent (darkest) color for a given deck name.
  static Color accentForName(String name) {
    final i = indexForName(name);
    return swatches[i].last;
  }

  /// Returns the gradient for a given deck name.
  static LinearGradient gradientForName(String name) =>
      gradients[indexForName(name)];
}
