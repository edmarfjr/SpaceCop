import 'package:flutter/material.dart';

import '../../domain/battle/battle_state.dart';
import '../../domain/battle/combat_tutorial.dart';
import '../../domain/grid.dart';
import '../../l10n/l10n.dart';
import '../theme.dart';

/// The combat tutorial's pieces of the battle HUD (see DESIGN.md,
/// "Tutorial de combate"): the Central's box under the grid and the
/// blinking frames on the panels to walk to.

/// Grid geometry in the virtual screen (`GridComponent.origin`, cells of
/// 40×32).
const double _gridLeft = 72;
const double _gridTop = 40;
const double _cellWidth = 40;
const double _cellHeight = 32;

/// The Central's line: under the grid, between the piles and the hand.
class TutorialBox extends StatelessWidget {
  const TutorialBox({
    super.key,
    required this.tutorial,
    required this.keyboard,
  });

  final CombatTutorial tutorial;

  /// Name keys instead of gestures (`StarCopGame.keyboardInput`).
  final bool keyboard;

  @override
  Widget build(BuildContext context) {
    final line = tutorial.line;
    if (line == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: 3),
      decoration: petWindowFramed(AppColors.highlight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(l10n.tutorialCentral, style: GbText.highlight),
              const Spacer(),
              if (tutorial.goal > 0)
                Text(
                  '${tutorial.progress}/${tutorial.goal}',
                  style: GbText.highlight,
                ),
            ],
          ),
          const SizedBox(height: Space.xs),
          _starred(
            keyboard
                ? _keysText(l10n, line, tutorial.card?.name ?? '')
                : _text(l10n, line, tutorial.card?.name ?? ''),
          ),
        ],
      ),
    );
  }

  /// The lines that talk about gestures, for the keyboard; the others are
  /// the same.
  static String _keysText(
    AppLocalizations l10n,
    TutorialLine line,
    String card,
  ) => switch (line) {
    TutorialLine.move => l10n.tutorialMoveKeys,
    TutorialLine.moveDrag => l10n.tutorialMoveDragKeys,
    TutorialLine.aim => l10n.tutorialAimKeys(card),
    TutorialLine.hold => l10n.tutorialHoldKeys(card),
    _ => _text(l10n, line, card),
  };

  /// [card] names the card the lesson asks for.
  static String _text(AppLocalizations l10n, TutorialLine line, String card) =>
      switch (line) {
        TutorialLine.move => l10n.tutorialMove,
        TutorialLine.moveDrag => l10n.tutorialMoveDrag,
        TutorialLine.aim => l10n.tutorialAim(card),
        TutorialLine.aimMiss => l10n.tutorialAimMiss,
        TutorialLine.hold => l10n.tutorialHold(card),
        TutorialLine.energy => l10n.tutorialEnergy,
        TutorialLine.energyShort => l10n.tutorialEnergyShort,
        TutorialLine.energyLeft => l10n.tutorialEnergyLeft,
        TutorialLine.energyDone => l10n.tutorialEnergyDone,
        TutorialLine.dodge => l10n.tutorialDodge,
        TutorialLine.dodgeHit => l10n.tutorialDodgeHit,
        TutorialLine.turn => l10n.tutorialTurn,
        TutorialLine.turnFreeze => l10n.tutorialTurnFreeze,
        TutorialLine.chain => l10n.tutorialChain,
        TutorialLine.chainBroken => l10n.tutorialChainBroken,
        TutorialLine.chainDone => l10n.tutorialChainDone,
        TutorialLine.hook => l10n.tutorialHook(card),
        TutorialLine.baton => l10n.tutorialBaton(card),
        TutorialLine.comboMiss => l10n.tutorialComboMiss,
        TutorialLine.good => l10n.tutorialGood,
        TutorialLine.free => l10n.tutorialFree,
      };

  /// *Starred* stretches in yellow, like the manual.
  static Widget _starred(String text) {
    final parts = text.split('*');
    return Text.rich(
      TextSpan(
        children: [
          for (final (i, part) in parts.indexed)
            TextSpan(text: part, style: i.isOdd ? GbText.highlight : null),
        ],
      ),
      style: GbText.small,
    );
  }
}

// ------------------------------------------------------------ ghost hand

/// What the ghost hand acts out: a [swipe] from one point to another, or
/// a [tap] / [hold] on a card. With the mouse, [hover] rests on the card
/// (to read it) before clicking.
enum GhostKind { swipe, tap, hold, hover }

typedef GhostGesture = ({GhostKind kind, Offset from, Offset to});

/// The lines whose lesson has a gesture to show.
const _ghostLines = {
  TutorialLine.move,
  TutorialLine.moveDrag,
  TutorialLine.aim,
  TutorialLine.aimMiss,
  TutorialLine.hold,
  TutorialLine.hook,
  TutorialLine.baton,
  TutorialLine.comboMiss,
};

/// The gesture the current lesson asks for, in virtual px; null when there
/// is none to show (a praise, a card being held, a lesson with no gesture
/// of its own). With [keyboard] (keyboard and mouse) the walking is left
/// to the keys and only the mouse's part on the cards is shown.
GhostGesture? ghostGesture(
  CombatTutorial tutorial,
  BattleState battle, {
  required bool keyboard,
  required bool holding,
}) {
  final line = tutorial.line;
  if (holding || !_ghostLines.contains(line)) return null;
  final player = battle.player.pos;
  final targets = tutorial.targets;
  if (targets.isNotEmpty && !targets.contains(player)) {
    if (keyboard) return null;
    // Toward the nearest target, along its dominant axis, like the swipe.
    int distance(GridPos p) => (p.x - player.x).abs() + (p.y - player.y).abs();
    final target = targets.reduce((a, b) => distance(a) <= distance(b) ? a : b);
    final dx = target.x - player.x;
    final dy = target.y - player.y;
    final dir = dx.abs() > dy.abs()
        ? Offset(dx.sign.toDouble(), 0)
        : Offset(0, dy.sign.toDouble());
    final from = _cellCenter(player);
    final long = line == TutorialLine.moveDrag;
    return (
      kind: GhostKind.swipe,
      from: from,
      to: from + dir * (long ? 52 : 26),
    );
  }
  final card = tutorial.card;
  final hand = battle.hand;
  final i = card == null ? -1 : hand.indexWhere((c) => c.def.id == card.id);
  if (i < 0) return null;
  final at = Offset(
    virtualScreen.width - _handMargin - (hand.length - i - 0.5) * _cardSlot,
    virtualScreen.height - _handMargin - _cardHeight / 2 + 4,
  );
  final reading = tutorial.step == TutorialStep.hold;
  return (
    kind: reading
        ? (keyboard ? GhostKind.hover : GhostKind.hold)
        : GhostKind.tap,
    from: at + const Offset(10, 18),
    to: at,
  );
}

Offset _cellCenter(GridPos cell) => Offset(
  _gridLeft + (cell.x + 0.5) * _cellWidth,
  _gridTop + (cell.y + 0.5) * _cellHeight,
);

/// The hand's layout in battle_hud.dart (`_Hand`): cards 36 px wide with a
/// 1 px gap, 54 px tall, 2 px from the corner.
const double _handMargin = 2;
const double _cardSlot = 37;
const double _cardHeight = 54;

/// A see-through hand acting out [gesture] over and over: a swipe toward
/// the panel to walk to, or a tap (or a long press) on the card to use.
///
/// Its art is [asset]: 16×16 px, a hand pointing up with the fingertip at
/// [hotspot]. Until the file exists, a placeholder is drawn instead.
class TutorialGhost extends StatefulWidget {
  const TutorialGhost({super.key, required this.gesture});

  final GhostGesture? gesture;

  static const asset = 'assets/images/icons/ghost_hand.png';
  static const double size = 32;

  /// The fingertip, in the art's pixels: the point that touches.
  static const hotspot = Offset(6, 1);

  @override
  State<TutorialGhost> createState() => _TutorialGhostState();
}

class _TutorialGhostState extends State<TutorialGhost>
    with SingleTickerProviderStateMixin {
  /// One run of the gesture, pause included.
  static const _period = Duration(milliseconds: 1600);

  late final _controller = AnimationController(vsync: this, duration: _period)
    ..repeat();

  @override
  void didUpdateWidget(TutorialGhost old) {
    super.didUpdateWidget(old);
    // A new gesture starts from its beginning.
    if (widget.gesture != old.gesture) {
      _controller
        ..value = 0
        ..repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gesture = widget.gesture;
    if (gesture == null) return const SizedBox.shrink();
    // "Reduce motion": the hand stands on the gesture's end, pressing.
    if (MediaQuery.of(context).disableAnimations) {
      return _frame(gesture.to, 1, true);
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final (at, opacity, pressed) = _pose(gesture, _controller.value);
        return _frame(at, opacity, pressed);
      },
    );
  }

  /// Where the fingertip is, how visible the hand is and whether it
  /// presses, at [t] (0 to 1) of the loop.
  static (Offset, double, bool) _pose(GhostGesture g, double t) {
    double ramp(double from, double to) =>
        ((t - from) / (to - from)).clamp(0.0, 1.0);
    switch (g.kind) {
      case GhostKind.swipe:
        // Lands, drags, lifts.
        final move = Curves.easeInOut.transform(ramp(0.2, 0.6));
        final opacity = ramp(0, 0.12) * (1 - ramp(0.65, 0.8));
        return (
          Offset.lerp(g.from, g.to, move)!,
          opacity,
          t >= 0.12 && t < 0.65,
        );
      case GhostKind.tap || GhostKind.hold:
        // Comes to the card, presses (briefly, or long for a hold), lifts.
        final release = g.kind == GhostKind.tap ? 0.5 : 0.8;
        final move = Curves.easeOut.transform(ramp(0, 0.3));
        final opacity =
            ramp(0, 0.15) * (1 - ramp(release + 0.1, release + 0.18));
        return (
          Offset.lerp(g.from, g.to, move)!,
          opacity,
          t >= 0.35 && t < release,
        );
      case GhostKind.hover:
        // Comes to the card, rests on it (the card grows), clicks, lifts.
        final move = Curves.easeOut.transform(ramp(0, 0.25));
        final opacity = ramp(0, 0.12) * (1 - ramp(0.82, 0.92));
        return (
          Offset.lerp(g.from, g.to, move)!,
          opacity,
          t >= 0.62 && t < 0.74,
        );
    }
  }

  Widget _frame(Offset at, double opacity, bool pressed) {
    if (opacity <= 0) return const SizedBox.shrink();
    const hotspot = TutorialGhost.hotspot;
    // Pressing: the hand shrinks a little toward the fingertip and a ring
    // marks the touch.
    final size = TutorialGhost.size * (pressed ? 1 : 1.15);
    final scale = size / TutorialGhost.size;
    return Stack(
      children: [
        if (pressed)
          Positioned(
            left: at.dx - 6.5,
            top: at.dy - 6.25,
            width: 16,
            height: 16,
            child: Opacity(
              opacity: opacity,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Pico.lightGray,
                  border: Border.fromBorderSide(
                    BorderSide(color: Pico.white, width: Stroke.focus),
                  ),
                ),
              ),
            ),
          ),
        Positioned(
          left: at.dx - hotspot.dx * scale,
          top: at.dy - hotspot.dy * scale,
          width: size,
          height: size,
          child: Opacity(
            // See-through: the grid shows under it.
            opacity: opacity * 0.85,
            child: Image.asset(
              TutorialGhost.asset,
              width: size,
              height: size,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.none,
              errorBuilder: (_, _, _) =>
                  const CustomPaint(painter: _PlaceholderHand()),
            ),
          ),
        ),
      ],
    );
  }
}

/// Stand-in for the ghost hand's art: a white finger and palm, outlined
/// in black, on the 16×16 grid with the fingertip at (6, 1).
class _PlaceholderHand extends CustomPainter {
  const _PlaceholderHand();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / TutorialGhost.size);
    final fill = Paint()..color = Pico.white;
    final line = Paint()
      ..color = Pico.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const finger = Rect.fromLTWH(5, 1, 3, 7);
    const palm = Rect.fromLTWH(4, 7, 9, 8);
    canvas
      ..drawRect(finger, fill)
      ..drawRect(palm, fill)
      ..drawRect(finger, line)
      ..drawRect(palm, line);
  }

  @override
  bool shouldRepaint(_PlaceholderHand old) => false;
}
