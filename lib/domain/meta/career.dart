import '../../l10n/l10n.dart';
import '../chips/battle_chip.dart';
import '../chips/chip_library.dart';
import '../run/relics.dart';
import 'threat.dart';
import '../run/run_state.dart';

/// XP for each floor of the map reached.
const int xpPerFloor = 5;

/// XP for each battle won, elites and bosses included.
const int xpPerBattle = 3;

/// Extra XP for each elite and each boss defeated.
const int xpPerElite = 12;
const int xpPerBoss = 40;

/// Extra XP for finishing the mission.
const int xpVictory = 60;

/// One rank of the policewoman's career: reached at [xp] (total, across
/// runs), it adds its pack of [cards] and [relics] to the pools runs draw
/// from. Cards and relics in no pack are open from the start.
class RankDef {
  const RankDef({
    required this.id,
    required this.xp,
    this.cards = const [],
    this.relics = const [],
  });

  /// Not shown: picks the rank's name.
  final String id;
  final int xp;
  final List<ChipDef> cards;
  final List<RelicDef> relics;

  String get name => rankName(id);
}

/// The XP a finished run gives, part by part.
class RunXp {
  const RunXp({
    required this.floors,
    required this.battles,
    required this.elites,
    required this.bosses,
    required this.won,
    this.threat = 0,
  });

  factory RunXp.of(RunState run, {required bool won}) => RunXp(
    floors: run.floorsReached,
    battles: run.battlesWon,
    elites: run.elitesDefeated,
    bosses: run.bossesDefeated,
    won: won,
    threat: run.threat,
  );

  final int floors;
  final int battles;
  final int elites;
  final int bosses;
  final bool won;

  /// The run's Nível de Ameaça, which raises the whole.
  final int threat;

  int get total =>
      ((floors * xpPerFloor +
                  battles * xpPerBattle +
                  elites * xpPerElite +
                  bosses * xpPerBoss +
                  (won ? xpVictory : 0)) *
              Threat.xpScale(threat))
          .round();
}

/// The ranks and what each one unlocks. Unlocking only widens the pools:
/// nothing gets stronger, so a run is balanced the same for everyone.
abstract final class Career {
  static const ranks = [
    RankDef(id: 'recruit', xp: 0),
    RankDef(
      id: 'corporal',
      xp: 80,
      cards: [
        Chips.ricochet,
        Chips.executionShot,
        Chips.stackingRound,
        Chips.tranqDart,
      ],
      relics: [Relics.piercingAmmo, Relics.extendedMag],
    ),
    RankDef(
      id: 'sergeant',
      xp: 180,
      cards: [
        Chips.homingRocket,
        Chips.detonator,
        Chips.fissureBomb,
        Chips.cryoGrenade,
      ],
      relics: [Relics.doubleCharge, Relics.shortFuse],
    ),
    RankDef(
      id: 'warrantOfficer',
      xp: 300,
      cards: [
        Chips.thermalBlade,
        Chips.parry,
        Chips.polearm,
        Chips.seismicHammer,
      ],
      relics: [Relics.servoArm, Relics.monoBlade],
    ),
    RankDef(
      id: 'lieutenant',
      xp: 450,
      cards: [
        Chips.fireTurret,
        Chips.teslaCoil,
        Chips.mine,
        Chips.hologram,
        Chips.repairPlatform,
      ],
      relics: [Relics.engineeringKit, Relics.armorPlate],
    ),
    RankDef(
      id: 'captain',
      xp: 650,
      cards: [
        Chips.fusionLaser,
        Chips.resonance,
        Chips.quantumAnchor,
        Chips.networkSurge,
        Chips.emp,
      ],
      relics: [Relics.capacitor, Relics.chainTrigger],
    ),
    RankDef(
      id: 'major',
      xp: 900,
      cards: [
        Chips.stunGrenade,
        Chips.tractorBeam,
        Chips.neuralVine,
        Chips.jammer,
      ],
      relics: [Relics.humidifier, Relics.extraFuel, Relics.elementalAmp],
    ),
    RankDef(
      id: 'colonel',
      xp: 1200,
      cards: [
        Chips.medicDrone,
        Chips.repairKit,
        Chips.stabilizer,
        Chips.emergencySyringe,
        Chips.reserveBattery,
      ],
      relics: [Relics.symbiote, Relics.tacticalPack],
    ),
    RankDef(
      id: 'inspector',
      xp: 1550,
      cards: [
        Chips.combatScan,
        Chips.assistedAim,
        Chips.retreatOrder,
        Chips.overcharge,
        Chips.adrenaline,
      ],
      relics: [Relics.sortedFolder, Relics.doubleTrigger],
    ),
    RankDef(
      id: 'commissioner',
      xp: 1950,
      cards: [Chips.vampireBlade, Chips.gravityGrenade, Chips.turret],
      relics: [Relics.phoenixCore, Relics.escortDrone],
    ),
    RankDef(
      id: 'superintendent',
      xp: 2400,
      cards: [
        Chips.sweepLaser,
        Chips.minefield,
        Chips.domeGenerator,
        Chips.chargePad,
      ],
      relics: [Relics.absorbPlate, Relics.reactiveSpikes, Relics.luckyChip],
    ),
    RankDef(
      id: 'commander',
      xp: 2900,
      cards: [
        Chips.wildcard,
        Chips.patternReading,
        Chips.recycleCapsule,
        Chips.nanobots,
        Chips.specialAmmo,
        Chips.overclock,
      ],
      relics: [
        Relics.dataForge,
        Relics.quantumCloner,
        Relics.jumpPack,
        Relics.thermalInsulator,
      ],
    ),
  ];

  /// Index into [ranks] of the rank reached with [xp].
  static int rankIndex(int xp) =>
      ranks.lastIndexWhere((rank) => xp >= rank.xp).clamp(0, ranks.length - 1);

  static RankDef rankOf(int xp) => ranks[rankIndex(xp)];

  /// The rank after the one reached with [xp]; null at the last.
  static RankDef? nextRank(int xp) {
    final i = rankIndex(xp) + 1;
    return i < ranks.length ? ranks[i] : null;
  }

  /// Ranks above the one reached with [xp].
  static Iterable<RankDef> _lockedRanks(int xp) =>
      ranks.skip(rankIndex(xp) + 1);

  /// Ids of the cards still locked with [xp].
  static Set<String> lockedCards(int xp) => {
    for (final rank in _lockedRanks(xp))
      for (final card in rank.cards) card.id,
  };

  /// Ids of the relics still locked with [xp].
  static Set<String> lockedRelics(int xp) => {
    for (final rank in _lockedRanks(xp))
      for (final relic in rank.relics) relic.id,
  };

  /// The rank whose pack holds the card [id]; null if it starts open.
  static RankDef? rankOfCard(String id) =>
      ranks.where((r) => r.cards.any((c) => c.id == id)).firstOrNull;

  /// The rank whose pack holds the relic [id]; null if it starts open.
  static RankDef? rankOfRelic(String id) =>
      ranks.where((r) => r.relics.any((c) => c.id == id)).firstOrNull;
}

/// The name of the rank saved as [id], in the current language.
String rankName(String id) => switch (id) {
  'recruit' => tr.rankRecruit,
  'corporal' => tr.rankCorporal,
  'sergeant' => tr.rankSergeant,
  'warrantOfficer' => tr.rankWarrantOfficer,
  'lieutenant' => tr.rankLieutenant,
  'captain' => tr.rankCaptain,
  'major' => tr.rankMajor,
  'colonel' => tr.rankColonel,
  'inspector' => tr.rankInspector,
  'commissioner' => tr.rankCommissioner,
  'superintendent' => tr.rankSuperintendent,
  'commander' => tr.rankCommander,
  _ => id,
};
