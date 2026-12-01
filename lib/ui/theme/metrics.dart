import 'package:flutter/painting.dart';

/// Size of the virtual screen every overlay is laid out in, in virtual px:
/// the same 2:1 space as the Flame camera, so the HUD lines up with the grid.
const Size virtualScreen = Size(384, 192);

/// Spacing scale, in virtual px: gaps between widgets.
abstract final class Space {
  static const double xxs = 1;
  static const double xs = 2;
  static const double sm = 3;
  static const double md = 4;
  static const double lg = 6;
  static const double xl = 8;
  static const double xxl = 12;
}

/// Line widths.
abstract final class Stroke {
  /// Outlines at rest: buttons, boxes, bars.
  static const double hairline = 0.5;

  /// PET window frames.
  static const double thin = 1;

  /// The focus and selection frames.
  static const double focus = 1.5;
}

/// The cut corners of the PET look.
abstract final class Bevel {
  static const double window = 4;
  static const double button = 3;
}

/// Paddings shared by the components.
abstract final class Insets {
  /// Around a screen's content.
  static const screen = EdgeInsets.all(Space.md);

  /// Inside a window or a box.
  static const window = EdgeInsets.all(Space.md);

  /// Inside a window's title bar ("> DECK").
  static const titleBar = EdgeInsets.fromLTRB(Space.md, 1, Space.md, 0);

  /// Inside a screen's title bar and a dialog's.
  static const heading = EdgeInsets.fromLTRB(Space.xl, Space.xs, Space.xl, 1);

  /// Inside a button: room enough that the focus frame never touches the
  /// text.
  static const button = EdgeInsets.symmetric(
    horizontal: Space.lg,
    vertical: Space.sm,
  );

  /// Inside the buttons with small text (tabs, filters, list options).
  static const buttonSmall = EdgeInsets.symmetric(
    horizontal: Space.lg,
    vertical: Space.xs,
  );

  /// Inside the tight buttons ("-", "+").
  static const buttonCompact = EdgeInsets.fromLTRB(Space.md, 1, Space.md, 0);

  /// Inside a button holding only art.
  static const buttonIcon = EdgeInsets.all(Space.xs);
}

/// Opacities.
abstract final class Fade {
  /// A card or item that can't be afforded or was already taken.
  static const double dimmed = 0.45;

  /// A locked deck.
  static const double locked = 0.35;
}

/// Durations of the interface's own animations.
abstract final class Motion {
  /// A blinking frame (the map's next nodes).
  static const blink = Duration(milliseconds: 500);

  /// A bar filling up (the career XP).
  static const fill = Duration(milliseconds: 900);
}
