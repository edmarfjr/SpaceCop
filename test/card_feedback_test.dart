import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/grid.dart';

/// A battle whose first hand is [cards], against one far-off enemy.
BattleState _battle(List<ChipDef> cards, {int hp = 100, int seed = 1}) {
  final battle = BattleState(
    playerHp: hp,
    playerMaxHp: 100,
    deckCards: [for (final def in cards) ChipCard(def)],
    encounter: const Encounter([
      EnemySpawn(Enemies.mobileCannon, GridPos(5, 0)),
    ]),
    random: Random(seed),
  );
  battle.tick(); // gauge starts full: draws the hand
  return battle;
}

/// Uses the hand's first [def] (its first card if null) and returns the
/// events of that tick.
List<BattleEventKind> _use(BattleState battle, [ChipDef? def]) {
  final i = def == null ? 0 : battle.hand.indexWhere((card) => card.def == def);
  battle
    ..selectChip(i)
    ..tick(const PlayerInput(useChip: true));
  return [for (final e in battle.events) e.kind];
}

void main() {
  test('Bug fizzles', () {
    expect(_use(_battle([Chips.bug])), contains(BattleEventKind.fizzled));
  });

  test('Seringa de Emergência tells when it heals big', () {
    expect(
      _use(_battle([Chips.emergencySyringe], hp: 10)),
      contains(BattleEventKind.emergency),
    );
    expect(
      _use(_battle([Chips.emergencySyringe])),
      isNot(contains(BattleEventKind.emergency)),
    );
  });

  test('Recarga Tática lights the cards it draws', () {
    // A seed that deals it in the first hand, with cards left to draw.
    final battle = [
      for (var seed = 1; seed < 50; seed++)
        _battle([
          Chips.tacticalReload,
          for (var i = 0; i < 8; i++) Chips.shot,
        ], seed: seed),
    ].firstWhere((b) => b.hand.any((c) => c.def == Chips.tacticalReload));
    final before = {...battle.hand};
    _use(battle, Chips.tacticalReload);
    final drawn = battle.hand.where((c) => !before.contains(c));
    expect(drawn, isNotEmpty);
    expect(drawn.every(battle.freshCards.containsKey), isTrue);
  });

  test('Gerador de Energia makes the gauge glow', () {
    final battle = _battle([Chips.powerGenerator]);
    _use(battle);
    expect(battle.gaugeGlowTicks, greaterThan(0));
  });
}
