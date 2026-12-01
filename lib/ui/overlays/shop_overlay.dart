import 'package:flutter/material.dart';

import '../../domain/chips/battle_chip.dart';
import '../../domain/run/relics.dart';
import '../../domain/run/shop.dart' show removalPriceStep;
import '../../game/audio.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../feedback.dart';
import '../theme.dart';
import '../widgets/chip_card_view.dart';
import '../widgets/chip_picker.dart';
import '../widgets/sheet_sprite.dart';

/// Shop node, laid out like Slay the Spire's: 5 cards on top, the removal
/// service beside them, 3 relic icons below. Tapping an item only selects
/// it and shows what it is; Comprar buys it.
class ShopOverlay extends StatefulWidget {
  const ShopOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<ShopOverlay> createState() => _ShopOverlayState();
}

/// Selection value for the removal service.
const _removalService = #removal;

/// Card width in the shop: 5 of them fill the row beside the removal box.
const double _cardWidth = 50;

class _ShopOverlayState extends State<ShopOverlay> {
  bool _removing = false;

  /// A [ChipDef], a [RelicDef] or [_removalService].
  Object? _selected;

  StarCopGame get game => widget.game;

  void _select(Object item) => setState(() => _selected = item);

  int? _priceOf(Object? item) {
    final shop = game.shop!;
    return switch (item) {
      ChipDef() => shop.chipCost(item),
      RelicDef() => shop.relicCost(item),
      _removalService when shop.canRemove && game.run.deck.isNotEmpty =>
        shop.removalCost,
      _ => null,
    };
  }

  VoidCallback? get _confirm {
    final item = _selected;
    final price = _priceOf(item);
    if (price == null || game.run.credits < price) return null;
    final shop = game.shop!;
    return () => setState(() {
      switch (item) {
        case ChipDef():
          if (shop.buyChip(item)) GameAudio.instance.play(Sfx.buy);
          _selected = null;
        case RelicDef():
          if (shop.buyRelic(item)) GameAudio.instance.play(Sfx.buy);
          _selected = null;
          game.checkPickups();
        default:
          _removing = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final shop = game.shop;
    if (shop == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final run = game.run;
    if (_removing) {
      return ScreenPanel(
        title: l10n.shopScreenRemoveTitle(shop.removalCost),
        children: [
          ChipPicker(
            title: l10n.shopScreenRemovePick,
            cards: run.deck,
            sprites: game.sprites,
            grouped: true,
            onPick: (card) => setState(() {
              if (shop.removeChip(card)) GameAudio.instance.play(Sfx.buy);
              _removing = false;
              _selected = null;
            }),
            onCancel: () => setState(() => _removing = false),
          ),
        ],
      );
    }
    Widget price(int cost) =>
        _PriceTag(cost: cost, affordable: run.credits >= cost);
    return Scanlines(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.lg,
          Space.md,
          Space.lg,
          Space.lg,
        ),
        child: Column(
          children: [
            Row(
              children: [
                ScreenTitle(l10n.shopScreenTitle),
                const Spacer(),
                _Wallet(game: game),
              ],
            ),
            const SizedBox(height: Space.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (i, def) in shop.chips.indexed) ...[
                  if (i > 0) const SizedBox(width: Space.lg),
                  Column(
                    children: [
                      SelectionFrame(
                        selected: _selected == def,
                        child: ChipCardView(
                          def: def,
                          sprites: game.sprites,
                          width: _cardWidth,
                          autofocus: i == 0,
                          dimmed: run.credits < shop.chipCost(def),
                          onTap: () => _select(def),
                        ),
                      ),
                      price(shop.chipCost(def)),
                    ],
                  ),
                ],
                const Spacer(),
                _RemovalService(
                  selected: _selected == _removalService,
                  available: shop.canRemove,
                  price: shop.canRemove ? price(shop.removalCost) : null,
                  onTap: () => _select(_removalService),
                ),
              ],
            ),
            const SizedBox(height: Space.lg),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  PetButton(
                    label: l10n.shopScreenLeave,
                    onPressed: game.finishNode,
                  ),
                  const SizedBox(width: Space.xl),
                  for (final relic in shop.relics) ...[
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PetPad(
                          selected: _selected == relic,
                          onTap: () => _select(relic),
                          child: SheetSprite(
                            sprite: game.sprites.relic(relic),
                            scale: 3,
                          ),
                        ),
                        price(shop.relicCost(relic)),
                      ],
                    ),
                    const SizedBox(width: Space.lg),
                  ],
                  Expanded(
                    child: _ShopInfo(
                      item: _selected,
                      missing: switch (_priceOf(_selected)) {
                        final price? when price > run.credits =>
                          price - run.credits,
                        _ => null,
                      },
                    ),
                  ),
                  const SizedBox(width: Space.lg),
                  PetButton(
                    label: _selected == _removalService
                        ? l10n.shopScreenRemove
                        : l10n.shopScreenBuy,
                    onPressed: _confirm,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The player's Créditos, in a small PET window.
class _Wallet extends StatelessWidget {
  const _Wallet({required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) => Container(
    decoration: petWindow,
    padding: const EdgeInsets.fromLTRB(Space.md, 1, Space.lg, 1),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SheetSprite(sprite: game.sprites.credits, scale: 0.4),
        Text(
          ' ${game.run.credits} C',
          style: GbText.body.copyWith(color: AppColors.credits),
        ),
      ],
    ),
  );
}

/// An item's price under it: [AppColors.credits], or [AppColors.danger]
/// when it can't be paid.
class _PriceTag extends StatelessWidget {
  const _PriceTag({required this.cost, required this.affordable});

  final int cost;
  final bool affordable;

  @override
  Widget build(BuildContext context) => Text(
    '$cost C',
    style: GbText.small.copyWith(
      color: affordable ? AppColors.credits : AppColors.danger,
    ),
  );
}

/// The card removal service, a window as tall as the cards.
class _RemovalService extends StatelessWidget {
  const _RemovalService({
    required this.selected,
    required this.available,
    required this.price,
    required this.onTap,
  });

  final bool selected;
  final bool available;
  final Widget? price;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: withTap(onTap),
      child: Column(
        children: [
          SizedBox(
            width: _cardWidth + Space.xl,
            height: _cardWidth * 1.5,
            child: PetWindow(
              title: l10n.shopScreenService,
              expand: true,
              decoration: selected ? petWindowSelected : petWindow,
              child: Center(
                child: Text(
                  available
                      ? l10n.shopScreenServiceText
                      : l10n.shopScreenServiceUsed,
                  textAlign: TextAlign.center,
                  style: available ? GbText.small : GbText.disabled,
                ),
              ),
            ),
          ),
          price ?? const Text('', style: GbText.small),
        ],
      ),
    );
  }
}

/// What the selected shop item is and, when it can't be paid, how many
/// Créditos are missing.
class _ShopInfo extends StatelessWidget {
  const _ShopInfo({required this.item, this.missing});

  final Object? item;
  final int? missing;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (name, rarity, text) = switch (item) {
      ChipDef(:final name, :final rarity, :final description) => (
        name,
        rarity,
        description,
      ),
      RelicDef(:final name, :final rarity, :final description) => (
        name,
        rarity,
        description,
      ),
      _removalService => (
        l10n.shopScreenRemoveName,
        null,
        l10n.shopScreenRemoveText(removalPriceStep),
      ),
      _ => ('', null, l10n.shopScreenHint),
    };
    // The item's name goes on the window's title bar.
    return PetWindow(
      title: name.isEmpty ? l10n.shopScreenInfo : name,
      expand: true,
      child: Text.rich(
        TextSpan(
          children: [
            if (rarity != null)
              TextSpan(
                text: '(${rarity.label})\n',
                style: TextStyle(color: rarityColor(rarity)),
              ),
            TextSpan(text: text),
            if (missing case final missing?)
              TextSpan(
                text: '\n${l10n.shopScreenMissing(missing)}',
                style: const TextStyle(color: AppColors.caution),
              ),
          ],
        ),
        style: GbText.small,
      ),
    );
  }
}
