import 'package:flutter/material.dart';

import '../feedback.dart';
import '../theme.dart';

/// How much room a [PetButton] takes.
enum PetButtonSize {
  /// Body text, the usual padding: most buttons.
  regular(Insets.button, GbText.body),

  /// Small text: tabs, filters, list options, the map's header.
  small(Insets.buttonSmall, GbText.small),

  /// Body text, tight padding: "-" and "+".
  compact(Insets.buttonCompact, GbText.body),

  /// Only art inside.
  icon(Insets.buttonIcon, GbText.title);

  const PetButtonSize(this.padding, this.textStyle);

  final EdgeInsets padding;
  final TextStyle textStyle;
}

/// The game's button: every button in the interface is one (see
/// [petButtonStyle] for the look). Tapping it gives the menu feedback
/// ([withTap]) unless [feedback] is off; a null [onPressed] disables it.
class PetButton extends StatelessWidget {
  /// A button showing [label].
  const PetButton({
    super.key,
    required String this.label,
    required this.onPressed,
    this.variant = PetButtonVariant.standard,
    this.size = PetButtonSize.regular,
    this.selected = false,
    this.active = false,
    this.autofocus = false,
    this.focusNode,
    this.onFocusChange,
    this.focusable = true,
    this.feedback = true,
    this.fixedSize,
  }) : child = null;

  /// A button showing [child] (art, rich text, a row).
  const PetButton.custom({
    super.key,
    required Widget this.child,
    required this.onPressed,
    this.variant = PetButtonVariant.standard,
    this.size = PetButtonSize.regular,
    this.selected = false,
    this.active = false,
    this.autofocus = false,
    this.focusNode,
    this.onFocusChange,
    this.focusable = true,
    this.feedback = true,
    this.fixedSize,
  }) : label = null;

  final String? label;
  final Widget? child;
  final VoidCallback? onPressed;
  final PetButtonVariant variant;
  final PetButtonSize size;

  /// The current option of a choice: framed and written in yellow.
  final bool selected;

  /// The tab shown: filled like the focus.
  final bool active;

  final bool autofocus;
  final FocusNode? focusNode;
  final ValueChanged<bool>? onFocusChange;

  /// Off for buttons played only by touch (the battle's icons), so the
  /// keyboard focus never lands on them.
  final bool focusable;

  /// Off when [onPressed] gives its own feedback.
  final bool feedback;

  final Size? fixedSize;

  @override
  Widget build(BuildContext context) {
    final button = TextButton(
      autofocus: autofocus,
      focusNode: focusNode,
      onFocusChange: onFocusChange,
      style: petButtonStyle(
        variant: variant,
        selected: selected,
        active: active,
        padding: size.padding,
        textStyle: size.textStyle,
        fixedSize: fixedSize,
      ),
      onPressed: feedback ? withTap(onPressed) : onPressed,
      child: child ?? Text(label!),
    );
    return focusable ? button : ExcludeFocus(child: button);
  }
}

/// A square button with only [icon] in it: the pause, the deck and the
/// map's legend, in a corner of the battle and the map.
class PetIconButton extends StatelessWidget {
  const PetIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.active = false,
  });

  /// Sized for the 16 px art (8 px drawn at 2x).
  static const size = Size(22, 20);

  final Widget icon;
  final VoidCallback onPressed;

  /// Filled while what it opens is open.
  final bool active;

  @override
  Widget build(BuildContext context) => PetButton.custom(
    size: PetButtonSize.icon,
    fixedSize: size,
    active: active,
    // Played by touch, over a game that takes the keys.
    focusable: false,
    onPressed: onPressed,
    child: icon,
  );
}
