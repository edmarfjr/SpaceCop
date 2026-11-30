import 'package:flutter/material.dart';

import '../../domain/battle/bestiary.dart';
import '../../domain/battle/enemies.dart';
import '../../domain/chips/battle_chip.dart';
import '../../domain/chips/chip_library.dart';
import '../../domain/meta/career.dart';
import '../../domain/run/relics.dart';
import '../../game/audio.dart';
import '../../game/bestiary_progress.dart';
import '../../game/career_progress.dart';
import '../../game/sprites.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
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
/// sortable, and every relic, by rarity.
class CompendiumOverlay extends StatefulWidget {
  const CompendiumOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<CompendiumOverlay> createState() => _CompendiumOverlayState();
}

enum _Tab { cards, relics, enemies }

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

  void _set(VoidCallback change) {
    GameAudio.instance.play(Sfx.tap);
    setState(change);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scanlines(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(6, 4, 6, 4),
        child: Column(
          children: [
            Row(
              children: [
                _tab(
                  l10n.compendiumCards,
                  _tabShown == _Tab.cards,
                  () => _tabShown = _Tab.cards,
                ),
                const SizedBox(width: 4),
                _tab(
                  l10n.compendiumRelics,
                  _tabShown == _Tab.relics,
                  () => _tabShown = _Tab.relics,
                ),
                const SizedBox(width: 4),
                _tab(
                  l10n.compendiumEnemies,
                  _tabShown == _Tab.enemies,
                  () => _tabShown = _Tab.enemies,
                ),
                const Spacer(),
                TextButton(
                  autofocus: true,
                  onPressed: withTap(game.backToMenu),
                  child: Text(l10n.commonBack),
                ),
              ],
            ),
            const SizedBox(height: 4),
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

  /// A tab or filter: [selected] ones are filled.
  Widget _tab(
    String label,
    bool selected,
    VoidCallback onTap, {
    Color color = Pico.darkBlue,
  }) => GestureDetector(
    onTap: () => _set(onTap),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: selected ? Pico.blue : Pico.midnight,
        border: Border.all(
          color: selected ? Pico.white : Pico.lavender,
          width: selected ? 2 : 1,
        ),
      ),
      child: Text(label, style: GbText.small.copyWith(color: selected ? Pico.darkBlue : Pico.white,)),
    ),
  );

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
                  _tab(
                    l10n.compendiumAll,
                    _family == null,
                    () => _family = null,
                  ),
                  for (final family in ChipFamily.values) ...[
                    const SizedBox(width: 3),
                    _tab(
                      family.label,
                      _family == family,
                      () => _family = family,
                      color: Pico.white,//familyColor(family),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                for (final sort in _Sort.values) ...[
                  _tab(
                    _sort == sort
                        ? '${sort.label(l10n)} ${_ascending ? '+' : '-'}'
                        : sort.label(l10n),
                    _sort == sort,
                    // Tapping the current order flips it.
                    () => _sort == sort
                        ? _ascending = !_ascending
                        : (_sort = sort, _ascending = true),
                  ),
                  const SizedBox(width: 3),
                ],
                const Spacer(),
                _tab(
                  '${_upgraded ? '[x]' : '[ ]'} ${l10n.compendiumShowUpgrades}',
                  _upgraded,
                  () => _upgraded = !_upgraded,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 3,
                  runSpacing: 3,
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
                          onTap: () => _set(() => _lockedHint = rank),
                        )
                      else
                        ChipCardView(
                          def: def,
                          sprites: game.sprites,
                          width: 44,
                          onTap: () => _set(() => _zoomed = def),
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
              onTap: () => _set(() => _lockedHint = null),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: petWindow,
                child: Text(
                  l10n.compendiumLockedHint(rank.name, rank.xp),
                  textAlign: TextAlign.center,
                  style: GbText.small.copyWith(color: Pico.yellow),
                ),
              ),
            ),
          ),
        if (_zoomed case final def?)
          Positioned.fill(
            child: CardPreview(
              def: def,
              sprites: game.sprites,
              onClose: () => _set(() => _zoomed = null),
            ),
          ),
      ],
    );
  }

  /// [rank] if the career hasn't reached it yet: what still locks an item.
  static RankDef? _lockingRank(RankDef? rank) =>
      rank != null && rank.xp > CareerProgress.instance.xp ? rank : null;

  static RankDef? _relicRank(RelicDef relic) =>
      _lockingRank(Career.rankOfRelic(relic.id));

  /// [child] as a dark silhouette when [locked].
  static Widget _silhouette(Widget child, {required bool locked}) => locked
      ? ColorFiltered(
          colorFilter: const ColorFilter.mode(Pico.darkGray, BlendMode.srcIn),
          child: child,
        )
      : child;

  // ---------------------------------------------------------------- relics

  static List<(String, String, List<RelicDef>, Rarity?)> _sections(
    AppLocalizations l10n,
  ) => [
    (
      l10n.compendiumCommon,
      l10n.compendiumCommonText,
      [
        for (final r in Relics.all)
          if (r.rarity == Rarity.common) r,
      ],
      Rarity.common,
    ),
    (
      l10n.compendiumUncommon,
      l10n.compendiumUncommonText,
      [
        for (final r in Relics.all)
          if (r.rarity == Rarity.uncommon) r,
      ],
      Rarity.uncommon,
    ),
    (
      l10n.compendiumRare,
      l10n.compendiumRareText,
      [
        for (final r in Relics.all)
          if (r.rarity == Rarity.rare) r,
      ],
      Rarity.rare,
    ),
    (l10n.compendiumEvent, l10n.compendiumEventText, Relics.events, null),
    (l10n.compendiumBoss, l10n.compendiumBossText, Relics.boss, null),
  ];

  Widget _relics(AppLocalizations l10n) {
    final relic = _relic;
    final lockRank = relic == null ? null : _relicRank(relic);
    final sections = _sections(l10n);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (title, text, relics, rarity) in sections) ...[
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$title: ',
                          style: GbText.body.copyWith(
                            color: rarity == null
                                ? Pico.red
                                : rarityColor(rarity),
                          ),
                        ),
                        TextSpan(text: text),
                      ],
                    ),
                    style: GbText.small,
                  ),
                  const SizedBox(height: 2),
                  Wrap(
                    spacing: 2,
                    runSpacing: 2,
                    children: [
                      for (final r in relics)
                        GestureDetector(
                          onTap: () => _set(() => _relic = r),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: r == relic
                                    ? Pico.yellow
                                    : Colors.transparent,
                              ),
                            ),
                            child: _silhouette(
                              SheetSprite(
                                sprite: game.sprites.relic(r),
                                scale: 1,
                              ),
                              locked: _relicRank(r) != null,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 112,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Pico.black,
            border: Border.all(color: Pico.lightGray, width: 0.5),
          ),
          child: relic == null
              ? Text(
                  l10n.compendiumRelicHint,
                  style: GbText.small.copyWith(color: Pico.darkGray),
                )
              : lockRank != null
              // Locked: the silhouette and the rank that unlocks it.
              ? Column(
                  children: [
                    _silhouette(
                      SheetSprite(sprite: game.sprites.relic(relic), scale: 3),
                      locked: true,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.compendiumLockedRank(lockRank.name),
                      textAlign: TextAlign.center,
                      style: GbText.small.copyWith(color: Pico.lightGray),
                    ),
                  ],
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      SheetSprite(sprite: game.sprites.relic(relic), scale: 3),
                      const SizedBox(height: 4),
                      Text(
                        relic.name,
                        textAlign: TextAlign.center,
                        style: GbText.body.copyWith(
                          color: Relics.boss.contains(relic)
                              ? Pico.red
                              : rarityColor(relic.rarity),
                        ),
                      ),
                      const SizedBox(height: 4),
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
    FoeTier.common => Pico.white,
    FoeTier.elite => Pico.orange,
    FoeTier.boss => Pico.red,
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
    final art = SheetSprite(sprite: sprite, scale: size / longest);
    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: unlocked
            ? art
            : ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  Pico.darkGray,
                  BlendMode.srcIn,
                ),
                child: art,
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
                style: GbText.small.copyWith(color: Pico.lightGray),
              ),
              const SizedBox(height: 2),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final act in const [1, 2, 3]) ...[
                        Text(
                          l10n.compendiumMission(act),
                          style: GbText.body.copyWith(color: Pico.yellow),
                        ),
                        for (final entry in Bestiary.all)
                          if (entry.act == act) _foeRow(entry, entry == foe),
                        const SizedBox(height: 4),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 120,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Pico.black,
            border: Border.all(color: Pico.lightGray, width: 0.5),
          ),
          child: foe == null
              ? Text(
                  l10n.compendiumEnemyHint,
                  style: GbText.small.copyWith(color: Pico.darkGray),
                )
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
    return GestureDetector(
      onTap: () => _set(() => _foe = entry),
      child: Container(
        margin: const EdgeInsets.only(bottom: 1),
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
        decoration: BoxDecoration(
          color: selected ? Pico.darkBlue : Colors.transparent,
          border: Border.all(
            color: selected ? Pico.yellow : Colors.transparent,
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            _foeSprite(entry, 14, unlocked: unlocked),
            const SizedBox(width: 3),
            Expanded(
              child: Text(
                unlocked ? entry.def.name : '???',
                overflow: TextOverflow.ellipsis,
                style: GbText.small.copyWith(
                  color: unlocked ? _tierColor(entry.tier) : Pico.darkGray,
                ),
              ),
            ),
            if (unlocked)
              Text(
                entry.tier.label,
                style: GbText.small.copyWith(color: _tierColor(entry.tier)),
              )
            else
              Text(
                '${progress.fights(entry)}/$needed',
                style: GbText.small.copyWith(color: Pico.darkGray),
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
          const SizedBox(height: 4),
          Text('???', style: GbText.body.copyWith(color: Pico.darkGray)),
          const SizedBox(height: 4),
          Text(
            l10n.compendiumUnlockHint(needed),
            textAlign: TextAlign.center,
            style: GbText.small,
          ),
          const SizedBox(height: 2),
          Text(
            l10n.compendiumBattles(fights, needed),
            style: GbText.small.copyWith(color: Pico.lightGray),
          ),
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
    Widget stat(String label, String value, {Color color = Pico.white}) =>
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '$label ',
                style: const TextStyle(color: Pico.lightGray),
              ),
              TextSpan(text: value, style: TextStyle(color: color)),
            ],
          ),
          style: GbText.small,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: _foeSprite(entry, 48, unlocked: true)),
        const SizedBox(height: 4),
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
            style: GbText.small.copyWith(color: Pico.lightGray),
          ),
        ),
        const SizedBox(height: 4),
        stat('HP', '${def.hp}', color: Pico.green),
        stat(l10n.compendiumStatKind, def.kind.label),
        stat(l10n.compendiumStatElement, def.element.label),
        if (def.shotDamage > 0)
          stat(l10n.compendiumStatShot, l10n.compendiumDamage(def.shotDamage)),
        const SizedBox(height: 2),
        Text(
          _kindText(l10n, def.kind),
          style: GbText.small.copyWith(color: Pico.lavender),
        ),
        for (final trait in traits)
          Text('- $trait', style: GbText.small.copyWith(color: Pico.peach)),
        const SizedBox(height: 4),
        Text(entry.description, style: GbText.small),
        const SizedBox(height: 4),
        Text(
          l10n.compendiumFaced(fights),
          style: GbText.small.copyWith(color: Pico.darkGray),
        ),
      ],
    );
  }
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
    onTap: onTap,
    child: Stack(
      children: [
        ColorFiltered(
          colorFilter: const ColorFilter.mode(Pico.darkGray, BlendMode.srcIn),
          child: ChipCardView(def: def, sprites: sprites, width: 44),
        ),
        // Kept inside the card: it never widens it.
        Positioned.fill(
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: GbText.small.copyWith(color: Pico.lightGray),
            ),
          ),
        ),
      ],
    ),
  );
}
