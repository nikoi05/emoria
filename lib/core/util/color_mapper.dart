import 'package:emoria_anki_like/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

// ── Color Mapper ──────────────────────────────────────────────────────────────
// Converts Color values to/from JSON-safe representations.
//what
// JSON format:
//   { "r": 255, "g": 100, "b": 80, "a": 255 }
//
// Usage:
//   final json = ColorMapper.toJson(SunsetPalette.softCoral);
//   final color = ColorMapper.fromJson(json);
//   final hex = ColorMapper.toHex(SunsetPalette.softCoral); // "#F58F7C"

class ColorMapper {
  ColorMapper._();

  // ── Single color ─────────────────────────────────────────────────────────────

  /// Converts a [Color] to a JSON map with r, g, b, a (0–255 each).
  static Map<String, int> toJson(Color color) => {
        'r': color.r.round(),
        'g': color.g.round(),
        'b': color.b.round(),
        'a': color.a.round(),
      };

  /// Reconstructs a [Color] from a JSON map produced by [toJson].
  static Color fromJson(Map<String, dynamic> json) => Color.fromARGB(
        json['a'] as int,
        json['r'] as int,
        json['g'] as int,
        json['b'] as int,
      );

  /// Returns a CSS-style hex string e.g. `"#F58F7C"`.
  /// Pass `includeAlpha: true` to get `"#AAF58F7C"` format.
  static String toHex(Color color, {bool includeAlpha = false}) {
    final r = color.r.round().toRadixString(16).padLeft(2, '0');
    final g = color.g.round().toRadixString(16).padLeft(2, '0');
    final b = color.b.round().toRadixString(16).padLeft(2, '0');
    if (includeAlpha) {
      final a = color.a.round().toRadixString(16).padLeft(2, '0');
      return '#$a$r$g$b'.toUpperCase();
    }
    return '#$r$g$b'.toUpperCase();
  }

  /// Parses a hex string (`"#F58F7C"` or `"F58F7C"`) into a [Color].
  static Color fromHex(String hex) {
    final clean = hex.replaceFirst('#', '');
    if (clean.length == 6) {
      return Color(int.parse('FF$clean', radix: 16));
    } else if (clean.length == 8) {
      return Color(int.parse(clean, radix: 16));
    }
    throw ArgumentError('Invalid hex color: $hex');
  }

  // ── Palette helpers ───────────────────────────────────────────────────────────

  /// Converts a list of [Color]s to a JSON list.
  static List<Map<String, int>> paletteToJson(List<Color> colors) =>
      colors.map(toJson).toList();

  /// Converts the full [CardPalettes.swatches] to a labeled JSON map.
  ///
  /// Output shape:
  /// ```json
  /// {
  ///   "sunset": [
  ///     { "name": "lightPeach", "hex": "#F7C8A9", "r": 247, "g": 200, "b": 169, "a": 255 },
  ///     ...
  ///   ],
  ///   "ocean":  [ ... ],
  ///   "forest": [ ... ]
  /// }
  /// ```
  static Map<String, List<Map<String, dynamic>>> allPalettesToJson() {
    final names  = ['sunset', 'ocean', 'forest'];
    final labels = [
      ['lightPgieach', 'softCoral', 'mutedApricot', 'terraCotta'],
      ['paleSky', 'seafoam', 'teal', 'deepNavy'],
      ['softSage', 'mutedOlive', 'forestGreen', 'sandstone'],
    ];

    return {
      for (var i = 0; i < CardPalettes.swatches.length; i++)
        names[i]: List.generate(
          CardPalettes.swatches[i].length,
          (j) {
            final color = CardPalettes.swatches[i][j];
            return {
              'name': labels[i][j],
              'hex': toHex(color),
              ...toJson(color),
            };
          },
        ),
    };
  }
}
