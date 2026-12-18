import '../../l10n/l10n.dart';
import '../grid.dart';
import 'enemies.dart';

/// Where an enemy shows up, which sets how many fights unlock its entry.
enum FoeTier {
  common,
  elite,
  boss;

  /// Name shown in game.
  String get label => switch (this) {
    FoeTier.common => tr.bestiaryTierCommon,
    FoeTier.elite => tr.bestiaryTierElite,
    FoeTier.boss => tr.bestiaryTierBoss,
  };

  /// Fights against the enemy that unlock its entry in the Compêndio.
  int get unlockFights => this == FoeTier.boss ? 1 : 5;
}

/// One enemy's entry in the Compêndio.
class FoeEntry {
  const FoeEntry(this.id, this.def, this.act, this.tier);

  /// Saved key: stays the same if the enemy is renamed.
  final String id;
  final EnemyDef def;

  /// The mission it fights in.
  final int act;
  final FoeTier tier;

  /// How it fights.
  String get description => switch (id) {
    'gruntGun' => tr.bestiaryGruntGunDesc,
    'gruntDuck' => tr.bestiaryGruntDuckDesc,
    'gruntMelee' => tr.bestiaryGruntMeleeDesc,
    'gruntGrenade' => tr.bestiaryGruntGrenadeDesc,
    'gruntArtillery' => tr.bestiaryGruntArtilleryDesc,
    'sentry' => tr.bestiarySentryDesc,
    'rooster' => tr.bestiaryRoosterDesc,
    'brute' => tr.bestiaryBruteDesc,
    'digger' => tr.bestiaryDiggerDesc,
    'prism' => tr.bestiaryPrismDesc,
    'lavaGuard' => tr.bestiaryLavaGuardDesc,
    'twoHead' => tr.bestiaryTwoHeadDesc,
    'tank' => tr.bestiaryTankDesc,
    'colonel' => tr.bestiaryColonelDesc,
    'argos' => tr.bestiaryArgosDesc,
    'etWarrior' => tr.bestiaryEtWarriorDesc,
    'etGunner' => tr.bestiaryEtGunnerDesc,
    'etTrap' => tr.bestiaryEtTrapDesc,
    'etShaman' => tr.bestiaryEtShamanDesc,
    'etShieldBearer' => tr.bestiaryEtShieldBearerDesc,
    'etHealer' => tr.bestiaryEtHealerDesc,
    'sentinel' => tr.bestiarySentinelDesc,
    'scarab' => tr.bestiaryScarabDesc,
    'leaper' => tr.bestiaryLeaperDesc,
    'laserDrone' => tr.bestiaryLaserDroneDesc,
    'etRider' => tr.bestiaryEtRiderDesc,
    'ruinGolem' => tr.bestiaryRuinGolemDesc,
    'etChampion' => tr.bestiaryEtChampionDesc,
    'priestess' => tr.bestiaryPriestessDesc,
   // 'portal' => tr.bestiaryPortalDesc,
    'tribeKing' => tr.bestiaryTribeKingDesc,
    'highPriest' => tr.bestiaryHighPriestDesc,
    'serpent' => tr.bestiarySerpentDesc,
    'shadowGun' => tr.bestiaryShadowGunDesc,
    'shadowFly' => tr.bestiaryShadowFlyDesc,
    'shadowJumper' => tr.bestiaryShadowJumperDesc,
    'shadowNest' => tr.bestiaryShadowNestDesc,
    'predator' => tr.bestiaryPredatorDesc,
    'stalker' => tr.bestiaryStalkerDesc,
    'voidEye' => tr.bestiaryVoidEyeDesc,
    _ => '',
  };
}

/// Every enemy fought in a run (summons and unused ones left out), by
/// mission and tier.
abstract final class Bestiary {
  static const all = [
    // Missão 1.
    FoeEntry('gruntGun', Enemies.gruntGun, 1, FoeTier.common),
    FoeEntry('gruntDuck', Enemies.gruntDuck, 1, FoeTier.common),
    FoeEntry('gruntMelee', Enemies.gruntMelee, 1, FoeTier.common),
    FoeEntry('gruntGrenade', Enemies.gruntGrenade, 1, FoeTier.common),
    FoeEntry('gruntArtillery', Enemies.gruntArtillery, 1, FoeTier.common),
    FoeEntry('sentry', Enemies.sentry, 1, FoeTier.common),
    FoeEntry('rooster', Enemies.rooster, 1, FoeTier.common),
    FoeEntry('brute', Enemies.brute, 1, FoeTier.elite),
    FoeEntry('digger', Enemies.digger, 1, FoeTier.elite),
    FoeEntry('prism', Enemies.prism, 1, FoeTier.elite),
    FoeEntry('lavaGuard', Enemies.lavaGuard, 1, FoeTier.elite),
    FoeEntry('twoHead', Enemies.twoHead, 1, FoeTier.elite),
    FoeEntry('tank', Enemies.tank, 1, FoeTier.boss),
    FoeEntry('colonel', Enemies.colonel, 1, FoeTier.boss),
    FoeEntry('argos', Enemies.argos, 1, FoeTier.boss),
    // Missão 2.
    FoeEntry('etWarrior', Enemies.etWarrior, 2, FoeTier.common),
    FoeEntry('etGunner', Enemies.etGunner, 2, FoeTier.common),
    FoeEntry('etTrap', Enemies.etTrap, 2, FoeTier.common),
    FoeEntry('etShaman', Enemies.etShaman, 2, FoeTier.common),
    FoeEntry('etShieldBearer', Enemies.etShieldBearer, 2, FoeTier.common),
    FoeEntry('etHealer', Enemies.etHealer, 2, FoeTier.common),
    FoeEntry('sentinel', Enemies.sentinel, 2, FoeTier.common),
    FoeEntry('scarab', Enemies.scarab, 2, FoeTier.common),
    FoeEntry('leaper', Enemies.leaper, 2, FoeTier.common),
    FoeEntry('laserDrone', Enemies.laserDrone, 2, FoeTier.common),
    FoeEntry('etRider', Enemies.etRider, 2, FoeTier.elite),
    FoeEntry('ruinGolem', Enemies.ruinGolem, 2, FoeTier.elite),
    FoeEntry('priestess', Enemies.priestess, 2, FoeTier.elite),
  //  FoeEntry('portal', Enemies.portal, 2, FoeTier.elite),
    FoeEntry('etChampion', Enemies.etChampion, 2, FoeTier.elite),
    FoeEntry('tribeKing', Enemies.tribeKing, 2, FoeTier.boss),
    FoeEntry('highPriest', Enemies.highPriest, 2, FoeTier.boss),
    FoeEntry('serpent', Enemies.serpent, 2, FoeTier.boss),
    // Missão 3.
    FoeEntry('shadowGun', Enemies.shadowGun, 3, FoeTier.common),
    FoeEntry('shadowFly', Enemies.shadowFly, 3, FoeTier.common),
    FoeEntry('shadowJumper', Enemies.shadowJumper, 3, FoeTier.common),
    FoeEntry('shadowNest', Enemies.shadowNest, 3, FoeTier.common),
    FoeEntry('predator', Enemies.predator, 3, FoeTier.elite),
    FoeEntry('stalker', Enemies.stalker, 3, FoeTier.elite),
    FoeEntry('voidEye', Enemies.voidEye, 3, FoeTier.boss),
  ];

  /// [def]'s entry, or null if it has none (summons, unused enemies).
  static FoeEntry? of(EnemyDef def) {
    for (final entry in all) {
      if (identical(entry.def, def)) return entry;
    }
    return null;
  }
}

/// The Arena, the menu's combat test: fights picked by hand from the
/// [Bestiary].
abstract final class Arena {
  /// Enemies one fight may have; a boss fights alone.
  static const maxFoes = 3;

  /// Cells tried for each enemy, in order: the enemy side first, from its
  /// middle row, then the neutral column next to it.
  static const _cells = [
    GridPos(4, 1),
    GridPos(5, 0),
    GridPos(5, 2),
    GridPos(4, 0),
    GridPos(4, 2),
    GridPos(5, 1),
    GridPos(3, 1),
    GridPos(3, 0),
    GridPos(3, 2),
  ];

  /// The fight against [foes], or null if it can't be fought: none, too
  /// many, a boss with company, or no room on the grid for all of them.
  /// A boss brings its own fight (the Coronel's guards included).
  static Encounter? encounter(List<FoeEntry> foes) {
    if (foes.isEmpty || foes.length > maxFoes) return null;
    if (foes.any((f) => f.tier == FoeTier.boss)) {
      if (foes.length > 1) return null;
      final boss = foes.single;
      for (final fight in Encounters.bossesOf(boss.act)) {
        if (identical(fight.spawns.first.def, boss.def)) return fight;
      }
      return null;
    }
    final taken = <GridPos>{};
    final spawns = <EnemySpawn>[];
    for (final foe in foes) {
      final def = foe.def;
      final minX = Encounters.minColumn(def);
      // The neutral column (last in [_cells]) only for enemies that may
      // walk out of the back line.
      final cells = [
        for (final cell in _cells)
          if (cell.x >= minX ||
              (minX == enemyColumn0 && cell.x == enemyColumn0 - 1))
            cell,
      ];
      GridPos? spot;
      for (final cell in cells) {
        final covers = [for (final part in def.footprint) cell + part];
        if (covers.every((c) => c.inBounds && !taken.contains(c))) {
          spot = cell;
          taken.addAll(covers);
          break;
        }
      }
      if (spot == null) return null;
      spawns.add(EnemySpawn(def, spot));
    }
    return Encounter(spawns);
  }

  /// The mission whose arena the fight against [foes] is drawn in: the
  /// latest one among them.
  static int act(List<FoeEntry> foes) =>
      foes.fold(1, (act, f) => f.act > act ? f.act : act);
}
