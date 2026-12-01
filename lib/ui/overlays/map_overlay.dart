import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';

import '../../domain/map/run_map.dart';
import '../../domain/run/relics.dart';
import '../../domain/run/run_state.dart';
import '../../game/star_cop_game.dart';
import '../../game/sprites.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../feedback.dart';
import '../theme.dart';
import '../widgets/sheet_sprite.dart';

/// Slay the Spire style map, floor 0 at the bottom and the boss on top.
/// Only nodes in [RunState.availableNodes] are tappable (and focusable, for
/// the keyboard); the leftmost one starts focused.
///
/// Spans the width of the wide screen and is taller than it: only some
/// floors show at once, the rest is reached by dragging. It opens scrolled
/// to the floor the player can enter.
///
/// Left/right cycle through the available nodes, wrapping around, instead
/// of Flutter's geometric focus search, which skips nodes on the map.
class MapOverlay extends StatefulWidget {
  const MapOverlay({super.key, required this.game});

  final StarCopGame game;

  static const _nodeSize = 20.0;

  /// Vertical distance between floors, in virtual px.
  static const _floorStep = 28.0;

  @override
  State<MapOverlay> createState() => _MapOverlayState();
}

class _MapOverlayState extends State<MapOverlay> {
  late final List<MapNode> _available = List.of(widget.game.run.availableNodes)
    ..sort((a, b) => a.x.compareTo(b.x));
  late final List<FocusNode> _focus = [
    for (final node in _available) FocusNode(debugLabel: 'map ${node.x}'),
  ];

  StarCopGame get game => widget.game;

  /// Relic whose icon is being held down: its description shows meanwhile.
  RelicDef? _held;

  /// Node being held down: what it is shows meanwhile.
  MapNode? _heldNode;

  /// The node legend, toggled by its "?" button.
  bool _legend = false;

  ScrollController? _scroll;

  @override
  void dispose() {
    for (final node in _focus) {
      node.dispose();
    }
    _scroll?.dispose();
    super.dispose();
  }

  void _cycle(TraversalDirection direction) {
    if (_focus.isEmpty) return;
    final step = switch (direction) {
      TraversalDirection.right || TraversalDirection.down => 1,
      TraversalDirection.left || TraversalDirection.up => -1,
    };
    final current = _focus.indexWhere((f) => f.hasFocus);
    final next = current < 0 ? 0 : (current + step) % _focus.length;
    _focus[next].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final run = game.run;
    final available = _available;

    return ColoredBox(
      color: AppColors.backgroundInset,
      child: Stack(
        children: [
          _body(run, available),
          Positioned(
            top: Space.xs,
            right: Space.xs,
            child: Row(
              children: [
                // The node legend.
                PetIconButton(
                  icon: const Text('?', style: GbText.title),
                  active: _legend,
                  onPressed: () => setState(() => _legend = !_legend),
                ),
                const SizedBox(width: Space.md),
                PetIconButton(
                  icon: SheetSprite(sprite: game.sprites.pauseIcon),
                  onPressed: game.pause,
                ),
              ],
            ),
          ),
          if (_legend)
            Positioned(
              top: 24,
              right: 2,
              child: _Legend(sprites: game.sprites),
            ),
          if (_heldNode case final node?)
            Positioned(
              top: 24,
              left: 0,
              right: 0,
              child: Center(child: _nodeInfo(node, run)),
            ),
          if (_held case final relic?)
            Positioned(
              top: 18,
              left: 0,
              right: 0,
              child: Center(
                child: InfoCard(
                  sprite: game.sprites.relic(relic),
                  name: relic.name,
                  text: relic.description,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// What a held node is: its icon, name and what it gives.
  Widget _nodeInfo(MapNode node, RunState run) {
    final type = node.type!;
    final (name, text) = _describeNode(context.l10n, type, run.boss.name);
    return InfoCard(
      sprite: type == NodeType.boss
          ? game.sprites.bossNode(run.boss)
          : game.sprites.node(type),
      name: name,
      text: text,
    );
  }

  Widget _body(RunState run, List<MapNode> available) => Column(
    children: [
      Padding(
        // Room on the right for the legend and pause buttons.
        padding: const EdgeInsets.fromLTRB(Space.xs, Space.xs, 52, Space.xs),
        child: Container(
          height: PetIconButton.size.height,
          padding: const EdgeInsets.symmetric(horizontal: Space.md),
          decoration: petWindow,
          child: Row(
            children: [
              PetBadge(
                context.l10n.mapScreenAct(run.act),
                color: AppColors.warning,
              ),
              const SizedBox(width: Space.lg),
              Text('HP', style: GbText.muted),
              const SizedBox(width: Space.xs),
              PetProgressBar(
                width: 40,
                value: run.hp / run.maxHp,
                color: run.hp * 4 < run.maxHp
                    ? AppColors.danger
                    : AppColors.success,
              ),
              const SizedBox(width: Space.sm),
              Text('${run.hp}/${run.maxHp}', style: GbText.small),
              const SizedBox(width: Space.md),
              PetButton(
                label: context.l10n.mapScreenDeck(run.deck.length),
                size: PetButtonSize.small,
                onPressed: game.showDeck,
              ),
              const SizedBox(width: Space.md),
              SheetSprite(sprite: game.sprites.credits, scale: 0.75),
              Text(' ${run.credits}', style: GbText.small),
              // Many relics scroll sideways instead of overflowing.
              Flexible(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final relic in run.relics)
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onLongPressStart: (_) =>
                              setState(() => _held = relic),
                          onLongPressEnd: (_) => setState(() => _held = null),
                          onLongPressCancel: () => setState(() => _held = null),
                          // The padding makes the icon easier to hold.
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(3, 2, 1, 2),
                            // Bigger art shrinks to the usual 16 px.
                            child: FittedSprite(game.sprites.relic(relic)),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      Expanded(
        child: LayoutBuilder(
          builder: (context, box) {
            const height = MapOverlay._floorStep * (RunMap.floorCount + 2);
            Offset center(MapNode n) => Offset(
              box.maxWidth * (n.x + 1) / (RunMap.columns + 1),
              height - MapOverlay._floorStep * (n.floor + 1),
            );
            // The floor to enter sits in the lower part of the view.
            final floor = available.firstOrNull?.floor ?? 0;
            _scroll ??= ScrollController(
              initialScrollOffset:
                  (height -
                          MapOverlay._floorStep * (floor + 1) -
                          box.maxHeight * 0.75)
                      .clamp(0, max(0, height - box.maxHeight)),
            );

            final nodes = [...run.map.usedNodes, run.map.boss];
            return Actions(
              actions: {
                DirectionalFocusIntent: CallbackAction<DirectionalFocusIntent>(
                  onInvoke: (intent) {
                    _cycle(intent.direction);
                    return null;
                  },
                ),
              },
              child: ScrollConfiguration(
                // Mouse drags scroll too (desktop and web).
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: PointerDeviceKind.values.toSet(),
                  scrollbars: false,
                ),
                child: SingleChildScrollView(
                  controller: _scroll,
                  child: SizedBox(
                    height: height,
                    child: Stack(
                      children: [
                        const Positioned.fill(
                          child: CustomPaint(painter: _GridPainter()),
                        ),
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _EdgePainter(
                              run.map,
                              center,
                              current: run.current,
                              available: available,
                            ),
                          ),
                        ),
                        for (final node in nodes)
                          Positioned(
                            left: center(node).dx - MapOverlay._nodeSize / 2,
                            top: center(node).dy - MapOverlay._nodeSize / 2,
                            child: _NodeButton(
                              onHold: (held) => setState(
                                () => _heldNode = held ? node : null,
                              ),
                              node: node,
                              sprite: node.type == NodeType.boss
                                  ? game.sprites.bossNode(run.boss)
                                  : game.sprites.node(node.type!),
                              isCurrent: node == run.current,
                              focusNode: available.contains(node)
                                  ? _focus[available.indexOf(node)]
                                  : null,
                              autofocus: node == available.firstOrNull,
                              onTap: available.contains(node)
                                  ? () => game.selectNode(node)
                                  : null,
                            ),
                          ),
                        // "Você está aqui": the player beside her node.
                        if (run.current case final current?)
                          Positioned(
                            left: center(current).dx + MapOverlay._nodeSize / 2,
                            top: center(current).dy - 18,
                            child: IgnorePointer(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SheetSprite(
                                    sprite: game.sprites.playerIdle,
                                    scale: 1,
                                  ),
                                  PetBadge(context.l10n.mapScreenYou),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
}

class _NodeButton extends StatefulWidget {
  const _NodeButton({
    required this.node,
    required this.sprite,
    required this.isCurrent,
    required this.onHold,
    this.focusNode,
    this.autofocus = false,
    this.onTap,
  });

  final MapNode node;
  final Sprite sprite;
  final bool isCurrent;
  final FocusNode? focusNode;
  final bool autofocus;
  final VoidCallback? onTap;

  /// Holding any node shows what it is: true when held, false on release.
  final ValueChanged<bool> onHold;

  @override
  State<_NodeButton> createState() => _NodeButtonState();
}

class _NodeButtonState extends State<_NodeButton>
    with SingleTickerProviderStateMixin {
  bool _focused = false;

  /// The border of the nodes the player can pick blinks yellow and white,
  /// so the next step stands out; the node itself stays fully lit. Built
  /// in [initState], not lazily: a lazy one first touched by [dispose]
  /// would look up the deactivated tree for its ticker.
  late final AnimationController _blink;

  @override
  void initState() {
    super.initState();
    _blink = AnimationController(vsync: this, duration: Motion.blink);
    if (widget.onTap != null) _blink.repeat(reverse: true);
  }

  @override
  void dispose() {
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onTap = widget.onTap;
    final active = onTap != null;
    Widget node(Color border) => Container(
      width: MapOverlay._nodeSize,
      height: MapOverlay._nodeSize,
      decoration: BoxDecoration(
        // Black behind the icon, so the grid doesn't cross it; the keyboard
        // focus fills it like a focused button.
        color: _focused ? AppColors.focus : AppColors.backgroundInset,
        borderRadius: BorderRadius.circular(Space.xs),
        border: Border.all(color: border, width: Stroke.thin),
      ),
      alignment: Alignment.center,
      child: SheetSprite(sprite: widget.sprite, scale: 2),
    );
    Widget holdable(Widget child) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPressStart: (_) => widget.onHold(true),
      onLongPressEnd: (_) => widget.onHold(false),
      onLongPressCancel: () => widget.onHold(false),
      child: child,
    );
    if (!active) {
      if (widget.isCurrent) return holdable(node(AppColors.focusBorder));
      // The nodes that can't be picked, except the current one, fade.
      return holdable(
        Opacity(opacity: Fade.dimmed, child: node(Colors.transparent)),
      );
    }
    final button = GestureDetector(
      onTap: withTap(onTap),
      onLongPressStart: (_) => widget.onHold(true),
      onLongPressEnd: (_) => widget.onHold(false),
      onLongPressCancel: () => widget.onHold(false),
      child: AnimatedBuilder(
        animation: _blink,
        builder: (context, _) =>
            node(Color.lerp(AppColors.highlight, Pico.white, _blink.value)!),
      ),
    );
    return FocusableActionDetector(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      onFocusChange: (focused) => setState(() => _focused = focused),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            onTap();
            return null;
          },
        ),
      },
      child: button,
    );
  }
}

/// Paths that stop [_inset] short of each node's center: solid
/// [Pico.blue] where the player has been, solid [Pico.yellow] from her
/// node to the ones she can pick, dashed white elsewhere.
class _EdgePainter extends CustomPainter {
  _EdgePainter(
    this.map,
    this.center, {
    required this.current,
    required this.available,
  });

  static const _inset = 10.0;
  static const _dash = 4.0;
  static const _gap = 3.0;

  final RunMap map;
  final Offset Function(MapNode) center;
  final MapNode? current;
  final List<MapNode> available;

  @override
  void paint(Canvas canvas, Size size) {
    Paint pen(Color color) => Paint()
      ..color = color
      ..strokeWidth = 1
      ..isAntiAlias = false;
    final dashed = pen(Pico.white);
    final walked = pen(Pico.blue);
    final next = pen(Pico.yellow);
    for (final node in map.usedNodes) {
      for (final to in map.nextOf(node)) {
        final from = center(node);
        final delta = center(to) - from;
        final length = delta.distance;
        if (length <= 2 * _inset) continue;
        final dir = delta / length;
        final solid = node.visited && to.visited
            ? walked
            : node == current && available.contains(to)
            ? next
            : null;
        if (solid != null) {
          canvas.drawLine(
            from + dir * _inset,
            from + dir * (length - _inset),
            solid,
          );
          continue;
        }
        for (var d = _inset; d < length - _inset; d += _dash + _gap) {
          final end = min(d + _dash, length - _inset);
          canvas.drawLine(from + dir * d, from + dir * end, dashed);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_EdgePainter oldDelegate) =>
      oldDelegate.map != map || oldDelegate.current != current;
}

/// Battle Network's jack-in, over a battle that just started: 12 bands in
/// two colors cover the screen with the word in the middle, then withdraw
/// to alternating sides, in 8 steps with no easing, like pixel art. The
/// battle waits for the player meanwhile. Skipped when the system asks
/// for less motion.
class JackInOverlay extends StatefulWidget {
  const JackInOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<JackInOverlay> createState() => _JackInOverlayState();
}

class _JackInOverlayState extends State<JackInOverlay>
    with SingleTickerProviderStateMixin {
  static const _bands = 12;
  static const _steps = 8;

  /// The word holds for the first part, then the bands withdraw.
  static const _hold = 0.4;

  late final AnimationController _play =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 900),
      )..addStatusListener((status) {
        if (status == AnimationStatus.completed) widget.game.endJackIn();
      });

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => widget.game.endJackIn(),
      );
    } else if (!_play.isAnimating && !_play.isCompleted) {
      _play.forward();
    }
  }

  @override
  void dispose() {
    _play.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The word comes translated (see StarCopGame.jackIn).
    final (light, dark, word) = widget.game.jackIn;
    // Absorbs taps and swipes until the battle shows.
    return AbsorbPointer(
      child: AnimatedBuilder(
        animation: _play,
        builder: (context, _) {
          final t = _play.value;
          // Covered while holding; then 1 → 0 in whole steps.
          final cover = t < _hold
              ? 1.0
              : 1 - ((t - _hold) / (1 - _hold) * _steps).ceil() / _steps;
          return LayoutBuilder(
            builder: (context, box) {
              final band = box.maxHeight / _bands;
              return Stack(
                children: [
                  for (var i = 0; i < _bands; i++)
                    Positioned(
                      top: i * band,
                      height: band,
                      width: box.maxWidth * cover,
                      // Even bands withdraw to the left, odd ones right.
                      left: i.isEven ? 0 : box.maxWidth * (1 - cover),
                      child: ColoredBox(color: i.isEven ? light : dark),
                    ),
                  if (t < _hold)
                    Center(
                      child: Text(
                        word,
                        style: GbText.title.copyWith(
                          color: Pico.white,
                          letterSpacing: 2,
                          shadows: pixelOutline(size: 1.25),
                        ),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// The map's background: an [AppColors.mapGrid] line every [_step] px,
/// like the battle's data grid.
class _GridPainter extends CustomPainter {
  const _GridPainter();

  static const double _step = 16;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.mapGrid
      ..isAntiAlias = false;
    for (var x = 0.0; x < size.width; x += _step) {
      canvas.drawRect(Rect.fromLTWH(x, 0, 1, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += _step) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}

/// Name and what a node holds, for the legend and a held node.
(String, String) _describeNode(
  AppLocalizations l10n,
  NodeType type,
  String bossName,
) => switch (type) {
  NodeType.battle => (l10n.mapScreenBattle, l10n.mapScreenBattleText),
  NodeType.elite => (l10n.mapScreenElite, l10n.mapScreenEliteText),
  NodeType.event => (l10n.mapScreenEvent, l10n.mapScreenEventText),
  NodeType.rest => (l10n.mapScreenRest, l10n.mapScreenRestText),
  NodeType.shop => (l10n.mapScreenShop, l10n.mapScreenShopText),
  NodeType.boss => (l10n.mapScreenBoss, '$bossName.'),
};

/// What each node icon is, under the "?" button.
class _Legend extends StatelessWidget {
  const _Legend({required this.sprites});

  final GameSprites sprites;

  @override
  Widget build(BuildContext context) => PetWindow(
    title: context.l10n.mapScreenLegend,
    width: 84,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final type in [
          NodeType.battle,
          NodeType.elite,
          NodeType.event,
          NodeType.rest,
          NodeType.shop,
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: Space.xs),
            child: Row(
              children: [
                SheetSprite(sprite: sprites.node(type), scale: 1),
                const SizedBox(width: Space.md),
                Text(
                  _describeNode(context.l10n, type, '').$1,
                  style: GbText.small,
                ),
              ],
            ),
          ),
        const SizedBox(height: Space.xs),
        Text(context.l10n.mapScreenLegendHint, style: GbText.muted),
      ],
    ),
  );
}
