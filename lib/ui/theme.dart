/// Design tokens of the interface. See DESIGN.md.
///
/// - `Pico` and `AppColors`: the palette and what each color means;
/// - `GbText`: the type scale;
/// - `Space`, `Stroke`, `Bevel`, `Insets`, `Fade`, `Motion`: sizes;
/// - `petWindow` and friends: the shared decorations;
/// - `petButtonStyle`: the one button look.
///
/// The widgets built on them live in `components/components.dart`.
library;

export 'theme/button_style.dart';
export 'theme/decorations.dart';
export 'theme/metrics.dart';
export 'theme/palette.dart';
export 'theme/screen_theme.dart';
export 'theme/typography.dart';
