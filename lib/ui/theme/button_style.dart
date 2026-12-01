import 'package:flutter/material.dart';

import 'decorations.dart';
import 'metrics.dart';
import 'palette.dart';
import 'typography.dart';

/// What a button does, which sets its colors.
enum PetButtonVariant {
  /// Most buttons: white text on [AppColors.surface].
  standard,

  /// Something that can't be undone (abandon the run, skip the spoils):
  /// [AppColors.caution] text.
  danger,

  /// An option in a list (spoils, event options): [AppColors.tile] fill,
  /// small text aligned left.
  tile,
}

/// The PET button, the only button look in the game: [AppColors.surface]
/// fill, an [AppColors.buttonBorder] hairline and two cut corners. The
/// focus is Battle Network's cursor: the button filled in [AppColors.focus]
/// with a white frame.
///
/// [selected] marks the current option of a choice (a yellow frame and
/// text); [active] fills it like the focus (the tab shown).
///
/// Under the mouse, an enabled button lights up: [AppColors.hover] fill and
/// a white hairline (a selected one keeps its yellow frame). The focus and
/// [active] fill win over it.
ButtonStyle petButtonStyle({
  PetButtonVariant variant = PetButtonVariant.standard,
  bool selected = false,
  bool active = false,
  EdgeInsetsGeometry padding = Insets.button,
  TextStyle textStyle = GbText.body,
  Size? fixedSize,
}) {
  final tile = variant == PetButtonVariant.tile;
  bool lit(Set<WidgetState> states) =>
      active || states.contains(WidgetState.focused);
  bool hovered(Set<WidgetState> states) =>
      states.contains(WidgetState.hovered) &&
      !states.contains(WidgetState.disabled);
  return ButtonStyle(
    minimumSize: const WidgetStatePropertyAll(Size.zero),
    fixedSize: fixedSize == null ? null : WidgetStatePropertyAll(fixedSize),
    padding: WidgetStatePropertyAll(padding),
    alignment: tile ? Alignment.centerLeft : Alignment.center,
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    // Compact density would take 4 px off the padding on each side.
    visualDensity: VisualDensity.standard,
    textStyle: WidgetStatePropertyAll(textStyle),
    shape: WidgetStatePropertyAll(petShape(bevel: Bevel.button)),
    side: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? const BorderSide(color: AppColors.focusBorder, width: Stroke.focus)
          : states.contains(WidgetState.disabled)
          ? const BorderSide(
              color: AppColors.textDisabled,
              width: Stroke.hairline,
            )
          : selected
          ? const BorderSide(color: AppColors.highlight, width: Stroke.focus)
          : hovered(states)
          ? const BorderSide(
              color: AppColors.focusBorder,
              width: Stroke.hairline,
            )
          : const BorderSide(
              color: AppColors.buttonBorder,
              width: Stroke.hairline,
            ),
    ),
    foregroundColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.disabled)
          ? AppColors.textDisabled
          : lit(states)
          ? AppColors.textOnAccent
          : selected
          ? AppColors.highlight
          : variant == PetButtonVariant.danger
          ? AppColors.caution
          : AppColors.text,
    ),
    backgroundColor: WidgetStateProperty.resolveWith(
      (states) => lit(states)
          ? AppColors.focus
          : hovered(states)
          ? AppColors.hover
          : tile
          ? AppColors.tile
          : AppColors.surface,
    ),
    // Material's ink doesn't show at this scale: the focus fill replaces it.
    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
  );
}
