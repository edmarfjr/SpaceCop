import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';

import '../../domain/chips/battle_chip.dart';
import '../../domain/chips/chip_library.dart';
import '../../domain/map/run_map.dart';
import '../../domain/run/relics.dart';
import '../../domain/run/run_state.dart';
import '../../game/audio.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../theme.dart';
import '../widgets/chip_card_view.dart';
import '../widgets/chip_picker.dart';
import '../widgets/sheet_sprite.dart';

/// After a won battle, like Slay the Spire's: a box listing the spoils;
/// tapping one takes it, the card and boss relic ones open their choice
/// first. Whatever is left when moving on is lost.
class RewardOverlay extends StatefulWidget {
  const RewardOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<RewardOverlay> createState() => _RewardOverlayState();
}

class _RewardOverlayState extends State<RewardOverlay> {
  /// Width of the spoils' box and of the skip dialog.
  static const _boxWidth = 200.0;

  /// The card or boss relic choice open over the list.
  Spoil? _open;

  /// Spoils already taken: they stay on the list, struck out, so the
  /// player sees what she got.
  final List<(Sprite, String)> _taken = [];

  /// "Pular" with spoils left asks first.
  bool _confirmSkip = false;

  StarCopGame get game => widget.game;

  void _take(Spoil spoil, {ChipDef? card, RelicDef? relic}) => setState(() {
    final l10n = context.l10n;
    final (icon, text) = _describe(spoil, l10n);
    _taken.add((
      icon,
      card != null
          ? l10n.rewardTakenCard(card.name)
          : relic != null
          ? l10n.rewardTakenRelic(relic.name)
          : text,
    ));
    game.takeSpoil(spoil, card: card, relic: relic);
    _open = null;
  });

  void _skip() => game.spoils.isEmpty
      ? game.finishNode()
      : setState(() => _confirmSkip = true);

  void _back() {
    GameAudio.instance.play(Sfx.cancel);
    setState(() => _open = null);
  }

  @override
  Widget build(BuildContext context) => switch (_open) {
    final CardSpoil spoil => CardReward(
      title: context.l10n.rewardChooseCard,
      cards: spoil.cards,
      game: game,
      onPick: (card) => _take(spoil, card: card),
      onSkip: _back,
    ),
    final BossRelicSpoil spoil => RelicChoice(
      title: context.l10n.rewardChooseBossRelic,
      relics: spoil.relics,
      game: game,
      onPick: (relic) => _take(spoil, relic: relic),
      onSkip: _back,
    ),
    _ => Stack(
      children: [
        _list(),
        if (_confirmSkip) Positioned.fill(child: _skipDialog()),
      ],
    ),
  };

  Widget _list() {
    final l10n = context.l10n;
    final spoils = game.spoils;
    // Title pinned to the top, buttons to the bottom; the box stays centered
    // between them and scrolls if the spoils outgrow the space.
    return Scanlines(
      child: Padding(
        padding: Insets.screen,
        child: Column(
          children: [
            ScreenTitle(
              spoils.isEmpty
                  ? l10n.rewardTitle
                  : l10n.rewardTitleRemaining(spoils.length),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: Space.lg),
                  child: InsetBox(
                    width: _boxWidth,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (icon, text) in _taken)
                          Padding(
                            padding: const EdgeInsets.only(bottom: Space.sm),
                            child: _TakenRow(icon: icon, text: text),
                          ),
                        if (spoils.isEmpty && _taken.isEmpty)
                          Text(
                            l10n.rewardNothingLeft,
                            textAlign: TextAlign.center,
                            style: GbText.disabled,
                          ),
                        for (final (i, spoil) in spoils.indexed)
                          Padding(
                            padding: EdgeInsets.only(
                              top: i == 0 ? 0 : Space.sm,
                            ),
                            child: _spoilButton(spoil, l10n, autofocus: i == 0),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PetButton(label: l10n.pauseViewDeck, onPressed: game.showDeck),
                const SizedBox(width: Space.xl),
                PetButton(
                  label: spoils.isEmpty
                      ? l10n.commonContinue
                      : l10n.rewardSkipRemaining,
                  autofocus: spoils.isEmpty,
                  onPressed: _skip,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  (Sprite, String) _describe(Spoil spoil, AppLocalizations l10n) {
    final sprites = game.sprites;
    return switch (spoil) {
      CreditsSpoil(:final amount) => (
        sprites.credits,
        l10n.rewardCredits(amount),
      ),
      RelicSpoil(:final relic) => (sprites.relic(relic), relic.name),
      CardSpoil() => (sprites.deckIcon, l10n.rewardAddCard),
      BossRelicSpoil() => (
        sprites.node(NodeType.boss),
        l10n.rewardChooseBossRelic,
      ),
    };
  }

  /// Over the list: what skipping loses, focus on "Voltar".
  Widget _skipDialog() {
    final l10n = context.l10n;
    final left = [for (final spoil in game.spoils) _describe(spoil, l10n).$2];
    return Scrim(
      child: PetDialog(
        width: _boxWidth,
        title: l10n.rewardSkipTitle,
        message: '${l10n.rewardSkipBody}\n${left.join('\n')}',
        actions: [
          PetButton(
            label: l10n.commonBack,
            autofocus: true,
            onPressed: () => setState(() => _confirmSkip = false),
          ),
          PetButton(
            label: l10n.rewardSkipConfirm,
            variant: PetButtonVariant.danger,
            onPressed: game.finishNode,
          ),
        ],
      ),
    );
  }

  Widget _spoilButton(
    Spoil spoil,
    AppLocalizations l10n, {
    required bool autofocus,
  }) {
    final (icon, text) = _describe(spoil, l10n);
    return PetButton.custom(
      variant: PetButtonVariant.tile,
      size: PetButtonSize.small,
      autofocus: autofocus,
      onPressed: () => switch (spoil) {
        CardSpoil() || BossRelicSpoil() => setState(() => _open = spoil),
        _ => _take(spoil),
      },
      child: _SpoilLabel(icon: icon, text: text),
    );
  }
}

/// A spoil's icon and text, on its button.
class _SpoilLabel extends StatelessWidget {
  const _SpoilLabel({required this.icon, required this.text, this.trailing});

  final Sprite icon;
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      FittedSprite(icon, size: 12),
      const SizedBox(width: Space.lg),
      Expanded(child: Text(text)),
      ?trailing,
    ],
  );
}

/// A taken spoil: dimmed, struck out, "PEGO" on the right.
class _TakenRow extends StatelessWidget {
  const _TakenRow({required this.icon, required this.text});

  final Sprite icon;
  final String text;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: Fade.dimmed,
    child: Container(
      padding: Insets.buttonSmall,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.textDisabled,
          width: Stroke.hairline,
        ),
      ),
      child: DefaultTextStyle(
        style: GbText.small.copyWith(decoration: TextDecoration.lineThrough),
        child: _SpoilLabel(
          icon: icon,
          text: text,
          trailing: Text(
            context.l10n.rewardTaken,
            style: GbText.small.copyWith(
              color: AppColors.success,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Picking one of a few cards for the deck, or skipping: the battle
/// spoils' card choice and the events' ones.
class CardReward extends StatelessWidget {
  const CardReward({
    super.key,
    required this.title,
    required this.cards,
    required this.game,
    required this.onPick,
    required this.onSkip,
    this.onLeave,
  });

  final String title;
  final List<ChipDef> cards;
  final StarCopGame game;
  final ValueChanged<ChipDef> onPick;

  /// "Pular"; null hides it.
  final VoidCallback? onSkip;

  /// "Voltar", leaving the whole choice; null hides it.
  final VoidCallback? onLeave;

  @override
  Widget build(BuildContext context) => ScreenPanel(
    title: title,
    children: [
      Wrap(
        spacing: Space.lg,
        children: [
          for (final (i, def) in cards.indexed)
            ChipCardView(
              def: def,
              sprites: game.sprites,
              width: 76,
              autofocus: i == 0,
              onTap: () => onPick(def),
            ),
        ],
      ),
      const SizedBox(height: Space.lg),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PetButton(
            label: context.l10n.pauseViewDeck,
            onPressed: game.showDeck,
          ),
          if (onSkip case final onSkip?) ...[
            const SizedBox(width: Space.xl),
            PetButton(label: context.l10n.rewardSkip, onPressed: onSkip),
          ],
          if (onLeave case final onLeave?) ...[
            const SizedBox(width: Space.xl),
            PetButton(label: context.l10n.commonBack, onPressed: onLeave),
          ],
        ],
      ),
    ],
  );
}

/// The upgrade screen, shared by the campfire and the events: each of
/// [cards] shown as it will be once upgraded; [onPick] gets the deck card.
class UpgradePicker extends StatelessWidget {
  const UpgradePicker({
    super.key,
    required this.game,
    required this.cards,
    required this.onPick,
    this.title,
    this.onCancel,
  });

  final StarCopGame game;
  final List<ChipCard> cards;
  final ValueChanged<ChipCard> onPick;

  /// The picker's title; null asks for a card to upgrade.
  final String? title;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final previews = [
      for (final card in cards) ChipCard(Chips.upgradeOf(card.def)!),
    ];
    return ScreenPanel(
      title: l10n.restUpgradeTitle,
      children: [
        ChipPicker(
          title: title ?? l10n.restUpgradePick,
          cards: previews,
          sprites: game.sprites,
          grouped: true,
          onPick: (preview) => onPick(cards[previews.indexOf(preview)]),
          onCancel: onCancel,
        ),
      ],
    );
  }
}

/// Picking one relic: the icons side by side, the selected one's text in a
/// window below, and a button to take it ([onSkip], if any, adds one to
/// skip).
class RelicChoice extends StatefulWidget {
  const RelicChoice({
    super.key,
    required this.title,
    required this.relics,
    required this.game,
    required this.onPick,
    this.onSkip,
  });

  final String title;
  final List<RelicDef> relics;
  final StarCopGame game;
  final ValueChanged<RelicDef> onPick;
  final VoidCallback? onSkip;

  @override
  State<RelicChoice> createState() => _RelicChoiceState();
}

class _RelicChoiceState extends State<RelicChoice> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final relics = widget.relics;
    final selected = relics[_selected];
    return Scanlines(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.xxl,
          Space.md,
          Space.xxl,
          Space.lg,
        ),
        child: Column(
          children: [
            ScreenTitle(widget.title),
            const SizedBox(height: Space.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (final (i, relic) in relics.indexed)
                  PetPad(
                    selected: i == _selected,
                    padding: Insets.window,
                    onTap: () => setState(() => _selected = i),
                    child: SheetSprite(
                      sprite: widget.game.sprites.relic(relic),
                      scale: 4,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Space.lg),
            Expanded(
              child: PetWindow(
                title: selected.name,
                expand: true,
                child: SingleChildScrollView(
                  child: Text(selected.description, style: GbText.body),
                ),
              ),
            ),
            const SizedBox(height: Space.lg),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PetButton(
                  label: l10n.rewardPick,
                  autofocus: true,
                  onPressed: () => widget.onPick(selected),
                ),
                if (widget.onSkip case final skip?) ...[
                  const SizedBox(width: Space.xl),
                  PetButton(label: l10n.rewardSkip, onPressed: skip),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Over any screen: the choices a relic just taken asks for, one at a time
/// (a card of the deck to duplicate, remove, transform or upgrade; a card
/// reward).
class PickupOverlay extends StatefulWidget {
  const PickupOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<PickupOverlay> createState() => _PickupOverlayState();
}

class _PickupOverlayState extends State<PickupOverlay> {
  StarCopGame get game => widget.game;

  @override
  Widget build(BuildContext context) {
    final step = game.run.pending.firstOrNull;
    return switch (step) {
      null => const SizedBox.shrink(),
      final DeckPickStep step => ScreenPanel(
        title: context.l10n.pickupTitle,
        children: [
          ChipPicker(
            title: step.title,
            cards: step.cards(game.run),
            sprites: game.sprites,
            grouped: true,
            onPick: (card) => setState(() => game.resolvePickup(card: card)),
          ),
        ],
      ),
      final DeckMultiPickStep step => _MultiPick(
        // A new key per step, so a new choice starts with nothing picked.
        key: ObjectKey(step),
        step: step,
        game: game,
        onDone: (cards) => setState(() => game.resolvePickup(cards: cards)),
      ),
      final CardRewardStep step => CardReward(
        // A new key per step, so its cards don't keep the last one's focus.
        key: ObjectKey(step),
        title: step.title,
        cards: step.cards,
        game: game,
        onPick: (def) => setState(() => game.resolvePickup(reward: def)),
        // The Arena's DRAFT can't skip a card (its deck is all of them),
        // only give up and go back to the Arena.
        onSkip: game.drafting
            ? null
            : () => setState(() => game.resolvePickup()),
        onLeave: game.drafting ? game.cancelArenaDraft : null,
      ),
    };
  }
}

/// Picks [DeckMultiPickStep.needed] cards of the deck: a tap toggles a
/// card, "Confirmar" goes once enough are picked.
class _MultiPick extends StatefulWidget {
  const _MultiPick({
    super.key,
    required this.step,
    required this.game,
    required this.onDone,
  });

  final DeckMultiPickStep step;
  final StarCopGame game;
  final ValueChanged<List<ChipCard>> onDone;

  @override
  State<_MultiPick> createState() => _MultiPickState();
}

class _MultiPickState extends State<_MultiPick> {
  final _picked = <ChipCard>{};

  @override
  Widget build(BuildContext context) {
    final run = widget.game.run;
    final needed = widget.step.needed(run);
    return ScreenPanel(
      title: context.l10n.pickupTitle,
      children: [
        ChipPicker(
          title: '${widget.step.title} (${_picked.length}/$needed)',
          cards: widget.step.cards(run),
          sprites: widget.game.sprites,
          selected: _picked,
          onPick: (card) => setState(() {
            if (!_picked.remove(card) && _picked.length < needed) {
              _picked.add(card);
            }
          }),
        ),
        const SizedBox(height: Space.md),
        PetButton(
          label: context.l10n.pickupConfirm,
          onPressed: _picked.length == needed
              ? () => widget.onDone(_picked.toList())
              : null,
        ),
      ],
    );
  }
}
