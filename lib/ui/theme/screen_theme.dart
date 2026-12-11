import 'package:flutter/material.dart';

import 'button_style.dart';
import 'metrics.dart';
import 'palette.dart';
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
    // Material's default tooltip is a light box, which hid the game's
    // light text: a dark PET box instead.
    tooltipTheme: TooltipThemeData(
      textStyle: GbText.small,
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.backgroundInset,
        border: Border.all(color: AppColors.frame, width: Stroke.thin),
      ),
    ),
  );
}
