import 'package:flutter/material.dart';

import '../theme.dart';

/// A PET window: the [petWindow] box with a small title bar on top
/// ("> DECK") and [child] below. [title] is written in capitals after the
/// "> " prompt; null leaves the bar out.
///
/// With [expand], [child] fills the window's height (give it a bounded
/// one). [decoration] swaps the frame, for a selected window.
class PetWindow extends StatelessWidget {
  const PetWindow({
    super.key,
    this.title,
    required this.child,
    this.decoration = petWindow,
    this.padding = Insets.window,
    this.expand = false,
    this.width,
  });

  final String? title;
  final Widget child;
  final ShapeDecoration decoration;
  final EdgeInsetsGeometry padding;
  final bool expand;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final body = Padding(padding: padding, child: child);
    final title = this.title;
    return Container(
      width: width,
      decoration: decoration,
      clipBehavior: Clip.hardEdge,
      child: Column(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Container(
              color: AppColors.frame,
              padding: Insets.titleBar,
              child: Text(
                '> ${title.toUpperCase()}',
                style: GbText.small,
                maxLines: 1,
                overflow: TextOverflow.clip,
              ),
            ),
          expand ? Expanded(child: body) : body,
        ],
      ),
    );
  }
}

/// A [PetWindow] of stacked options ([children], usually [PetButton]s),
/// all stretched to the window's [width], or to the widest one without it.
class PetMenu extends StatelessWidget {
  const PetMenu({super.key, this.title, required this.children, this.width});

  final String? title;
  final List<Widget> children;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final window = PetWindow(
      title: title,
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, child) in children.indexed) ...[
            if (i > 0) const SizedBox(height: Space.sm),
            child,
          ],
        ],
      ),
    );
    return width == null ? IntrinsicWidth(child: window) : window;
  }
}

/// A confirmation over the screen: a PET window framed in [accent], its
/// [title] on a bar of that color, [message] and the [actions] on the
/// right. The first action should be the safe one, with the focus.
class PetDialog extends StatelessWidget {
  const PetDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
    this.accent = AppColors.warning,
    this.width = 200,
  });

  final String title;
  final String message;
  final List<Widget> actions;
  final Color accent;
  final double width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    decoration: petWindowFramed(accent),
    clipBehavior: Clip.hardEdge,
    // Shown by showDialog too, outside the overlays' Material.
    child: Material(
      type: MaterialType.transparency,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: accent,
            padding: Insets.heading.copyWith(left: Space.md, right: Space.md),
            child: Text(
              title,
              style: GbText.body.copyWith(color: AppColors.textOnAccent),
            ),
          ),
          Padding(
            padding: Insets.window,
            child: Text(message, style: GbText.small),
          ),
          Padding(
            padding: Insets.window.copyWith(top: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                for (final (i, action) in actions.indexed) ...[
                  if (i > 0) const SizedBox(width: Space.lg),
                  action,
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// The plain box that holds art or long text ([insetBox]): an event's
/// picture and text, the Compêndio's detail, the spoils.
class InsetBox extends StatelessWidget {
  const InsetBox({
    super.key,
    required this.child,
    this.width,
    this.padding = Insets.window,
    this.alignment,
  });

  final Widget child;
  final double? width;
  final EdgeInsetsGeometry padding;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    padding: padding,
    alignment: alignment,
    decoration: insetBox,
    child: child,
  );
}
