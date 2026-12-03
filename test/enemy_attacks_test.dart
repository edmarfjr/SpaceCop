import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/bestiary.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/battle/enemy_behaviors.dart';

void main() {
  /// Hurt the player only through what they summon or heal.
  const passive = {'etShaman', 'etHealer', 'portal', 'shadowNest'};

  test('every enemy of the Compêndio lists its attacks', () {
    for (final entry in Bestiary.all) {
      final attacks = entry.def.attacks;
      if (passive.contains(entry.id)) {
        expect(attacks, isEmpty, reason: entry.id);
        continue;
      }
      expect(attacks, isNotEmpty, reason: entry.id);
      for (final attack in attacks) {
        expect(attack.damage, greaterThan(0), reason: entry.id);
      }
    }
  });

  test('shots take the damage of their EnemyDef', () {
    final shot = Enemies.gruntDuck.attacks.single;
    expect(shot.kind, AttackKind.shot);
    expect(shot.damage, Enemies.gruntDuck.shotDamage);
  });

  test('the charge follows the TankBehavior it was given', () {
    expect(Enemies.rooster.attacks.map((a) => a.kind), [AttackKind.charge]);
    expect(Enemies.rooster.attacks.single.damage, 15);
    expect(Enemies.tank.attacks.map((a) => a.kind), [
      AttackKind.shot,
      AttackKind.missile,
      AttackKind.charge,
    ]);
  });
}
