import 'dart:math';

import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';

import '../../domain/run/events.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../theme.dart';
import '../widgets/chip_picker.dart';
import '../widgets/sheet_sprite.dart';
import 'reward_screens.dart' show CardReward, RelicChoice, UpgradePicker;

/// Event node: pick an option; some ask for a chip of the deck first, some
/// end in a choice between offers.
class EventOverlay extends StatefulWidget {
  const EventOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<EventOverlay> createState() => _EventOverlayState();
}

class _EventOverlayState extends State<EventOverlay> {
  EventOption? _picking;

  StarCopGame get game => widget.game;

  @override
  Widget build(BuildContext context) {
    final event = game.event;
    final cards = game.eventCards;
    if (cards != null) {
      return CardReward(
        title: cards.title,
        cards: cards.cards,
        game: game,
        onPick: game.pickEventCard,
        onSkip: () => game.pickEventCard(null),
      );
    }
    final choice = game.eventChoice;
    if (choice != null && choice.offers.every((o) => o.relic != null)) {
      return RelicChoice(
        title: choice.title,
        relics: [for (final offer in choice.offers) offer.relic!],
        game: game,
        onPick: (relic) =>
            game.pickOffer(choice.offers.firstWhere((o) => o.relic == relic)),
      );
    }
    if (choice != null) {
      return _EventScene(
        title: event?.title ?? '',
        picture: event == null ? null : game.sprites.event(event),
        text: choice.title,
        options: [
          for (final (i, offer) in choice.offers.indexed)
            _EventOptionButton(
              label: offer.label,
              reward: offer.description,
              autofocus: i == 0,
              onPressed: () => game.pickOffer(offer),
            ),
        ],
      );
    }
    final pick = game.eventPick;
    if (pick != null && pick.upgrade) {
      return UpgradePicker(
        game: game,
        title: pick.title,
        cards: pick.cards(game.run),
        onPick: game.resolvePick,
        onCancel: game.finishNode,
      );
    }
    if (pick != null) {
      return ScreenPanel(
        title: event?.title ?? '',
        children: [
          ChipPicker(
            title: pick.title,
            cards: pick.cards(game.run),
            sprites: game.sprites,
            grouped: true,
            onPick: game.resolvePick,
            // Skipping a follow-up pick just ends the event.
            onCancel: game.finishNode,
          ),
        ],
      );
    }
    if (event == null) return const SizedBox.shrink();
    final picking = _picking;
    if (picking != null && picking.pick == EventPick.upgrade) {
      return UpgradePicker(
        game: game,
        cards: picking.pickableCards(game.run),
        onPick: (card) => game.resolveEvent(picking, card),
        onCancel: () => setState(() => _picking = null),
      );
    }
    if (picking != null) {
      return ScreenPanel(
        title: picking.label,
        children: [
          ChipPicker(
            title: context.l10n.eventScreenPickCard,
            cards: picking.pickableCards(game.run),
            sprites: game.sprites,
            grouped: true,
            onPick: (card) => game.resolveEvent(picking, card),
            onCancel: () => setState(() => _picking = null),
          ),
        ],
      );
    }
    return _EventScene(
      title: event.title,
      picture: game.sprites.event(event),
      text: event.text,
      options: [
        for (final (i, option) in event.options.indexed)
          _EventOptionButton(
            label: option.label,
            reward: option.reward,
            cost: option.cost,
            autofocus: i == 0,
            onPressed: !option.available(game.run)
                ? null
                : () => option.pick != EventPick.none
                      ? setState(() => _picking = option)
                      : game.resolveEvent(option),
          ),
      ],
    );
  }
}

/// Event screen, laid out like Slay the Spire's: the title on a banner, the
/// event's picture on the left, its text and options on the right.
class _EventScene extends StatelessWidget {
  const _EventScene({
    required this.title,
    required this.text,
    required this.options,
    this.picture,
  });

  final String title;
  final String text;
  final List<Widget> options;

  /// The event's art; null shows a placeholder.
  final Sprite? picture;

  @override
  Widget build(BuildContext context) => Scanlines(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        Space.lg,
        Space.md,
        Space.lg,
        Space.md,
      ),
      child: Column(
        children: [
          ScreenBanner(title),
          const SizedBox(height: Space.md),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: _EventPicture(sprite: picture),
                ),
                const SizedBox(width: Space.xl),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: InsetBox(
                          child: SingleChildScrollView(
                            child: Text(text, style: GbText.body),
                          ),
                        ),
                      ),
                      const SizedBox(height: Space.md),
                      for (final option in options)
                        Padding(
                          padding: const EdgeInsets.only(top: Space.sm),
                          child: option,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// The event's art at the biggest whole scale that fits, so its pixels stay
/// square; a placeholder for events without art yet.
class _EventPicture extends StatelessWidget {
  const _EventPicture({this.sprite});

  final Sprite? sprite;

  @override
  Widget build(BuildContext context) => InsetBox(
    padding: EdgeInsets.zero,
    alignment: Alignment.center,
    child: switch (sprite) {
      final sprite? => LayoutBuilder(
        builder: (context, box) => SheetSprite(
          sprite: sprite,
          scale: max(
            1,
            (box.biggest.shortestSide / sprite.srcSize.x).floor(),
          ).toDouble(),
        ),
      ),
      null => Text(context.l10n.eventScreenNoPicture, style: GbText.disabled),
    },
  );
}

/// One option bar of an event: "[label]" then what it gives (green) and
/// what it costs (coral).
class _EventOptionButton extends StatelessWidget {
  const _EventOptionButton({
    required this.label,
    this.reward = '',
    this.cost = '',
    this.onPressed,
    this.autofocus = false,
  });

  final String label;
  final String reward;
  final String cost;
  final VoidCallback? onPressed;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return PetButton.custom(
      variant: PetButtonVariant.tile,
      size: PetButtonSize.small,
      autofocus: autofocus,
      onPressed: onPressed,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '[$label]'),
            if (reward.isNotEmpty)
              TextSpan(
                text: ' $reward.',
                style: TextStyle(color: enabled ? AppColors.success : null),
              ),
            if (cost.isNotEmpty)
              TextSpan(
                text: ' $cost.',
                style: TextStyle(color: enabled ? AppColors.caution : null),
              ),
          ],
        ),
      ),
    );
  }
}
