import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/grid.dart';

BattleState _battle([EnemyDef def = Enemies.ruinGolem]) => BattleState(
  playerHp: 1000,
  playerMaxHp: 1000,
  deckCards: [ChipCard(Chips.areaSteal)],
  encounter: Encounter([EnemySpawn(def, const GridPos(4, 0))]),
  random: Random(1),
);

List<Team> _owners(BattleState battle) => [
  for (var x = 0; x < gridColumns; x++) battle.ownerAt(GridPos(x, 1)),
];

void main() {
  test('the Golem da Ruína rage moves the neutral strip toward the player', () {
    final battle = _battle();
    final golem = battle.enemies.single;
    golem.hp = golem.maxHp ~/ 2 - 1;
    battle.tick();
    expect(_owners(battle), [
      Team.player,
      Team.neutral,
      Team.neutral,
      Team.enemy,
      Team.enemy,
      Team.enemy,
    ]);
  });

  test('the player standing in the taken column is pushed back', () {
    final battle = _battle();
    // On the neutral panel right before the enemy side.
    battle.player.pos = const GridPos(3, 1);
    battle.enemyStealArea();
    expect(battle.player.pos, const GridPos(2, 1));
    expect(battle.ownerAt(const GridPos(3, 1)), Team.enemy);
  });

  test('Roubo de Área takes the strip back from the enemy', () {
    final battle = _battle();
    battle.player.pos = const GridPos(0, 1);
    battle.enemyStealArea();
    battle.tick(); // draws the hand
    battle.tick(const PlayerInput(useChip: true));
    expect(_owners(battle).take(4), [
      Team.player,
      Team.player,
      Team.neutral,
      Team.neutral,
    ]);
  });

  test('the Rei da Tribo rage moves the neutral strip too', () {
    final battle = _battle(Enemies.tribeKing);
    final king = battle.enemies.single;
    king.hp = king.maxHp ~/ 2 - 1;
    battle.tick();
    expect(_owners(battle), [
      Team.player,
      Team.neutral,
      Team.neutral,
      Team.enemy,
      Team.enemy,
      Team.enemy,
    ]);
  });
}
