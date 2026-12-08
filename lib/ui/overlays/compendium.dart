import 'package:flutter/material.dart';

import '../../domain/battle/bestiary.dart';
import '../../domain/battle/enemies.dart';
import '../../domain/chips/battle_chip.dart';
import '../../domain/chips/chip_library.dart';
import '../../domain/meta/career.dart';
import '../../domain/run/relics.dart';
import '../../game/bestiary_progress.dart';
import '../../game/career_progress.dart';
import '../../game/sprites.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../feedback.dart';
import '../theme.dart';
import '../widgets/card_showcase.dart';
import '../widgets/chip_card_view.dart';
import '../widgets/sheet_sprite.dart';

/// How the card list is ordered, like Slay the Spire's compendium.
enum _Sort {
  rarity,
  type,
  cost,
  name;

  String label(AppLocalizations l10n) => switch (this) {
    _Sort.rarity => l10n.compendiumSortRarity,
    _Sort.type => l10n.compendiumSortType,
    _Sort.cost => l10n.compendiumSortCost,
    _Sort.name => 'A-Z',
  };

  int compare(ChipDef a, ChipDef b) => switch (this) {
    _Sort.rarity => a.rarity.index.compareTo(b.rarity.index),
    _Sort.type => a.type.index.compareTo(b.type.index),
    _Sort.cost => a.cost.compareTo(b.cost),
    _Sort.name => 0,
  };
}

/// Compêndio, opened from the title screen: every card, by family and
/// sortable, every relic, by rarity, and every enemy met.
class CompendiumOverlay extends StatefulWidget {
  const CompendiumOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<CompendiumOverlay> createState() => _CompendiumOverlayState();
}

enum _Tab { cards, relics, enemies }

/// Width of the detail box beside the relic and enemy lists.
const double _detailWidth = 116;

/// Card width in the list.
const double _cardWidth = 44;

class _CompendiumOverlayState extends State<CompendiumOverlay> {
  _Tab _tabShown = _Tab.cards;

  /// Cards tab: the family shown (all if null), the order, and whether the
  /// "+" versions are shown instead.
  ChipFamily? _family;
  _Sort _sort = _Sort.rarity;
  bool _ascending = true;
  bool _upgraded = false;

  /// The card shown big over the list.
  ChipDef? _zoomed;

  /// The rank of the locked card last tapped, told in a bar at the bottom.
  RankDef? _lockedHint;

  /// Relics tab: the one whose text is shown.
  RelicDef? _relic;

  /// Enemies tab: the one whose entry is shown.
  FoeEntry? _foe;

  StarCopGame get game => widget.game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scanlines(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.lg,
          Space.md,
          Space.lg,
          Space.md,
        ),
        child: Column(
          children: [
            Row(
              children: [
                for (final (i, (tab, label)) in [
                  (_Tab.cards, l10n.compendiumCards),
                  (_Tab.relics, l10n.compendiumRelics),
                  (_Tab.enemies, l10n.compendiumEnemies),
                ].indexed) ...[
                  if (i > 0) const SizedBox(width: Space.md),
                  _Filter(
                    label: label,
                    active: _tabShown == tab,
                    onPressed: () => setState(() => _tabShown = tab),
                  ),
                ],
                const Spacer(),
                PetButton(
                  label: l10n.commonBack,
                  autofocus: true,
                  onPressed: game.backToMenu,
                ),
              ],
            ),
            const SizedBox(height: Space.md),
            Expanded(
              child: switch (_tabShown) {
                _Tab.cards => _cards(l10n),
                _Tab.relics => _relics(l10n),
                _Tab.enemies => _enemies(l10n),
              },
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- cards

  List<ChipDef> get _shownCards {
    final cards = [
      for (final def in Chips.all)
        if (_family == null || def.family == _family)
          _upgraded ? Chips.upgradeOf(def) ?? def : def,
    ];
    return cards..sort((a, b) {
      final order = _sort.compare(a, b);
      final byName = order != 0 ? order : a.name.compareTo(b.name);
      return _ascending ? byName : -byName;
    });
  }

  Widget _cards(AppLocalizations l10n) {
    final cards = _shownCards;
    return Stack(
      children: [
        Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _Filter(
                    label: l10n.compendiumAll,
                    active: _family == null,
                    onPressed: () => setState(() => _family = null),
                  ),
                  for (final family in ChipFamily.values) ...[
                    const SizedBox(width: Space.sm),
                    _Filter(
                      label: family.label,
                      active: _family == family,
                      onPressed: () => setState(() => _family = family),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: Space.sm),
            Row(
              children: [
                for (final sort in _Sort.values) ...[
                  _Filter(
                    label: _sort == sort
                        ? '${sort.label(l10n)} ${_ascending ? '+' : '-'}'
                        : sort.label(l10n),
                    active: _sort == sort,
                    // Tapping the current order flips it.
                    onPressed: () => setState(
                      () => _sort == sort
                          ? _ascending = !_ascending
                          : (_sort = sort, _ascending = true),
                    ),
                  ),
                  const SizedBox(width: Space.sm),
                ],
                const Spacer(),
                _Filter(
                  label:
                      '${_upgraded ? '[x]' : '[ ]'} '
                      '${l10n.compendiumShowUpgrades}',
                  active: _upgraded,
                  onPressed: () => setState(() => _upgraded = !_upgraded),
                ),
              ],
            ),
            const SizedBox(height: Space.md),
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: Space.sm,
                  runSpacing: Space.sm,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final def in cards)
                      if (_lockingRank(Career.rankOfCard(def.id))
                          case final rank?)
                        _LockedCard(
                          def: def,
                          sprites: game.sprites,
                          label: l10n.compendiumLockedShort(
                            Career.ranks.indexOf(rank) + 1,
                          ),
                          onTap: () => setState(() => _lockedHint = rank),
                        )
                      else
                        ChipCardView(
                          def: def,
                          sprites: game.sprites,
                          width: _cardWidth,
                          onTap: () => setState(() => _zoomed = def),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // A locked card was tapped: the rank that unlocks it.
        if (_lockedHint case final rank?)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: withTap(() => setState(() => _lockedHint = null)),
              child: PetWindow(
                padding: const EdgeInsets.all(Space.sm),
                child: Text(
                  l10n.compendiumLockedHint(rank.name, rank.xp),
                  textAlign: TextAlign.center,
                  style: GbText.highlight,
                ),
              ),
            ),
          ),
        if (_zoomed case final def?)
          Positioned.fill(
            child: CardPreview(
              def: def,
              sprites: game.sprites,
              onClose: withTap(() => setState(() => _zoomed = null))!,
              onPrevious: withTap(() => _step(cards, def, -1)),
              onNext: withTap(() => _step(cards, def, 1)),
            ),
          ),
      ],
    );
  }

  /// Zooms the card [by] places from [from] in [cards] (as listed), past
  /// the locked ones, wrapping around the ends.
  void _step(List<ChipDef> cards, ChipDef from, int by) {
    final open = [
      for (final def in cards)
        if (_lockingRank(Career.rankOfCard(def.id)) == null) def,
    ];
    final at = open.indexOf(from);
    if (open.isEmpty || at < 0) return;
    setState(() => _zoomed = open[(at + by) % open.length]);
  }

  /// [rank] if the career hasn't reached it yet: what still locks an item.
  static RankDef? _lockingRank(RankDef? rank) =>
      CareerProgress.instance.locks(rank) ? rank : null;

  static RankDef? _relicRank(RelicDef relic) =>
      _lockingRank(Career.rankOfRelic(relic.id));

  // ---------------------------------------------------------------- relics

  static List<(String, String, List<RelicDef>, Color)> _sections(
    AppLocalizations l10n,
  ) {
    List<RelicDef> of(Rarity rarity) => [
      for (final r in Relics.all)
        if (r.rarity == rarity) r,
    ];
    return [
      (
        l10n.compendiumCommon,
        l10n.compendiumCommonText,
        of(Rarity.common),
        rarityColor(Rarity.common),
      ),
      (
        l10n.compendiumUncommon,
        l10n.compendiumUncommonText,
        of(Rarity.uncommon),
        rarityColor(Rarity.uncommon),
      ),
      (
        l10n.compendiumRare,
        l10n.compendiumRareText,
        of(Rarity.rare),
        rarityColor(Rarity.rare),
      ),
      (
        l10n.compendiumEvent,
        l10n.compendiumEventText,
        Relics.events,
        bossColor,
      ),
      (l10n.compendiumBoss, l10n.compendiumBossText, Relics.boss, bossColor),
    ];
  }

  Widget _relics(AppLocalizations l10n) {
    final relic = _relic;
    final lockRank = relic == null ? null : _relicRank(relic);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (title, text, relics, color) in _sections(l10n)) ...[
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$title: ',
                          style: GbText.body.copyWith(color: color),
                        ),
                        TextSpan(text: text),
                      ],
                    ),
                    style: GbText.small,
                  ),
                  const SizedBox(height: Space.xs),
                  Wrap(
                    spacing: Space.xs,
                    runSpacing: Space.xs,
                    children: [
                      for (final r in relics)
                        PetPad(
                          selected: r == relic,
                          onTap: () => setState(() => _relic = r),
                          child: Silhouette(
                            locked: _relicRank(r) != null,
                            child: SheetSprite(
                              sprite: game.sprites.relic(r),
                              scale: 1,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: Space.lg),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(width: Space.lg),
        InsetBox(
          width: _detailWidth,
          child: relic == null
              ? Text(l10n.compendiumRelicHint, style: GbText.disabled)
              : lockRank != null
              // Locked: the silhouette and the rank that unlocks it.
              ? Column(
                  children: [
                    Silhouette(
                      child: SheetSprite(
                        sprite: game.sprites.relic(relic),
                        scale: 3,
                      ),
                    ),
                    const SizedBox(height: Space.md),
                    Text(
                      l10n.compendiumLockedRank(lockRank.name),
                      textAlign: TextAlign.center,
                      style: GbText.muted,
                    ),
                  ],
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      SheetSprite(sprite: game.sprites.relic(relic), scale: 3),
                      const SizedBox(height: Space.md),
                      Text(
                        relic.name,
                        textAlign: TextAlign.center,
                        style: GbText.body.copyWith(
                          color: Relics.boss.contains(relic)
                              ? bossColor
                              : rarityColor(relic.rarity),
                        ),
                      ),
                      const SizedBox(height: Space.md),
                      Text(relic.description, style: GbText.small),
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  // --------------------------------------------------------------- enemies

  static Color _tierColor(FoeTier tier) => switch (tier) {
    FoeTier.common => AppColors.text,
    FoeTier.elite => AppColors.warning,
    FoeTier.boss => bossColor,
  };

  static String _kindText(AppLocalizations l10n, EnemyKind kind) =>
      switch (kind) {
        EnemyKind.machine => l10n.compendiumMachineText,
        EnemyKind.organic => l10n.compendiumOrganicText,
        EnemyKind.ethereal => l10n.compendiumEtherealText,
      };

  /// [entry]'s sprite fitted in a [size] square; a dark silhouette until
  /// it is unlocked.
  Widget _foeSprite(FoeEntry entry, double size, {required bool unlocked}) {
    final sprite = game.sprites.enemy(entry.def);
    final longest = sprite.src.width > sprite.src.height
        ? sprite.src.width
        : sprite.src.height;
    return SizedBox.square(
      dimension: size,
      child: Center(
        child: Silhouette(
          locked: !unlocked,
          child: SheetSprite(sprite: sprite, scale: size / longest),
        ),
      ),
    );
  }

  Widget _enemies(AppLocalizations l10n) {
    final progress = BestiaryProgress.instance;
    final known = Bestiary.all.where(progress.unlocked).length;
    final foe = _foe;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.compendiumRegistered(known, Bestiary.all.length),
                style: GbText.muted,
              ),
              const SizedBox(height: Space.xs),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final act in const [1, 2, 3]) ...[
                        Text(
                          l10n.compendiumMission(act),
                          style: GbText.body.copyWith(
                            color: AppColors.highlight,
                          ),
                        ),
                        for (final entry in Bestiary.all)
                          if (entry.act == act) _foeRow(entry, entry == foe),
                        const SizedBox(height: Space.md),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: Space.lg),
        InsetBox(
          width: _detailWidth,
          child: foe == null
              ? Text(l10n.compendiumEnemyHint, style: GbText.disabled)
              : SingleChildScrollView(child: _foeSheet(foe, l10n)),
        ),
      ],
    );
  }

  /// One line of the list: sprite, name (or ??? while locked) and, while
  /// locked, the fights still needed.
  Widget _foeRow(FoeEntry entry, bool selected) {
    final progress = BestiaryProgress.instance;
    final unlocked = progress.unlocked(entry);
    final needed = entry.tier.unlockFights;
    final color = unlocked ? _tierColor(entry.tier) : AppColors.textDisabled;
    return GestureDetector(
      onTap: withTap(() => setState(() => _foe = entry)),
      child: Container(
        margin: const EdgeInsets.only(bottom: Space.xxs),
        padding: const EdgeInsets.symmetric(
          horizontal: Space.xs,
          vertical: Space.xxs,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.background : null,
          border: Border.all(
            color: selected ? AppColors.highlight : Colors.transparent,
            width: Stroke.hairline,
          ),
        ),
        child: Row(
          children: [
            _foeSprite(entry, 14, unlocked: unlocked),
            const SizedBox(width: Space.sm),
            Expanded(
              child: Text(
                unlocked ? entry.def.name : '???',
                overflow: TextOverflow.ellipsis,
                style: GbText.small.copyWith(color: color),
              ),
            ),
            Text(
              unlocked ? entry.tier.label : '${progress.fights(entry)}/$needed',
              style: GbText.small.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }

  /// The right panel: [entry]'s stats and how it fights, or how far it is
  /// from being unlocked.
  Widget _foeSheet(FoeEntry entry, AppLocalizations l10n) {
    final progress = BestiaryProgress.instance;
    final fights = progress.fights(entry);
    final needed = entry.tier.unlockFights;
    if (!progress.unlocked(entry)) {
      return Column(
        children: [
          _foeSprite(entry, 48, unlocked: false),
          const SizedBox(height: Space.md),
          Text(
            '???',
            style: GbText.body.copyWith(color: AppColors.textDisabled),
          ),
          const SizedBox(height: Space.md),
          Text(
            l10n.compendiumUnlockHint(needed),
            textAlign: TextAlign.center,
            style: GbText.small,
          ),
          const SizedBox(height: Space.xs),
          Text(l10n.compendiumBattles(fights, needed), style: GbText.muted),
        ],
      );
    }
    final def = entry.def;
    final traits = [
      if (def.footprint.length > 1)
        l10n.compendiumTraitSize(def.footprint.length),
      if (!def.pushable) l10n.compendiumTraitUnpushable,
      if (def.frontShield) l10n.compendiumTraitFrontShield,
      if (def.prism) l10n.compendiumTraitPrism,
      if (def.lavaImmune) l10n.compendiumTraitLavaImmune,
    ];
    Widget stat(String label, String value, {Color color = AppColors.text}) =>
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '$label ',
                style: const TextStyle(color: AppColors.textMuted),
              ),
              TextSpan(
                text: value,
                style: TextStyle(color: color),
              ),
            ],
          ),
          style: GbText.small,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: _foeSprite(entry, 48, unlocked: true)),
        const SizedBox(height: Space.md),
        Center(
          child: Text(
            def.name,
            textAlign: TextAlign.center,
            style: GbText.body.copyWith(color: _tierColor(entry.tier)),
          ),
        ),
        Center(
          child: Text(
            '${l10n.compendiumMission(entry.act)} · ${entry.tier.label}',
            style: GbText.muted,
          ),
        ),
        const SizedBox(height: Space.md),
        stat('HP', '${def.hp}', color: AppColors.success),
        stat(l10n.compendiumStatKind, def.kind.label),
        // stat(l10n.compendiumStatElement, def.element.label),
        for (final attack in def.attacks)
          stat(attack.kind.label, l10n.compendiumDamage(attack.damage)),
        const SizedBox(height: Space.xs),
        Text(
          _kindText(l10n, def.kind),
          style: GbText.small.copyWith(color: Pico.lavender),
        ),
        for (final trait in traits)
          Text('- $trait', style: GbText.small.copyWith(color: Pico.peach)),
        const SizedBox(height: Space.md),
        Text(entry.description, style: GbText.small),
        const SizedBox(height: Space.md),
        Text(l10n.compendiumFaced(fights), style: GbText.disabled),
      ],
    );
  }
}

/// A tab or filter of the Compêndio: the [active] one is filled.
class _Filter extends StatelessWidget {
  const _Filter({
    required this.label,
    required this.active,
    required this.onPressed,
  });

  final String label;
  final bool active;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => PetButton(
    label: label,
    size: PetButtonSize.small,
    active: active,
    onPressed: onPressed,
  );
}

/// A card the career hasn't unlocked: its dark silhouette with the number
/// of the rank that unlocks it. Can't be zoomed; [onTap] tells the rank.
class _LockedCard extends StatelessWidget {
  const _LockedCard({
    required this.def,
    required this.sprites,
    required this.label,
    required this.onTap,
  });

  final ChipDef def;
  final GameSprites sprites;
  final String label;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: withTap(onTap),
    child: Stack(
      children: [
        Silhouette(
          child: ChipCardView(def: def, sprites: sprites, width: _cardWidth),
        ),
        // Kept inside the card: it never widens it.
        Positioned.fill(
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: GbText.muted,
            ),
          ),
        ),
      ],
    ),
  );
}
