import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/combat_tutorial.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/grid.dart';
import 'package:starcop/ui/overlays/tutorial_hud.dart';

/// Plays the tutorial like a player who follows every line.
class _Player {
  _Player(int seed)
    : battle = BattleState(
        playerHp: 100,
        playerMaxHp: 100,
        deckCards: Chips.starterDecks
            .firstWhere((d) => d.id == 'standard')
            .build(),
        encounter: CombatTutorial.encounter,
        random: Random(seed),
        pauseOnNewHand: true,
      ) {
    tutorial = CombatTutorial(battle);
  }

  final BattleState battle;
  late final CombatTutorial tutorial;
  final lines = <TutorialLine>[];

  void tick([PlayerInput input = PlayerInput.none]) {
    battle.tick(input);
    tutorial.afterTick();
    final line = tutorial.line;
    if (line != null && (lines.isEmpty || lines.last != line)) lines.add(line);
  }

  void waitFor(bool Function() done, {int max = 30 * ticksPerSecond}) {
    for (var i = 0; i < max && !done(); i++) {
      tick();
    }
    expect(
      done(),
      isTrue,
      reason: 'stuck on ${tutorial.step} ${tutorial.line}',
    );
  }

  void walkTo(GridPos to) {
    for (var i = 0; i < 200 && battle.player.pos != to; i++) {
      final from = battle.player.pos;
      final dx = (to.x - from.x).sign;
      tick(PlayerInput(dx: dx, dy: dx == 0 ? (to.y - from.y).sign : 0));
    }
    expect(battle.player.pos, to);
  }

  void play(ChipDef def) {
    for (var i = 0; i < 60; i++) {
      final index = battle.hand.indexWhere((c) => c.def.id == def.id);
      if (index < 0) return;
      battle.selectChip(index);
      tick(const PlayerInput(useChip: true));
    }
    fail('${def.id} never played');
  }

  GridPos get enemy => battle.enemies.first.pos;
}

void main() {
  test('the tutorial runs lesson by lesson into the free fight', () {
    final p = _Player(3);
    final t = p.tutorial;
    p.tick();
    expect(t.step, TutorialStep.move);
    expect(p.battle.hand, isEmpty);

    // Movement: two panels.
    p.walkTo(const GridPos(1, 0));
    p.walkTo(const GridPos(0, 2));
    p.waitFor(() => t.step == TutorialStep.aim);

    // Aim: line up and shoot.
    expect(p.battle.enemies.single.pos.y, 0);
    p.walkTo(GridPos(0, p.enemy.y));
    p.play(Chips.shot);
    p.waitFor(() => t.step == TutorialStep.hold);

    p.play(Chips.cannon);
    p.waitFor(() => t.step == TutorialStep.energy);

    // Energy: two Tiros Mirados leave 1, short of the Granada.
    p.play(Chips.cannon);
    p.play(Chips.cannon);
    p.waitFor(() => t.step == TutorialStep.dodge);
    expect(p.lines, contains(TutorialLine.energyLeft));

    // Dodge: step out of every warned row.
    for (
      var i = 0;
      i < 60 * ticksPerSecond && t.step == TutorialStep.dodge;
      i++
    ) {
      final pos = p.battle.player.pos;
      final warned = p.battle.telegraphs.any((w) => w.pos.y == pos.y);
      p.tick(
        warned || p.battle.waitingForPlayer
            ? PlayerInput(dy: pos.y == 0 ? 1 : -1)
            : PlayerInput.none,
      );
    }
    p.waitFor(() => t.step == TutorialStep.turn);
    expect(p.battle.enemies.single.isDead, isFalse);

    // Turn: the gauge fills, the new hand freezes, a move resumes.
    p.waitFor(() => p.battle.waitingForPlayer && p.battle.hand.length == 5);
    p.tick(PlayerInput(dy: p.battle.player.pos.y == 0 ? 1 : -1));
    p.waitFor(() => t.step == TutorialStep.chain);

    // Chain of three Projéteis.
    p.play(Chips.shot);
    p.play(Chips.cannon);
    p.play(Chips.shotgun);
    p.waitFor(() => t.step == TutorialStep.combo);
    expect(p.lines, contains(TutorialLine.chainDone));

    // Combo: Gancho in its row, then the Bastão in front of it.
    p.walkTo(GridPos(0, p.enemy.y));
    p.play(Chips.hook);
    p.waitFor(() => t.line == TutorialLine.baton);
    p.walkTo(t.targets.single);
    p.play(Chips.baton);
    p.waitFor(() => t.finished);

    expect(p.battle.enemies, hasLength(2));
    expect(p.battle.enemiesActive && p.battle.enemiesMortal, isTrue);
    expect(p.battle.gaugeRunning, isTrue);
    expect(p.battle.player.isDead, isFalse);
  });

  test('a missed shot deals the cards again', () {
    final p = _Player(5);
    final t = p.tutorial;
    p.walkTo(const GridPos(1, 0));
    p.walkTo(const GridPos(0, 2));
    p.waitFor(() => t.step == TutorialStep.aim);
    // Row 2, the enemy is in row 0.
    p.play(Chips.shot);
    p.waitFor(() => t.line == TutorialLine.aimMiss);
    expect(p.battle.hand.map((c) => c.def.id), contains(Chips.shot.id));
    expect(t.step, TutorialStep.aim);
  });

  test('skipping turns the battle into a normal one', () {
    final p = _Player(7);
    p.tick();
    p.tutorial.skip();
    expect(p.tutorial.finished, isTrue);
    expect(p.battle.enemiesMortal, isTrue);
    p.tick();
    expect(p.battle.hand, hasLength(5));
  });

  test('the ghost hand swipes toward the panel, then taps the card', () {
    final p = _Player(9);
    final t = p.tutorial;
    p.tick();
    GhostGesture? ghost({bool keyboard = false}) =>
        ghostGesture(t, p.battle, keyboard: keyboard, holding: false);

    // Player on (1, 1), first target (1, 0): a swipe up.
    final swipe = ghost()!;
    expect(swipe.kind, GhostKind.swipe);
    expect(swipe.to.dy, lessThan(swipe.from.dy));
    expect(swipe.to.dx, swipe.from.dx);
    // With the keyboard, walking is the keys' job: no swipe.
    expect(ghost(keyboard: true), isNull);

    p.walkTo(const GridPos(1, 0));
    p.walkTo(const GridPos(0, 2));
    p.waitFor(() => t.step == TutorialStep.aim);
    // Out of the enemy's row: walk first.
    expect(ghost()!.kind, GhostKind.swipe);
    p.walkTo(GridPos(0, p.enemy.y));
    final tap = ghost()!;
    expect(tap.kind, GhostKind.tap);
    // On the Tiro Rápido, the first of two cards at the bottom right.
    expect(tap.to.dx, closeTo(384 - 2 - 1.5 * 37, 0.01));
    expect(ghostGesture(t, p.battle, keyboard: false, holding: true), isNull);
    // The mouse plays cards too: the same click.
    expect(ghost(keyboard: true)!.kind, GhostKind.tap);

    p.play(Chips.shot);
    p.waitFor(() => t.step == TutorialStep.hold);
    expect(ghost()!.kind, GhostKind.hold);
    expect(ghost(keyboard: true)!.kind, GhostKind.hover);
  });
}
