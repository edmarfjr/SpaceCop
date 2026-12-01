import 'package:flutter/material.dart';

import '../theme.dart';

/// Lays [child] out in the [virtualScreen] and scales it to fit, with the
/// compact theme and the system's text scale ignored.
class VirtualScreen extends StatelessWidget {
  const VirtualScreen({super.key, required this.child});

  final Widget child;

  @override
  // Overlays get loose constraints; expand first so FittedBox scales up.
  Widget build(BuildContext context) => SizedBox.expand(
    child: FittedBox(
      child: SizedBox.fromSize(
        size: virtualScreen,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling,
            padding: EdgeInsets.zero,
          ),
          child: Theme(
            data: screenTheme(Theme.of(context)),
            child: DefaultTextStyle(style: GbText.body, child: child),
          ),
        ),
      ),
    ),
  );
}

/// Fills its box with [color] and draws the scanlines over it: the
/// background of every menu.
class Scanlines extends StatelessWidget {
  const Scanlines({
    super.key,
    this.color = AppColors.background,
    required this.child,
  });

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: color,
    child: CustomPaint(painter: const _ScanlinePainter(), child: child),
  );
}

class _ScanlinePainter extends CustomPainter {
  const _ScanlinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.scanline
      ..isAntiAlias = false;
    for (var y = 0.0; y < size.height; y += 2) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), paint);
    }
  }

  @override
  bool shouldRepaint(_ScanlinePainter oldDelegate) => false;
}

/// Dims what is behind [child] (a dialog, a zoomed card).
class Scrim extends StatelessWidget {
  const Scrim({super.key, this.color = AppColors.scrim, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: color,
    child: Center(child: child),
  );
}

/// A screen's title on the PET title bar, in capitals. With [expand], the
/// bar takes the whole width it is given, its title centered on it; it
/// needs a bounded width then (not straight in a Row).
class ScreenTitle extends StatelessWidget {
  const ScreenTitle(this.title, {super.key, this.expand = false});

  final String title;
  final bool expand;

  @override
  Widget build(BuildContext context) => Container(
    width: expand ? double.infinity : null,
    alignment: expand ? Alignment.center : null,
    color: AppColors.frame,
    padding: Insets.heading,
    child: Text(
      title.toUpperCase(),
      style: GbText.title,
      textAlign: expand ? TextAlign.center : null,
    ),
  );
}

/// A band across the screen with [text] centered: the event's title, the
/// end of the run's result.
class ScreenBanner extends StatelessWidget {
  const ScreenBanner(
    this.text, {
    super.key,
    this.color = AppColors.banner,
    this.textColor = AppColors.highlight,
  });

  final String text;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: color,
    padding: const EdgeInsets.symmetric(vertical: Space.xs),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: GbText.title.copyWith(color: textColor),
    ),
  );
}

/// Full-screen panel of the simple menus: the [ScreenTitle] (or [header])
/// on top, [children] centered below. A child that can scroll (a card
/// picker) goes in a [Flexible], so only it scrolls.
class ScreenPanel extends StatelessWidget {
  const ScreenPanel({
    super.key,
    this.title = '',
    this.header,
    required this.children,
  });

  final String title;

  /// Drawn instead of [title].
  final Widget? header;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scanlines(
    child: Center(
      child: Padding(
        padding: Insets.screen,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            header ?? ScreenTitle(title),
            const SizedBox(height: Space.lg),
            for (final child in children)
              child is ScrollableContent ? Flexible(child: child) : child,
          ],
        ),
      ),
    ),
  );
}

/// Marks a widget that scrolls its own content, so a [ScreenPanel] lets it
/// take the room left instead of overflowing.
mixin ScrollableContent on Widget {}
