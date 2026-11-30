import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/grid.dart';

BattleState _battle(EnemyDef def) => BattleState(
  playerHp: 1000,
  playerMaxHp: 1000,
  deckCards: [ChipCard(Chips.shot)],
  encounter: Encounter([EnemySpawn(def, const GridPos(4, 1))]),
  random: Random(1),
);

void main() {
  test('a Capanga Bruto charge flashes on every panel of the row', () {
    final battle = _battle(Enemies.brute);
    final brute = battle.enemies.single;
    final seen = <GridPos>{};
    for (var i = 0; i < 6 * ticksPerSecond && seen.length < 2; i++) {
      battle.tick();
      seen.addAll(battle.flashes.map((f) => f.pos));
    }
    // Panels ahead of it, not only the one the player stands on.
    final row = {for (final f in seen) if (f.y == brute.pos.y) f.x};
    expect(row.length, greaterThan(1));
  });

  test('an enemy shot flashes level with the shot', () {
    final battle = _battle(Enemies.gruntGun);
    for (var i = 0; i < 10 * ticksPerSecond; i++) {
      battle.tick();
      if (battle.projectiles.isNotEmpty) break;
    }
    final shot = battle.projectiles.single;
    expect(shot.shooter, same(battle.enemies.single));
    while (battle.flashes.isEmpty) {
      battle.tick();
    }
    final flash = battle.flashes.single;
    expect(flash.height, FlashHeight.shot);
    expect(flash.shot, same(shot));
  });
}
