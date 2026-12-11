import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/battle/battle_state.dart';
import '../../domain/battle/enemies.dart';
import '../../domain/battle/panels.dart';
import '../../domain/chips/battle_chip.dart';
import '../../domain/chips/chip_library.dart';
import '../../domain/grid.dart';
import '../../domain/map/run_map.dart';
import '../../domain/run/events.dart';
import '../../domain/run/relics.dart';
import '../../domain/run/run_state.dart' show actCount;
import '../../game/sprites.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../feedback.dart';
import '../theme.dart';
import '../widgets/chip_card_view.dart';
import '../widgets/sheet_sprite.dart';

/// One page of the manual, drawn from the game's sprites, in the language
/// of [l].
typedef _PageBuilder = Widget Function(GameSprites sprites, AppLocalizations l);

/// A chapter of the manual: its title (shown over each of its pages and in
/// the index, in the language given) and its pages.
class _Chapter {
  const _Chapter(this.title, this.pages);

  final String Function(AppLocalizations l) title;
  final List<_PageBuilder> pages;
}

/// Manual, opened from the title screen: an old game booklet, one page at
/// a time. The first page is the index; arrows, a sideways swipe or the
/// left/right keys turn the page, Esc goes back to the menu.
class ManualOverlay extends StatefulWidget {
  const ManualOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<ManualOverlay> createState() => _ManualOverlayState();
}

class _ManualOverlayState extends State<ManualOverlay> {
  late final List<_Chapter> _chapters = _book();

  /// Every page in order, with its chapter.
  late final List<(_Chapter, _PageBuilder)> _pages = [
    for (final chapter in _chapters)
      for (final page in chapter.pages) (chapter, page),
  ];

  int _page = 0;

  /// "Voltar". Opened over the pause, whose button already holds the
  /// focus, autofocus does nothing: the focus is taken by hand, so the
  /// keys (Esc, arrows) reach the manual.
  final _back = FocusNode(debugLabel: 'manual back');

  StarCopGame get game => widget.game;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _back.requestFocus();
    });
  }

  @override
  void dispose() {
    _back.dispose();
    super.dispose();
  }

  void _turn(int step) {
    final next = (_page + step).clamp(0, _pages.length - 1);
    if (next == _page) return;
    menuTapFeedback();
    setState(() => _page = next);
  }

  void _open(_Chapter chapter) =>
      setState(() => _page = _pages.indexWhere((p) => p.$1 == chapter));

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowLeft:
        _turn(-1);
      case LogicalKeyboardKey.arrowRight:
        _turn(1);
      case LogicalKeyboardKey.escape:
        game.closeManual();
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (chapter, page) = _pages[_page];
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onKey,
      child: Scanlines(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 2),
          child: Column(
            children: [
              // The booklet's own heading: the chapter in yellow over a red
              // rule, instead of the system's title bar.
              Row(
                children: [
                  Text(
                    chapter.title(l),
                    style: GbText.title.copyWith(color: AppColors.highlight),
                  ),
                  const Spacer(),
                  Text('${_page + 1}/${_pages.length}', style: GbText.muted),
                  const SizedBox(width: Space.lg),
                  PetButton(
                    label: l.commonBack,
                    focusNode: _back,
                    onPressed: game.closeManual,
                  ),
                ],
              ),
              const SizedBox(height: Space.xs),
              Container(height: Stroke.thin, color: AppColors.danger),
              const SizedBox(height: Space.md),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragEnd: (d) {
                    final v = d.primaryVelocity ?? 0;
                    if (v.abs() > 100) _turn(v < 0 ? 1 : -1);
                  },
                  child: _page == 0 ? _index(l) : page(game.sprites, l),
                ),
              ),
              Row(
                children: [
                  // Turning the page gives its own feedback.
                  PetButton(
                    label: l.manualPrev,
                    feedback: false,
                    onPressed: _page == 0 ? null : () => _turn(-1),
                  ),
                  const Spacer(),
                  if (_page != 0)
                    PetButton(
                      label: l.manualIndex,
                      onPressed: () => setState(() => _page = 0),
                    ),
                  const Spacer(),
                  PetButton(
                    label: l.manualNext,
                    feedback: false,
                    onPressed: _page == _pages.length - 1
                        ? null
                        : () => _turn(1),
                  ),
                ],
              ),
              const SizedBox(height: Space.xs),
            ],
          ),
        ),
      ),
    );
  }

  Widget _index(AppLocalizations l) {
    final chapters = _chapters.skip(1).toList();
    final half = (chapters.length + 1) ~/ 2;
    Widget column(Iterable<_Chapter> list) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final chapter in list)
            Padding(
              padding: const EdgeInsets.only(bottom: Space.sm),
              child: PetButton(
                label:
                    '${_pages.indexWhere((p) => p.$1 == chapter) + 1}  '
                    '${chapter.title(l)}',
                onPressed: () => _open(chapter),
              ),
            ),
        ],
      ),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [column(chapters.take(half)), column(chapters.skip(half))],
    );
  }
}

// ------------------------------------------------------------------ layout

/// Text with *starred* stretches in yellow, the booklet's bold.
Widget _text(String text, {TextStyle style = GbText.body}) {
  final parts = text.split('*');
  return Text.rich(
    TextSpan(
      children: [
        for (final (i, part) in parts.indexed)
          TextSpan(
            text: part,
            style: i.isOdd ? style.copyWith(color: AppColors.highlight) : null,
          ),
      ],
    ),
    style: style,
  );
}

/// Paragraphs, one under the other.
Widget _lines(List<String> lines) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    for (final line in lines) ...[_text(line), const SizedBox(height: 4)],
  ],
);

/// The usual page: an illustration on the left, the text on the right.
Widget _spread(Widget art, List<String> lines, {double artWidth = 110}) => Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    SizedBox(
      width: artWidth,
      child: Center(child: art),
    ),
    const SizedBox(width: 8),
    Expanded(child: _lines(lines)),
  ],
);

/// An icon with its explanation, in a list.
Widget _item(Widget icon, String text, {double iconWidth = 20}) => Padding(
  padding: const EdgeInsets.only(bottom: 4),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: iconWidth,
        child: Center(child: icon),
      ),
      const SizedBox(width: 4),
      Expanded(child: _text(text)),
    ],
  ),
);

/// A colored label: card family, rarity or enemy type.
Widget _tag(String label, Color color) =>
    Text(label, style: GbText.small.copyWith(color: color));

/// [items] in a grid of [columns], [rows] high, filling the page.
Widget _grid(List<Widget> items, {int columns = 2}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    for (var i = 0; i < items.length; i += columns)
      Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var j = i; j < i + columns; j++)
              Expanded(
                child: j < items.length ? items[j] : const SizedBox.shrink(),
              ),
          ],
        ),
      ),
  ],
);

/// [list] cut into pages of [size].
List<List<T>> _chunks<T>(List<T> list, int size) => [
  for (var i = 0; i < list.length; i += size)
    list.sublist(i, (i + size).clamp(0, list.length)),
];

/// A small battlefield: the grid with a few panels changed, the player and
/// two enemies, like the real one at 1× art scale.
class _MiniField extends StatelessWidget {
  const _MiniField(this.sprites);

  final GameSprites sprites;

  static const _top = 16.0;
  static final _states = {
    GridPos(1, 1): PanelState.grass,
    GridPos(2, 0): PanelState.ice,
    GridPos(0, 2): PanelState.cracked,
    GridPos(3, 2): PanelState.lava,
  };

  @override
  Widget build(BuildContext context) {
    final units = {
      1: (1, sprites.playerIdle),
      0: (4, sprites.enemy(Enemies.gruntGun)),
      2: (5, sprites.enemy(Enemies.gruntDuck)),
    };
    return SizedBox(
      width: 120,
      height: _top + 2 * 14 + 20,
      child: Stack(
        children: [
          for (var y = 0; y < gridRows; y++) ...[
            for (var x = 0; x < gridColumns; x++) ...[
              Positioned(
                left: x * 20,
                top: _top + y * 14,
                child: SheetSprite(
                  sprite: sprites.panel(
                    _states[GridPos(x, y)] ?? PanelState.normal,
                  ),
                  scale: 1,
                ),
              ),
              Positioned(
                left: x * 20,
                top: _top + y * 14,
                child: SheetSprite(
                  sprite: sprites.panelFrame(GridPos(x, y).homeSide),
                  scale: 1,
                ),
              ),
            ],
            if (units[y] case (final x, final sprite))
              Positioned(
                left: x * 20 + 10 - sprite.src.width / 2,
                top: _top + y * 14 + 8 - sprite.src.height,
                child: SheetSprite(sprite: sprite, scale: 1),
              ),
          ],
        ],
      ),
    );
  }
}

/// A panel with the player's frame on top, as it looks in battle.
Widget _panel(GameSprites s, PanelState state) => Stack(
  children: [
    SheetSprite(sprite: s.panel(state), scale: 1),
    SheetSprite(sprite: s.panelFrame(Team.player), scale: 1),
  ],
);

Widget _cardEntry(GameSprites s, ChipDef def) => Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    ChipCardView(def: def, sprites: s, width: 36, focusable: false),
    const SizedBox(width: 4),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(def.name, style: GbText.body),
          Row(
            children: [
              _tag(def.family.label, familyColor(def.family)),
              const SizedBox(width: 4),
              _tag(def.rarity.label, rarityColor(def.rarity)),
            ],
          ),
          const SizedBox(height: 2),
          Text(def.description, style: GbText.small),
        ],
      ),
    ),
  ],
);

Widget _relicEntry(
  GameSprites s,
  AppLocalizations l,
  RelicDef relic, {
  bool boss = false,
}) => Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    SheetSprite(sprite: s.relic(relic), scale: 1),
    const SizedBox(width: 4),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(child: Text(relic.name, style: GbText.body)),
              const SizedBox(width: 4),
              boss
                  ? _tag(l.manualBossTag, bossColor)
                  : _tag(relic.rarity.label, rarityColor(relic.rarity)),
            ],
          ),
          Text(relic.description, style: GbText.small),
        ],
      ),
    ),
  ],
);

Widget _enemyEntry(
  GameSprites s,
  AppLocalizations l,
  (EnemyDef, String) entry,
) {
  final (def, text) = entry;
  final sprite = s.enemy(def);
  final scale = (40 / sprite.src.height).clamp(0.0, 1.0);
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 40,
        height: 40,
        child: Center(
          child: SheetSprite(sprite: sprite, scale: scale),
        ),
      ),
      const SizedBox(width: 4),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(def.name, style: GbText.body),
            _tag(
              l.manualEnemyStats(def.hp, def.kind.label),
              AppColors.textMuted,
            ),
            const SizedBox(height: 2),
            Text(text, style: GbText.small),
          ],
        ),
      ),
    ],
  );
}

Widget _eventEntry(GameSprites s, EventDef event) => Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    if (s.event(event) case final sprite?)
      SheetSprite(sprite: sprite, scale: 0.5),
    const SizedBox(width: 4),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(event.title, style: GbText.body),
          Text(event.text, style: GbText.small),
        ],
      ),
    ),
  ],
);

// ------------------------------------------------------------------ content

/// Each mission's enemies, in groups, with how they fight.
List<(String, List<(EnemyDef, String)>)> _foes(AppLocalizations l) => [
  (
    l.manualFoesCommon(1),
    [
      (Enemies.gruntGun, l.manualFoeGruntGun),
      (Enemies.gruntDuck, l.manualFoeGruntDuck),
      (Enemies.gruntMelee, l.manualFoeGruntMelee),
      (Enemies.gruntGrenade, l.manualFoeGruntGrenade),
      (Enemies.gruntArtillery, l.manualFoeGruntArtillery),
      (Enemies.sentry, l.manualFoeSentry),
      (Enemies.rooster, l.manualFoeRooster),
    ],
  ),
  (
    l.manualFoesElites(1),
    [
      (Enemies.brute, l.manualFoeBrute),
      (Enemies.digger, l.manualFoeDigger),
      (Enemies.prism, l.manualFoePrism),
      (Enemies.lavaGuard, l.manualFoeLavaGuard),
      (Enemies.twoHead, l.manualFoeTwoHead),
    ],
  ),
  (
    l.manualFoesBosses(1),
    [
      (Enemies.tank, l.manualFoeTank),
      (Enemies.colonel, l.manualFoeColonel),
      (Enemies.argos, l.manualFoeArgos),
    ],
  ),
  (
    l.manualFoesCommon(2),
    [
      (Enemies.etWarrior, l.manualFoeEtWarrior),
      (Enemies.etGunner, l.manualFoeEtGunner),
      (Enemies.etTrap, l.manualFoeEtTrap),
      (Enemies.etShaman, l.manualFoeEtShaman),
      (Enemies.etShieldBearer, l.manualFoeEtShieldBearer),
      (Enemies.etHealer, l.manualFoeEtHealer),
      (Enemies.sentinel, l.manualFoeSentinel),
      (Enemies.scarab, l.manualFoeScarab),
      (Enemies.leaper, l.manualFoeLeaper),
      (Enemies.laserDrone, l.manualFoeLaserDrone),
    ],
  ),
  (
    l.manualFoesElites(2),
    [
      (Enemies.etRider, l.manualFoeEtRider),
      (Enemies.ruinGolem, l.manualFoeRuinGolem),
      (Enemies.priestess, l.manualFoePriestess),
      (Enemies.portal, l.manualFoePortal),
      (Enemies.etChampion, l.manualFoeEtChampion),
    ],
  ),
  (
    l.manualFoesBosses(2),
    [
      (Enemies.tribeKing, l.manualFoeTribeKing),
      (Enemies.highPriest, l.manualFoeHighPriest),
      (Enemies.serpent, l.manualFoeSerpent),
    ],
  ),
  (
    l.manualFoesCommon(3),
    [
      (Enemies.shadowGun, l.manualFoeShadowGun),
      (Enemies.shadowFly, l.manualFoeShadowFly),
      (Enemies.shadowJumper, l.manualFoeShadowJumper),
      (Enemies.shadowNest, l.manualFoeShadowNest),
    ],
  ),
  (
    l.manualFoesElitesAndBoss(3),
    [
      (Enemies.predator, l.manualFoePredator),
      (Enemies.stalker, l.manualFoeStalker),
      (Enemies.voidEye, l.manualFoeVoidEye),
    ],
  ),
];

List<_Chapter> _book() => [
  _Chapter((l) => l.manualIndex, [(_, _) => const SizedBox.shrink()]),
  _Chapter((l) => l.manualMissionTitle, [
    (s, l) => _spread(
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SheetSprite(sprite: s.playerIdle),
          SheetSprite(sprite: s.playerAttack),
        ],
      ),
      [l.manualMissionIntro, l.manualMissionActs, l.manualMissionDeck],
    ),
  ]),
  _Chapter((l) => l.manualControlsTitle, [
    (s, l) => _spread(SheetSprite(sprite: s.playerIdle, scale: 3), [
      l.manualControlsSwipe,
      l.manualControlsDrag,
      l.manualControlsTap,
      l.manualControlsTwoFingers,
    ]),
    (s, l) => _spread(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SheetSprite(sprite: s.deckIcon),
          const SizedBox(height: 6),
          SheetSprite(sprite: s.pauseIcon),
        ],
      ),
      [l.manualControlsKeyboard, l.manualControlsIcons, l.manualControlsFreeze],
    ),
  ]),
  _Chapter((l) => l.manualBattleTitle, [
    (s, l) => _spread(_MiniField(s), artWidth: 130, [
      l.manualBattleGrid,
      l.manualBattleFacing,
      l.manualBattleWarning,
    ]),
    (s, l) => _spread(
      ChipCardView(def: Chips.vShot, sprites: s, width: 56, focusable: false),
      [l.manualBattleTurn, l.manualBattleEnergy, l.manualBattleSingleUse],
    ),
  ]),
  _Chapter((l) => l.manualChainsTitle, [
    (s, l) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _lines([l.manualChainsRule]),
        for (final (family, status, name) in [
          (ChipFamily.projectile, Status.marked, l.manualStatusNameMarked),
          (ChipFamily.explosive, Status.burning, l.manualStatusNameBurning),
          (ChipFamily.energy, Status.stunned, l.manualStatusNameStunned),
          (ChipFamily.melee, Status.rooted, l.manualStatusNameRooted),
        ])
          _item(
            SheetSprite(sprite: s.status(status)),
            l.manualChainsStatus(family.label, name),
          ),
        _text(l.manualChainsNeutral, style: GbText.small),
      ],
    ),
  ]),
  _Chapter((l) => l.manualFoesTitle, [
    (s, l) => _spread(SheetSprite(sprite: s.enemy(Enemies.tank)), [
      l.manualFoesMachine,
      l.manualFoesOrganic,
      l.manualFoesEthereal,
      l.manualFoesShields,
    ]),
    (s, l) => _grid([
      for (final (status, text) in [
        (Status.burning, l.manualStatusBurning),
        (Status.wet, l.manualStatusWet),
        (Status.stunned, l.manualStatusStunned),
        (Status.rooted, l.manualStatusRooted),
        (Status.marked, l.manualStatusMarked),
        (Status.regen, l.manualStatusRegen),
      ])
        _item(SheetSprite(sprite: s.status(status)), text),
    ]),
  ]),
  _Chapter((l) => l.manualTerrainTitle, [
    (s, l) => _grid([
      for (final (state, text) in [
        (PanelState.cracked, l.manualTerrainCracked),
        (PanelState.hole, l.manualTerrainHole),
        (PanelState.ice, l.manualTerrainIce),
        (PanelState.grass, l.manualTerrainGrass),
        (PanelState.lava, l.manualTerrainLava),
        (PanelState.normal, l.manualTerrainNormal),
      ])
        _item(_panel(s, state), text, iconWidth: 20),
    ]),
    (s, l) => _spread(SheetSprite(sprite: s.obstacle(ObstacleKind.rock)), [
      l.manualTerrainBump,
      l.manualTerrainRock,
      l.manualTerrainPit,
      l.manualTerrainBarricade,
    ]),
  ]),
  _Chapter((l) => l.manualMapTitle, [
    (s, l) => _grid([
      for (final (type, text) in [
        (NodeType.battle, l.manualMapBattle),
        (NodeType.elite, l.manualMapElite),
        (NodeType.event, l.manualMapEvent),
        (NodeType.rest, l.manualMapRest),
        (NodeType.shop, l.manualMapShop),
        (NodeType.boss, l.manualMapBoss),
      ])
        _item(SheetSprite(sprite: s.node(type)), text, iconWidth: 32),
    ]),
    (s, l) => _spread(SheetSprite(sprite: s.node(NodeType.boss), scale: 3), [
      l.manualMapFloors,
      l.manualMapRewards,
      l.manualMapBossHeal,
    ]),
  ]),
  _Chapter((l) => l.manualRestShopTitle, [
    (s, l) => _spread(
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ChipCardView(
            def: Chips.cannon,
            sprites: s,
            width: 44,
            focusable: false,
          ),
          const SizedBox(width: 4),
          ChipCardView(
            def: Chips.upgradeOf(Chips.cannon)!,
            sprites: s,
            width: 44,
            focusable: false,
          ),
        ],
      ),
      [l.manualRestShopRest, l.manualRestShopShop],
    ),
  ]),
  _Chapter((l) => l.manualEventsTitle, [
    for (var act = 1; act <= actCount; act++)
      for (final page in _chunks(Events.of(act), 4))
        (s, l) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.compendiumMission(act),
              style: GbText.body.copyWith(color: Pico.orange),
            ),
            const SizedBox(height: 3),
            _grid([for (final e in page) _eventEntry(s, e)]),
          ],
        ),
  ]),
  /*  _Chapter((l) => l.manualCardsTitle, [
    for (final page in _chunks(Chips.all, 4))
      (s, l) => _grid([for (final def in page) _cardEntry(s, def)]),
  ]),
  _Chapter((l) => l.manualRelicsTitle, [
    for (final page in _chunks([...Relics.all, ...Relics.events], 6))
      (s, l) => _grid([for (final relic in page) _relicEntry(s, l, relic)]),
    (s, l) => _grid([
      for (final relic in Relics.boss) _relicEntry(s, l, relic, boss: true),
    ]),
  ]),
  // The pages are cut once, from the current language's list; each page
  // then reads its group in the language it is drawn in.
  _Chapter((l) => l.manualEnemiesTitle, [
    for (final (i, (_, foes)) in _foes(tr).indexed)
      for (var at = 0; at < foes.length; at += 4)
        (s, l) {
          final (group, foes) = _foes(l)[i];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(group, style: GbText.body.copyWith(color: Pico.orange)),
              const SizedBox(height: 3),
              _grid([
                for (final foe in foes.skip(at).take(4))
                  _enemyEntry(s, l, foe),
              ]),
            ],
          );
        },
  ]),
  */
  _Chapter((l) => l.manualCareerTitle, [
    (s, l) => _spread(SheetSprite(sprite: s.playerIdle, scale: 3), [
      l.manualCareerXp,
      l.manualCareerRanks,
      l.manualCareerDecks,
      l.manualCareerThreat,
    ]),
  ]),
  _Chapter((l) => l.manualTipsTitle, [
    (s, l) => _spread(SheetSprite(sprite: s.playerAttack, scale: 3), [
      l.manualTipsDodge,
      l.manualTipsEnergy,
      l.manualTipsKinds,
      l.manualTipsChains,
      l.manualTipsLeanDeck,
    ]),
  ]),
];
