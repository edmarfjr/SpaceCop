import 'package:flutter/material.dart';

import 'button_style.dart';
import 'typography.dart';

/// Compact Material theme for widgets inside the virtual screen: no minimum
/// sizes, no padded tap targets, small text, and the PET look on any
/// Material button (the game itself uses `PetButton`).
ThemeData screenTheme(ThemeData base) {
  final buttonStyle = petButtonStyle();
  return base.copyWith(
    visualDensity: VisualDensity.compact,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    textButtonTheme: TextButtonThemeData(style: buttonStyle),
    outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle),
    filledButtonTheme: FilledButtonThemeData(style: buttonStyle),
    tooltipTheme: const TooltipThemeData(textStyle: GbText.small),
  );
}
