import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/battle/enemy_behaviors.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/grid.dart';

void main() {
  test(
    'a Capanga Corpo-a-Corpo walks back to the first panel it may stand on',
    () {
      final battle = BattleState(
        playerHp: 1000,
        playerMaxHp: 1000,
        deckCards: [ChipCard(Chips.shot)],
        encounter: Encounter([
          EnemySpawn(Enemies.gruntMelee, const GridPos(5, 1)),
        ]),
        random: Random(1),
      );
      // At the back, so the slash is thrown from a panel of the player's side.
      battle.player.pos = const GridPos(0, 1);
      final grunt = battle.enemies.single;
      final home = grunt.pos;
      // Its own side or a neutral panel.
      bool onOwnSide() => canStand(Team.enemy, battle.ownerAt(grunt.pos));

      // Out on the player's side, after the slash.
      var i = 0;
      for (; i < 10 * ticksPerSecond && onOwnSide(); i++) {
        battle.tick();
      }
      expect(onOwnSide(), isFalse);

      // Walks back one panel at a time, never teleporting.
      var last = grunt.pos;
      for (; i < 20 * ticksPerSecond && !onOwnSide(); i++) {
        battle.tick();
        final moved =
            (grunt.pos.x - last.x).abs() + (grunt.pos.y - last.y).abs();
        expect(moved, lessThanOrEqualTo(1));
        last = grunt.pos;
      }
      expect(onOwnSide(), isTrue);

      // Stops on the first such panel, not where it came from.
      expect(battle.ownerAt(grunt.pos + const GridPos(-1, 0)), Team.player);
      expect(grunt.pos, isNot(home));
    },
  );

  test(
    'a Capanga Corpo-a-Corpo holds its attack frame half a second after its slash',
    () {
      final battle = BattleState(
        playerHp: 1000,
        playerMaxHp: 1000,
        deckCards: [ChipCard(Chips.shot)],
        encounter: Encounter([
          EnemySpawn(Enemies.gruntMelee, const GridPos(5, 1)),
        ]),
        random: Random(1),
      );
      battle.player.pos = const GridPos(0, 1);
      final grunt = battle.enemies.single;
      final hp = battle.player.hp;
      var i = 0;
      for (; i < 10 * ticksPerSecond && battle.player.hp == hp; i++) {
        battle.tick();
      }
      expect(battle.player.hp, lessThan(hp));
      final spot = grunt.pos;
      // Shown attacking while it stands there, and only walks back after.
      var framed = 0;
      for (; i < 15 * ticksPerSecond && grunt.pos == spot; i++) {
        if (grunt.attackFrame) framed++;
        battle.tick();
      }
      expect(grunt.pos, isNot(spot));
      expect(grunt.attackFrame, isFalse);
      expect(
        framed,
        greaterThanOrEqualTo(
          attackPoseTicks + GruntMeleeBehavior.holdTicks - 1,
        ),
      );
    },
  );
}
