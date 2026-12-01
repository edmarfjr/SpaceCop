import 'package:flutter/painting.dart';

import '../../domain/chips/battle_chip.dart' show ChipFamily, ChipType;
import '../../domain/rarity.dart';

/// The Picotron palette (PICO-8's 16 colors plus 16 more): the only colors
/// used inside the screen, by Flutter and Flame alike. See DESIGN.md.
///
/// Widgets should prefer the semantic names of [AppColors]; reach for a raw
/// [Pico] color only for art-specific tints (jack-in bands, map edges...).
abstract final class Pico {
  // 0-15, inherited from PICO-8.
  static const black = Color(0xFF000000);
  static const darkBlue = Color(0xFF1D2B53);
  static const darkPurple = Color(0xFF7E2553);
  static const darkGreen = Color(0xFF008751);
  static const brown = Color(0xFFAB5236);
  static const darkGray = Color(0xFF5F574F);
  static const lightGray = Color(0xFFC2C3C7);
  static const white = Color(0xFFFFF1E8);
  static const red = Color(0xFFFF004D);
  static const orange = Color(0xFFFFA300);
  static const yellow = Color(0xFFFFFF27);
  static const green = Color(0xFF00E756);
  static const blue = Color(0xFF29ADFF);
  static const lavender = Color(0xFF83769C);
  static const pink = Color(0xFFFF77A8);
  static const peach = Color(0xFFFFCCAA);

  // 16-31, Picotron only.
  static const onyx = Color(0xFF291814);
  static const midnight = Color(0xFF111D35);
  static const plum = Color(0xFF422136);
  static const forest = Color(0xFF125359);
  static const chocolate = Color(0xFF742F29);
  static const eggplant = Color(0xFF49333B);
  static const beige = Color(0xFFA28879);
  static const lemon = Color(0xFFF3EF7D);
  static const burgundy = Color(0xFFBE1250);
  static const pumpkin = Color(0xFFFF6C24);
  static const lime = Color(0xFFA8E72E);
  static const jade = Color(0xFF00B543);
  static const royal = Color(0xFF065AB5);
  static const mauve = Color(0xFF754665);
  static const coral = Color(0xFFFF6E59);
  static const salmon = Color(0xFFFF9D81);
}

/// What each color means in the interface. Every widget picks its colors
/// here, so a change of look is a change of this file.
abstract final class AppColors {
  // ------------------------------------------------------------ backgrounds

  /// Behind the menus, under the [Scanlines].
  static const background = Pico.darkBlue;

  /// Behind the end-of-run screen.
  static const backgroundDeep = Pico.midnight;

  /// Behind the map, and inside the boxes that hold art or long text.
  static const backgroundInset = Pico.black;

  /// The scanlines over [background]: one dark line every 2 px.
  static const scanline = Pico.black;

  /// The map's background grid.
  static const mapGrid = Pico.midnight;

  /// Dims what is behind a dialog or a zoomed card.
  static const scrim = Color(0xB3000000); // Pico.black at 70%
  static const scrimStrong = Color(0xCC000000); // Pico.black at 80%

  /// Behind the deck view, over the battle or the map.
  static const overlay = Color(0xF21D2B53); // Pico.darkBlue at 95%

  // ---------------------------------------------------------------- windows

  /// Inside a PET window and a button.
  static const surface = Pico.midnight;

  /// A PET window's frame and its title bar: the system's color.
  static const frame = Pico.royal;

  /// The thin outline of the boxes with art or long text.
  static const frameMuted = Pico.lightGray;

  /// A button's outline at rest.
  static const buttonBorder = Pico.lavender;

  /// The list option buttons (spoils, event options).
  static const tile = Pico.forest;

  /// The event's title banner.
  static const banner = Pico.eggplant;

  // ------------------------------------------------------------------ text

  static const text = Pico.white;
  static const textMuted = Pico.lightGray;
  static const textDisabled = Pico.darkGray;

  /// Text on a filled accent ([focus], a banner, a badge).
  static const textOnAccent = Pico.midnight;

  // ------------------------------------------------------ states and accents

  /// The current or selected item: frame and text.
  static const highlight = Pico.yellow;

  /// The keyboard focus, Battle Network's cursor: the button filled in it.
  static const focus = Pico.blue;

  /// The focused button's frame.
  static const focusBorder = Pico.white;

  /// A button under the mouse: lit, but less than the [focus].
  static const hover = Pico.royal;

  /// Hurt, low HP, an enemy's life.
  static const danger = Pico.red;

  /// What something costs, what can't be undone, what is missing.
  static const caution = Pico.coral;

  /// Confirmations that lose something; the Nível de Ameaça.
  static const warning = Pico.orange;

  /// What is gained or healed.
  static const success = Pico.green;

  static const energy = Pico.blue;
  static const xp = Pico.blue;
  static const credits = Pico.yellow;

  /// The empty part of a bar.
  static const barTrack = Pico.chocolate;
}

/// Rarity of a card or relic: its label in the shop and the outline of a
/// card's name bar (common cards keep the frame's own).
Color rarityColor(Rarity rarity) => switch (rarity) {
  Rarity.common => Pico.lightGray,
  Rarity.uncommon => Pico.blue,
  Rarity.rare => Pico.orange,
};

/// Boss relics, which have no rarity of their own.
const bossColor = Pico.red;

/// Card family: the first line of a card's description, on the dark box.
Color familyColor(ChipFamily family) => switch (family) {
  ChipFamily.projectile => Pico.lavender,
  ChipFamily.explosive => Pico.pumpkin,
  ChipFamily.energy => Pico.blue,
  ChipFamily.melee => Pico.red,
  ChipFamily.equipment => Pico.white,
  ChipFamily.consumable => Pico.green,
  ChipFamily.tactical => Pico.darkGreen,
};

/// Card type: attack, support or recovery.
Color chipTypeColor(ChipType type) => switch (type) {
  ChipType.attack => Pico.red,
  ChipType.support => Pico.orange,
  ChipType.recovery => Pico.green,
};
