import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';

import '../feedback.dart';
import '../theme.dart';
import '../widgets/sheet_sprite.dart';

/// A flat bar filled to [value] (0 to 1) in [color]: HP, the gauge, the
/// career's XP, the loading.
class PetProgressBar extends StatelessWidget {
  const PetProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.track = AppColors.barTrack,
    this.border,
    this.height = 5,
    this.width,
  });

  final double value;
  final Color color;

  /// The empty part.
  final Color track;

  /// A hairline around the bar, if any.
  final Color? border;
  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: track,
      border: border == null
          ? null
          : Border.all(color: border!, width: Stroke.hairline),
    ),
    alignment: Alignment.centerLeft,
    child: FractionallySizedBox(
      widthFactor: value.clamp(0, 1),
      heightFactor: 1,
      child: ColoredBox(color: color),
    ),
  );
}

/// A frame drawn over [child] while [selected], without moving it: the
/// card picked in a list, the card in the showcase.
class SelectionFrame extends StatelessWidget {
  const SelectionFrame({
    super.key,
    required this.selected,
    required this.child,
    this.color = AppColors.highlight,
  });

  final bool selected;
  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    foregroundDecoration: selected ? outline(color) : null,
    child: child,
  );
}

/// A small PET window holding one piece of art (a relic): tapping it
/// selects it, and the selected one is framed in yellow.
class PetPad extends StatelessWidget {
  const PetPad({
    super.key,
    required this.child,
    this.selected = false,
    this.onTap,
    this.padding = const EdgeInsets.all(Space.xs),
  });

  final Widget child;
  final bool selected;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: withTap(onTap),
    child: Container(
      padding: padding,
      decoration: selected ? petWindowSelected : petWindow,
      child: child,
    ),
  );
}

/// [child] as a dark silhouette while [locked]: what the career hasn't
/// unlocked yet.
class Silhouette extends StatelessWidget {
  const Silhouette({super.key, required this.child, this.locked = true});

  final Widget child;
  final bool locked;

  @override
  Widget build(BuildContext context) => locked
      ? ColorFiltered(
          colorFilter: const ColorFilter.mode(
            AppColors.textDisabled,
            BlendMode.srcIn,
          ),
          child: child,
        )
      : child;
}

/// A label on a filled block of [color]: the map's act seal, "VOCÊ", the
/// copies of a card ("x3").
class PetBadge extends StatelessWidget {
  const PetBadge(
    this.text, {
    super.key,
    this.color = AppColors.highlight,
    this.textColor = AppColors.textOnAccent,
  });

  /// The copies of a card in a deck list, over its corner.
  const PetBadge.count(int count, {super.key})
    : text = 'x$count',
      color = AppColors.backgroundInset,
      textColor = AppColors.text;

  final String text;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) => Container(
    color: color,
    padding: const EdgeInsets.fromLTRB(Space.xs, 1, Space.xs, 0),
    child: Text(
      text,
      style: GbText.small.copyWith(
        color: textColor,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

/// [sprite] shrunk or grown to fit a [size] square, keeping its pixels.
class FittedSprite extends StatelessWidget {
  const FittedSprite(this.sprite, {super.key, this.size = 16});

  final Sprite sprite;
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: FittedBox(child: SheetSprite(sprite: sprite, scale: 1)),
  );
}

/// A card or relic icon on a black tile framed in [frame]: the final deck
/// and the unlocks at the end of a run.
class SpriteTile extends StatelessWidget {
  const SpriteTile(this.sprite, {super.key, this.frame = AppColors.frame});

  final Sprite sprite;
  final Color frame;

  @override
  Widget build(BuildContext context) => Container(
    width: 20,
    height: 20,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: AppColors.backgroundInset,
      border: Border.all(color: frame),
    ),
    child: FittedSprite(sprite),
  );
}

/// What something held down is: its art, name (yellow) and text, in a box
/// framed in yellow. The map's relics and nodes.
class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.sprite,
    required this.name,
    required this.text,
    this.width = 200,
  });

  final Sprite sprite;
  final String name;
  final String text;
  final double width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    padding: Insets.window,
    decoration: petWindowSelected,
    child: Row(
      children: [
        SheetSprite(sprite: sprite, scale: 2),
        const SizedBox(width: Space.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: GbText.body.copyWith(color: AppColors.highlight),
              ),
              Text(text, style: GbText.small),
            ],
          ),
        ),
      ],
    ),
  );
}
