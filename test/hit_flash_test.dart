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
    final row = {
      for (final f in seen)
        if (f.y == brute.pos.y) f.x,
    };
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

  test('the Nativo Campeão alternates its vertical and horizontal cuts', () {
    final battle = _battle(Enemies.etChampion);
    final seen = <HitFlash>{};
    final cuts = <FlashKind>[];
    for (var i = 0; i < 20 * ticksPerSecond && cuts.length < 3; i++) {
      battle.tick();
      final fresh = battle.flashes.where(seen.add).toList();
      if (fresh.isEmpty) continue;
      // One cut: the Espada's slash or the Arma de Haste's, swung leftward.
      final cut = fresh.single;
      expect(cut.mirrored, isTrue);
      cuts.add(cut.kind);
    }
    expect(cuts, [FlashKind.slashH, FlashKind.slash, FlashKind.slashH]);
  });

  test('the Drone Laser fires from itself to the panel it locked', () {
    final battle = _battle(Enemies.laserDrone);
    final drone = battle.enemies.single;
    final target = battle.aimPos;
    final hp = battle.player.hp;
    for (var i = 0; i < 6 * ticksPerSecond && battle.zaps.isEmpty; i++) {
      battle.tick();
    }
    final zap = battle.zaps.single;
    expect(zap.style, ZapStyle.redLaser);
    expect(zap.from, drone.pos);
    expect(zap.to, target);
    expect(battle.player.hp, lessThan(hp));
  });

  test('the ET Guerreiro swings the Arma de Haste slash leftward', () {
    final battle = _battle(Enemies.etWarrior);
    final hp = battle.player.hp;
    HitFlash? cut;
    for (var i = 0; i < 10 * ticksPerSecond && cut == null; i++) {
      battle.tick();
      cut = battle.flashes.firstOrNull;
    }
    expect(cut!.kind, FlashKind.slashH);
    expect(cut.mirrored, isTrue);
    expect(battle.flashes, hasLength(1));
    expect(battle.player.hp, lessThan(hp));
  });
}
