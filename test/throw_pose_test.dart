import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/grid.dart';

void main() {
  test('the Golem da Ruína takes its attack pose as it throws', () {
    final battle = BattleState(
      playerHp: 1000,
      playerMaxHp: 1000,
      deckCards: [ChipCard(Chips.shot)],
      encounter: Encounter([
        EnemySpawn(Enemies.ruinGolem, const GridPos(4, 0)),
      ]),
      random: Random(1),
    );
    final golem = battle.enemies.single;
    for (var i = 0; i < 10 * ticksPerSecond && battle.lobs.isEmpty; i++) {
      battle.tick();
    }
    // The throw: the lob just left.
    expect(battle.lobs, isNotEmpty);
    expect(golem.attackFrame, isTrue);

    // The landing: the pose is long over.
    while (battle.lobs.isNotEmpty) {
      battle.tick();
    }
    expect(golem.attackFrame, isFalse);
  });
}
