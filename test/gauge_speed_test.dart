import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/grid.dart';

/// Plays [copies] Geradores de Energia (one per hand if energy is short),
/// then returns the ticks a whole gauge takes to fill.
(int bonus, int ticks) _fillTime(int copies) {
  final battle = BattleState(
    playerHp: 99999,
    playerMaxHp: 99999,
    deckCards: [
      for (var i = 0; i < copies; i++) ChipCard(Chips.powerGenerator),
      for (var i = 0; i < 10; i++) ChipCard(Chips.shot),
    ],
    encounter: const Encounter([
      EnemySpawn(Enemies.mobileCannon, GridPos(5, 0)),
    ]),
    random: Random(1),
  );
  battle.tick();
  var played = 0;
  for (var guard = 0; played < copies && guard < 20000; guard++) {
    final i = battle.hand.indexWhere((c) => c.def == Chips.powerGenerator);
    if (i >= 0 &&
        battle.energy >= battle.costOf(battle.hand[i]) &&
        battle.player.attackCooldown == 0) {
      final before = battle.gaugeSpeedBonus;
      battle
        ..selectChip(i)
        ..tick(const PlayerInput(useChip: true));
      if (battle.gaugeSpeedBonus > before) played++;
    } else {
      battle.tick();
    }
  }
  expect(played, copies);
  // Wait for a new hand, then time until the next one.
  bool newHand() =>
      battle.events.any((e) => e.kind == BattleEventKind.newHand);
  for (var g = 0; g < 2000; g++) {
    battle.tick();
    if (newHand()) break;
  }
  var ticks = 0;
  do {
    battle.tick();
    ticks++;
  } while (!newHand() && ticks < 2000);
  expect(battle.phase, BattlePhase.fighting);
  return (battle.gaugeSpeedBonus, ticks);
}

void main() {
  test('Gerador de Energia stacks with every copy', () {
    final none = _fillTime(0);
    final one = _fillTime(1);
    final two = _fillTime(2);
    final three = _fillTime(3);
    expect(one.$1, 20);
    expect(two.$1, 44);
    expect(three.$1, 73);
    expect(one.$2, lessThan(none.$2));
    expect(two.$2, lessThan(one.$2));
    expect(three.$2, lessThan(two.$2));
    // ignore: avoid_print
    print('fill ticks: ${none.$2} / ${one.$2} / ${two.$2} / ${three.$2}');
  });
}
