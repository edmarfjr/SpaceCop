import 'package:flutter/painting.dart';

import 'palette.dart';

/// The game's only font, `assets/fonts/pixel.ttf`.
const String pixelFont = 'Pixel';

/// Type scale in virtual px. Nothing is smaller than [small].
abstract final class GbText {
  /// Captions, prices, piles, window title bars.
  static const small = TextStyle(
    fontFamily: pixelFont,
    fontSize: 7,
    color: AppColors.text,
    height: 1.1,
    //shadows: pixelOutline(size: 0.5),
  );

  /// Running text and buttons.
  static const body = TextStyle(
    fontFamily: pixelFont,
    fontSize: 8,
    color: AppColors.text,
    height: 1.15,
  );

  /// A screen's title.
  static const title = TextStyle(
    fontFamily: pixelFont,
    fontSize: 11,
    color: AppColors.text,
    fontWeight: FontWeight.bold,
  );

  // Common tints of [small].

  /// Labels beside a value, secondary lines.
  static final muted = small.copyWith(color: AppColors.textMuted);

  /// Hints and what is not available.
  static final disabled = small.copyWith(color: AppColors.textDisabled);

  /// A value or a line that should stand out.
  static final highlight = small.copyWith(color: AppColors.highlight);
}

/// A [size] px pixel outline around text, in [color]: keeps it readable over
/// art. Used by the cards and the texts the battle draws.
List<Shadow> pixelOutline({
  double size = 0.5,
  Color color = Pico.black,
  double blur = 0,
}) => [
  for (final (dx, dy) in _outlineOffsets)
    Shadow(offset: Offset(dx, dy) * size, color: color, blurRadius: blur),
];

const List<Shadow> pixelOutlineConst = [
  Shadow(offset: Offset(1.0, 1.0), color: Pico.black, blurRadius: 0),
];

/// Every direction around the glyph, at full and half a step.
const _outlineOffsets = [
  (1.0, 1.0), (-1.0, 1.0), (1.0, -1.0), (-1.0, -1.0), //
  (1.0, 0.0), (-1.0, 0.0), (0.0, 1.0), (0.0, -1.0), //
  (1.0, 0.5), (-1.0, 0.5), (1.0, -0.5), (-1.0, -0.5), //
  (0.0, 0.5), (0.0, -0.5), //
  (0.5, 1.0), (-0.5, 1.0), (0.5, -1.0), (-0.5, -1.0), //
  (0.5, 0.0), (-0.5, 0.0),
];
