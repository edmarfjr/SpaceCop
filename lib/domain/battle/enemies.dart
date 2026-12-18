import 'dart:math';

import '../../l10n/l10n.dart';
import '../element.dart';
import '../grid.dart';
import 'enemy_behaviors.dart';

/// What an enemy is made of, which sets how much each card family hurts it
/// (see `BattleState.damage`).
enum EnemyKind {
  /// Armored: Projétil does half, Energia double.
  machine,

  /// Flesh: Projétil does +50%, Energia half.
  organic,

  /// Phased out of normal matter: Projétil and Corpo-a-corpo pass through
  /// it and Explosivo does half, except while it attacks or for a moment
  /// after an Explosivo hit.
  ethereal;

  /// Name shown in game.
  String get label => switch (this) {
    EnemyKind.machine => tr.enemyKindMachine,
    EnemyKind.organic => tr.enemyKindOrganic,
    EnemyKind.ethereal => tr.enemyKindEthereal,
  };
}

/// Enemy stats. Timings are in simulation ticks (30 per second).
class EnemyDef {
  const EnemyDef({
    required this.nameId,
    required this.hp,
    this.moveTicks = 30,
    this.attackTicks = 60,
    this.shotDamage = 0,
    this.shotStepTicks = 20,
    this.element = Element.neutral,
    this.kind = EnemyKind.organic,
    this.behavior = const MobileCannonBehavior(),
    this.footprint = const [GridPos(0, 0)],
    this.pushable = true,
    this.summon = false,
    this.part = false,
    this.frontShield = false,
    this.prism = false,
    this.lavaImmune = false,
  });

  /// Which name it shows; see [name].
  final EnemyName nameId;

  /// Name shown in game.
  String get name => nameId.text;
  final int hp;

  /// Pause after each step.
  final int moveTicks;

  /// Length of the attack animation; the shot fires at the midpoint.
  final int attackTicks;
  final int shotDamage;

  /// Ticks the enemy shot waits on each cell (lower = faster).
  final int shotStepTicks;
  final Element element;
  final EnemyKind kind;

  /// The AI. Stateless; per-unit state lives on the `EnemyFighter`.
  final EnemyBehavior behavior;

  /// Its attacks and their base damage, for the Compêndio.
  List<EnemyAttack> get attacks => behavior.attacks(this);

  /// Cells occupied, relative to the unit's position.
  final List<GridPos> footprint;
  final bool pushable;

  /// Spawned by another enemy; doesn't count toward winning the battle.
  final bool summon;

  /// A piece of another enemy (the Serpente's segments): left out of the
  /// HUD's list.
  final bool part;

  /// Blocks straight projectile hits on its front (Brute).
  final bool frontShield;

  /// Reflects straight projectiles unless lined up with its partner (Dupla
  /// Prisma).
  final bool prism;

  /// Lava panels don't burn it, like a Fire unit (Capanga de Duas Cabeças,
  /// which sets its own lava and walks on it).
  final bool lavaImmune;
}

class EnemySpawn {
  const EnemySpawn(this.def, this.pos);

  final EnemyDef def;
  final GridPos pos;
}

class Encounter {
  const Encounter(this.spawns);

  final List<EnemySpawn> spawns;
}

abstract final class Enemies {
  /// The cart's only enemy: `'10,15,12,10,30,60,30'` -> move 30, attack 60,
  /// hp 30. Shot damage 5 is the cart's `m_atq` default.
  static const mobileCannon = EnemyDef(
    nameId: EnemyName.mobileCannon,
    kind: EnemyKind.machine,
    hp: 30,
    moveTicks: 30,
    attackTicks: 60,
    shotDamage: 5,
  );

  static const root = EnemyDef(
    nameId: EnemyName.root,
    hp: 40,
    element: Element.wood,
    pushable: false,
    behavior: RootBehavior(),
  );

  static const bubbler = EnemyDef(
    nameId: EnemyName.bubbler,
    hp: 35,
    element: Element.aqua,
    behavior: BubblerBehavior(),
  );

  static const cannon = EnemyDef(
    nameId: EnemyName.cannon,
    kind: EnemyKind.machine,
    hp: 50,
    pushable: false,
    behavior: CannonBehavior(),
  );

  static const brute = EnemyDef(
    nameId: EnemyName.brute,
    hp: 80,
    moveTicks: 20,
    frontShield: true,
    behavior: BruteBehavior(),
  );

  static const digger = EnemyDef(
    nameId: EnemyName.digger,
    hp: 70,
    element: Element.wood,
    behavior: DiggerBehavior(),
  );

  static const prism = EnemyDef(
    nameId: EnemyName.prism,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 12,
    prism: true,
    behavior: PrismBehavior(),
  );

  static const lavaGuard = EnemyDef(
    nameId: EnemyName.lavaGuard,
    kind: EnemyKind.machine,
    hp: 90,
    element: Element.fire,
    behavior: LavaGuardBehavior(),
  );

  static const colossus = EnemyDef(
    nameId: EnemyName.colossus,
    kind: EnemyKind.machine,
    hp: 300,
    footprint: [GridPos(0, 0), GridPos(0, 1)],
    pushable: false,
    behavior: ColossusBehavior(),
  );

  /// The Colossus's weak point; damage to it goes to the body, doubled.
  static const colossusFist = EnemyDef(
    nameId: EnemyName.colossusFist,
    kind: EnemyKind.machine,
    hp: 1,
    pushable: false,
    summon: true,
    behavior: FistBehavior(),
  );

  static const maestro = EnemyDef(
    nameId: EnemyName.maestro,
    kind: EnemyKind.ethereal,
    hp: 350,
    element: Element.fire,
    pushable: false,
    behavior: MaestroBehavior(),
  );

  static const note = EnemyDef(
    nameId: EnemyName.note,
    kind: EnemyKind.ethereal,
    hp: 20,
    pushable: false,
    summon: true,
    behavior: IdleBehavior(),
  );

  // Capangas of the criminal organization: the first mission's basic
  // enemies.

  static const gruntGun = EnemyDef(
    nameId: EnemyName.gruntGun,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 8,
    behavior: GruntGunBehavior(),
  );

  static const gruntDuck = EnemyDef(
    nameId: EnemyName.gruntDuck,
    hp: 50,
    shotDamage: 5,
    shotStepTicks: 8,
    behavior: GruntDuckBehavior(),
  );

  static const gruntMelee = EnemyDef(
    nameId: EnemyName.gruntMelee,
    hp: 50,
    behavior: GruntMeleeBehavior(),
  );

  static const gruntGrenade = EnemyDef(
    nameId: EnemyName.gruntGrenade,
    hp: 40,
    behavior: GruntGrenadeBehavior(),
  );

  static const gruntArtillery = EnemyDef(
    nameId: EnemyName.gruntArtillery,
    hp: 60,
    pushable: false,
    behavior: GruntArtilleryBehavior(),
  );

  static const sentry = EnemyDef(
    nameId: EnemyName.sentry,
    kind: EnemyKind.machine,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 8,
    pushable: false,
    behavior: SentryBehavior(),
  );

  /// Patrols the back column and charges down its row when lined up.
  static const rooster = EnemyDef(
    nameId: EnemyName.rooster,
    kind: EnemyKind.machine,
    hp: 40,
    behavior: TankBehavior(
      chargeOnly: true,
      wait: true,
      push: false,
      chargeDamage: 15,
    ),
  );

  /// First mission elite.
  static const twoHead = EnemyDef(
    nameId: EnemyName.twoHead,
    hp: 120,
    shotDamage: 10,
    shotStepTicks: 6,
    lavaImmune: true,
    behavior: TwoHeadBehavior(),
  );

  /// The first mission's boss. Two panels wide: [pos] is the front one.
  static const tank = EnemyDef(
    nameId: EnemyName.tank,
    kind: EnemyKind.machine,
    hp: 300,
    shotDamage: 10,
    shotStepTicks: 6,
    pushable: false,
    footprint: [GridPos(0, 0), GridPos(1, 0)],
    behavior: TankBehavior(overHoles: true),
  );

  /// Another boss of the first mission.
  static const colonel = EnemyDef(
    nameId: EnemyName.colonel,
    hp: 200,
    //pushable: false,
    behavior: ColonelBehavior(),
  );

  /// The Coronel's bodyguards: they stand in front of him. They don't
  /// count toward winning.
  static const colonelGuard = EnemyDef(
    nameId: EnemyName.colonelGuard,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 8,
    frontShield: true,
    summon: true,
    behavior: ShieldBearerBehavior(),
  );

  /// Another boss of the first mission: the base's security AI. Two panels
  /// by two: [pos] is the top front one.
  static const argos = EnemyDef(
    nameId: EnemyName.argos,
    kind: EnemyKind.machine,
    hp: 350,
    pushable: false,
    footprint: [GridPos(0, 0), GridPos(1, 0), GridPos(0, 1), GridPos(1, 1)],
    behavior: ArgosBehavior(),
  );

  /// Put up by ARGOS; doesn't count toward winning.
  static const argosTurret = EnemyDef(
    nameId: EnemyName.argosTurret,
    kind: EnemyKind.machine,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 8,
    pushable: false,
    summon: true,
    behavior: SentryBehavior(),
  );

  // ETs: the second mission's enemies, a tribe living in ancient ruins.
  static const etWarrior = EnemyDef(
    nameId: EnemyName.etWarrior,
    hp: 45,
    behavior: GruntMeleeBehavior(reach: 2, wanderTicks: 20, flee: true),
  );

  static const etGunner = EnemyDef(
    nameId: EnemyName.etGunner,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 8,
    behavior: GruntGunBehavior(wanderTicks: 20, flee: true),
  );

  static const etTrap = EnemyDef(
    nameId: EnemyName.etTrap,
    hp: 50,
    behavior: TrapBehavior(),
  );

  static const etShaman = EnemyDef(
    nameId: EnemyName.etShaman,
    hp: 50,
    behavior: ShamanBehavior(),
  );

  /// Left by the ET Xamã; doesn't count toward winning.
  static const energySphere = EnemyDef(
    nameId: EnemyName.energySphere,
    kind: EnemyKind.machine,
    hp: 20,
    pushable: false,
    summon: true,
    behavior: SphereBehavior(),
  );

  /// Two panels wide, like the Tanque: [pos] is the front one.
  static const etRider = EnemyDef(
    nameId: EnemyName.etRider,
    hp: 100,
    pushable: false,
    footprint: [GridPos(0, 0), GridPos(1, 0)],
    behavior: TankBehavior(chargeOnly: true),
  );

  static const etShieldBearer = EnemyDef(
    nameId: EnemyName.etShieldBearer,
    hp: 60,
    shotDamage: 10,
    shotStepTicks: 8,
    frontShield: true,
    behavior: ShieldBearerBehavior(),
  );

  static const etHealer = EnemyDef(
    nameId: EnemyName.etHealer,
    hp: 40,
    behavior: HealerBehavior(),
  );

  static const sentinel = EnemyDef(
    nameId: EnemyName.sentinel,
    kind: EnemyKind.machine,
    hp: 60,
    pushable: false,
    behavior: SentinelBehavior(),
  );

  static const scarab = EnemyDef(
    nameId: EnemyName.scarab,
    kind: EnemyKind.machine,
    hp: 15,
    behavior: TickBehavior(),
  );

  static const leaper = EnemyDef(
    nameId: EnemyName.leaper,
    hp: 40,
    behavior: LeaperBehavior(),
  );

  /// Fast and fragile: locks onto the player's panel and lasers it.
  static const laserDrone = EnemyDef(
    nameId: EnemyName.laserDrone,
    kind: EnemyKind.machine,
    hp: 35,
    behavior: LaserDroneBehavior(),
  );

  // Second mission elites.

  /// The Colosso's moves, scaled down to an elite.
  static const ruinGolem = EnemyDef(
    nameId: EnemyName.ruinGolem,
    kind: EnemyKind.machine,
    hp: 100,
    footprint: [GridPos(0, 0), GridPos(0, 1)],
    pushable: false,
    behavior: ColossusBehavior(),
  );

  /// The ET Guerreiro's veteran: alternates a 2-panel and a 3-row cut.
  static const etChampion = EnemyDef(
    nameId: EnemyName.etChampion,
    hp: 140,
    behavior: ChampionBehavior(),
  );

  static const priestess = EnemyDef(
    nameId: EnemyName.priestess,
    hp: 120,
    behavior: PriestessBehavior(),
  );

  /// The Sacerdotisa's copies: any hit dispels them.
  static const illusion = EnemyDef(
    nameId: EnemyName.priestess,
    hp: 1,
    summon: true,
    behavior: IdleBehavior(),
  );

  static const portal = EnemyDef(
    nameId: EnemyName.portal,
    kind: EnemyKind.machine,
    hp: 150,
    pushable: false,
    behavior: PortalBehavior(),
  );

  /// The second mission's boss. Two panels wide: [pos] is the front one.
  static const tribeKing = EnemyDef(
    nameId: EnemyName.tribeKing,
    hp: 350,
    pushable: false,
    footprint: [GridPos(0, 0), GridPos(1, 0)],
    behavior: TribeKingBehavior(),
  );

  static const totem = EnemyDef(
    nameId: EnemyName.totem,
    kind: EnemyKind.machine,
    hp: 30,
    pushable: false,
    summon: true,
    behavior: IdleBehavior(),
  );

  /// The Rei's totems in Fúria.
  static const ragingTotem = EnemyDef(
    nameId: EnemyName.totem,
    kind: EnemyKind.machine,
    hp: 50,
    pushable: false,
    summon: true,
    behavior: IdleBehavior(),
  );

  /// Called by the Rei: don't count toward winning.
  static const tribeWarrior = EnemyDef(
    nameId: EnemyName.etWarrior,
    hp: 45,
    summon: true,
    behavior: GruntMeleeBehavior(reach: 2, wanderTicks: 20, flee: true),
  );

  static const tribeGunner = EnemyDef(
    nameId: EnemyName.etGunner,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 8,
    summon: true,
    behavior: GruntGunBehavior(wanderTicks: 20, flee: true),
  );

  /// Another boss of the second mission: the tribe's high priest.
  static const highPriest = EnemyDef(
    nameId: EnemyName.highPriest,
    hp: 360,
    pushable: false,
    behavior: HighPriestBehavior(),
  );

  /// Another boss of the second mission: the ruins' mechanical guardian.
  /// Its body follows it on its own panels.
  static const serpent = EnemyDef(
    nameId: EnemyName.serpent,
    kind: EnemyKind.machine,
    hp: 300,
    pushable: false,
    behavior: SerpentBehavior(),
  );

  /// A segment of the Serpente; breaking one hurts the head. Doesn't count
  /// toward winning.
  static const serpentBody = EnemyDef(
    nameId: EnemyName.serpentBody,
    kind: EnemyKind.machine,
    hp: 50,
    pushable: false,
    summon: true,
    part: true,
    behavior: IdleBehavior(),
  );

  /// The Serpente's last segment.
  static const serpentTail = EnemyDef(
    nameId: EnemyName.serpentTail,
    kind: EnemyKind.machine,
    hp: 50,
    pushable: false,
    summon: true,
    part: true,
    behavior: IdleBehavior(),
  );

  // Etéreos: the third mission's enemies.

  /// The third mission's boss. Two panels by two: [pos] is the top front
  /// one.
  static const voidEye = EnemyDef(
    nameId: EnemyName.voidEye,
    kind: EnemyKind.ethereal,
    hp: 400,
    pushable: false,
    footprint: [GridPos(0, 0), GridPos(1, 0), GridPos(0, 1), GridPos(1, 1)],
    behavior: VoidEyeBehavior(),
  );

  /// Breaks off the Olho do Abismo; doesn't count toward winning.
  static const hemisphere = EnemyDef(
    nameId: EnemyName.hemisphere,
    kind: EnemyKind.ethereal,
    hp: 60,
    shotDamage: 10,
    shotStepTicks: 8,
    pushable: false,
    summon: true,
    behavior: HemisphereBehavior(),
  );

  static const shadowGun = EnemyDef(
    nameId: EnemyName.shadowGun,
    kind: EnemyKind.ethereal,
    hp: 40,
    shotDamage: 10,
    shotStepTicks: 8,
    behavior: GruntGunBehavior(),
  );

  static const shadowFly = EnemyDef(
    nameId: EnemyName.shadowFly,
    kind: EnemyKind.ethereal,
    hp: 30,
    behavior: ShadowFlyBehavior(),
  );

  static const shadowJumper = EnemyDef(
    nameId: EnemyName.shadowJumper,
    kind: EnemyKind.ethereal,
    hp: 45,
    behavior: ShadowJumperBehavior(),
  );

  static const shadowNest = EnemyDef(
    nameId: EnemyName.shadowNest,
    kind: EnemyKind.ethereal,
    hp: 40,
    pushable: false,
    behavior: NestBehavior(),
  );

  /// Hatched by the Ninho; doesn't count toward winning.
  static const shadowTick = EnemyDef(
    nameId: EnemyName.shadowTick,
    kind: EnemyKind.ethereal,
    hp: 10,
    summon: true,
    behavior: TickBehavior(),
  );

  static const predator = EnemyDef(
    nameId: EnemyName.predator,
    kind: EnemyKind.ethereal,
    hp: 120,
    behavior: PredatorBehavior(),
  );

  static const stalker = EnemyDef(
    nameId: EnemyName.stalker,
    kind: EnemyKind.ethereal,
    hp: 150,
    pushable: false,
    behavior: StalkerBehavior(),
  );

  /// Normal battles of each act. Canhão Móvel, Raiz, Bolhador and Canhão
  /// Fixo are out of them for now.
  static List<EnemyDef> basicsOf(int act) => switch (act) {
    2 => ruinsBasics,
    3 => shadowBasics,
    _ => basics,
  };

  static const ruinsBasics = [
    etWarrior,
    etGunner,
    etTrap,
    etShaman,
    etShieldBearer,
    etHealer,
    sentinel,
    leaper,
    laserDrone,
  ];

  static const shadowBasics = [shadowGun, shadowFly, shadowJumper, shadowNest];

  static const basics = [
    gruntGun,
    gruntDuck,
    gruntMelee,
    gruntGrenade,
    gruntArtillery,
    sentry,
    rooster,
  ];
}

abstract final class Encounters {
  /// Column the enemy may stand in, at least: the fixed and back-line ones
  /// stay at the back. The Capanga Artilharia stands anywhere, so it
  /// doesn't wall in the CyberGalo patrolling the back column.
  static int minColumn(EnemyDef def) => switch (def) {
    Enemies.cannon || Enemies.sentinel || Enemies.rooster => 5,
    Enemies.gruntDuck ||
    Enemies.sentry ||
    Enemies.bubbler ||
    Enemies.etHealer ||
    Enemies.shadowNest => 4,
    _ => enemyColumn0,
  };

  /// One or two basic enemies of [act] on distinct cells, each one [draw]n
  /// (a random one of the act's basics by default). In the ruins the
  /// Escaravelhos come three at a time, and the Curandeiro never alone.
  static Encounter normal(
    Random random, {
    int act = 1,
    EnemyDef Function()? draw,
  }) {
    final pool = Enemies.basicsOf(act);
    draw ??= () => pool[random.nextInt(pool.length)];
    if (act == 2 && random.nextInt(6) == 0) {
      return const Encounter([
        EnemySpawn(Enemies.scarab, GridPos(4, 0)),
        EnemySpawn(Enemies.scarab, GridPos(5, 1)),
        EnemySpawn(Enemies.scarab, GridPos(4, 2)),
      ]);
    }
    final spawns = <EnemySpawn>[];
    var count = 1 + random.nextInt(2);
    while (spawns.length < count) {
      final def = draw();
      if (def == Enemies.etHealer) count = 2;
      final minX = minColumn(def);
      GridPos pos;
      do {
        pos = GridPos(
          minX + random.nextInt(gridColumns - minX),
          random.nextInt(gridRows),
        );
      } while (spawns.any((s) => s.pos == pos));
      spawns.add(EnemySpawn(def, pos));
    }
    return Encounter(spawns);
  }

  /// Each act's elite fights.
  static List<Encounter Function(Random)> elitesOf(int act) => switch (act) {
    2 => [
      (random) => Encounter([
        EnemySpawn(Enemies.etRider, GridPos(4, random.nextInt(gridRows))),
      ]),
      (_) => const Encounter([EnemySpawn(Enemies.ruinGolem, GridPos(4, 0))]),
      (_) => const Encounter([EnemySpawn(Enemies.priestess, GridPos(4, 1))]),
      (random) => Encounter([
        EnemySpawn(Enemies.etChampion, GridPos(4, random.nextInt(gridRows))),
      ]),
     /* (_) => const Encounter([
        EnemySpawn(Enemies.portal, GridPos(5, 1)),
        EnemySpawn(Enemies.etShieldBearer, GridPos(4, 1)),
      ]),*/    ],
    3 => [
      (_) => const Encounter([EnemySpawn(Enemies.predator, GridPos(4, 1))]),
      (_) => const Encounter([EnemySpawn(Enemies.stalker, GridPos(4, 1))]),
    ],
    _ => [
      (random) => Encounter([
        EnemySpawn(Enemies.brute, GridPos(4, random.nextInt(gridRows))),
      ]),
      (_) => const Encounter([EnemySpawn(Enemies.digger, GridPos(4, 1))]),
      (_) => const Encounter([
        EnemySpawn(Enemies.prism, GridPos(4, 0)),
        EnemySpawn(Enemies.prism, GridPos(5, 2)),
      ]),
      (_) => const Encounter([EnemySpawn(Enemies.lavaGuard, GridPos(5, 1))]),
      (random) => Encounter([
        EnemySpawn(Enemies.twoHead, GridPos(4, random.nextInt(gridRows))),
      ]),
    ],
  };

  /// Each act's possible bosses; the first spawn is the boss itself.
  static List<Encounter> bossesOf(int act) => switch (act) {
    2 => const [
      Encounter([EnemySpawn(Enemies.tribeKing, GridPos(4, 1))]),
      Encounter([EnemySpawn(Enemies.highPriest, GridPos(5, 1))]),
      Encounter([EnemySpawn(Enemies.serpent, GridPos(3, 1))]),
    ],
    3 => const [
      Encounter([EnemySpawn(Enemies.voidEye, GridPos(4, 0))]),
    ],
    _ => const [
      Encounter([EnemySpawn(Enemies.tank, GridPos(4, 1))]),
      Encounter([
        EnemySpawn(Enemies.colonel, GridPos(5, 1)),
        EnemySpawn(Enemies.colonelGuard, GridPos(4, 0)),
        EnemySpawn(Enemies.colonelGuard, GridPos(4, 2)),
      ]),
      Encounter([EnemySpawn(Enemies.argos, GridPos(4, 0))]),
    ],
  };

  /// A random elite fight of [act].
  static Encounter elite(Random random, {int act = 1}) {
    final all = elitesOf(act);
    return all[random.nextInt(all.length)](random);
  }

  /// A random boss of [act].
  static Encounter boss(Random random, {int act = 1}) {
    final all = bossesOf(act);
    return all[random.nextInt(all.length)];
  }
}

/// The names enemies show in game; several [EnemyDef]s may share one.
enum EnemyName {
  mobileCannon,
  root,
  bubbler,
  cannon,
  brute,
  digger,
  prism,
  lavaGuard,
  colossus,
  colossusFist,
  maestro,
  note,
  gruntGun,
  gruntDuck,
  gruntMelee,
  gruntGrenade,
  gruntArtillery,
  sentry,
  rooster,
  twoHead,
  tank,
  colonel,
  colonelGuard,
  argos,
  argosTurret,
  etWarrior,
  etGunner,
  etTrap,
  etShaman,
  energySphere,
  etRider,
  etShieldBearer,
  etHealer,
  sentinel,
  scarab,
  leaper,
  laserDrone,
  ruinGolem,
  etChampion,
  priestess,
  portal,
  tribeKing,
  totem,
  highPriest,
  serpent,
  serpentBody,
  serpentTail,
  voidEye,
  hemisphere,
  shadowGun,
  shadowFly,
  shadowJumper,
  shadowNest,
  shadowTick,
  predator,
  stalker;

  /// The name, in the current language.
  String get text => switch (this) {
    EnemyName.mobileCannon => tr.enemyMobileCannonName,
    EnemyName.root => tr.enemyRootName,
    EnemyName.bubbler => tr.enemyBubblerName,
    EnemyName.cannon => tr.enemyCannonName,
    EnemyName.brute => tr.enemyBruteName,
    EnemyName.digger => tr.enemyDiggerName,
    EnemyName.prism => tr.enemyPrismName,
    EnemyName.lavaGuard => tr.enemyLavaGuardName,
    EnemyName.colossus => tr.enemyColossusName,
    EnemyName.colossusFist => tr.enemyColossusFistName,
    EnemyName.maestro => tr.enemyMaestroName,
    EnemyName.note => tr.enemyNoteName,
    EnemyName.gruntGun => tr.enemyGruntGunName,
    EnemyName.gruntDuck => tr.enemyGruntDuckName,
    EnemyName.gruntMelee => tr.enemyGruntMeleeName,
    EnemyName.gruntGrenade => tr.enemyGruntGrenadeName,
    EnemyName.gruntArtillery => tr.enemyGruntArtilleryName,
    EnemyName.sentry => tr.enemySentryName,
    EnemyName.rooster => tr.enemyRoosterName,
    EnemyName.twoHead => tr.enemyTwoHeadName,
    EnemyName.tank => tr.enemyTankName,
    EnemyName.colonel => tr.enemyColonelName,
    EnemyName.colonelGuard => tr.enemyColonelGuardName,
    EnemyName.argos => tr.enemyArgosName,
    EnemyName.argosTurret => tr.enemyArgosTurretName,
    EnemyName.etWarrior => tr.enemyEtWarriorName,
    EnemyName.etGunner => tr.enemyEtGunnerName,
    EnemyName.etTrap => tr.enemyEtTrapName,
    EnemyName.etShaman => tr.enemyEtShamanName,
    EnemyName.energySphere => tr.enemyEnergySphereName,
    EnemyName.etRider => tr.enemyEtRiderName,
    EnemyName.etShieldBearer => tr.enemyEtShieldBearerName,
    EnemyName.etHealer => tr.enemyEtHealerName,
    EnemyName.sentinel => tr.enemySentinelName,
    EnemyName.scarab => tr.enemyScarabName,
    EnemyName.leaper => tr.enemyLeaperName,
    EnemyName.laserDrone => tr.enemyLaserDroneName,
    EnemyName.ruinGolem => tr.enemyRuinGolemName,
    EnemyName.etChampion => tr.enemyEtChampionName,
    EnemyName.priestess => tr.enemyPriestessName,
    EnemyName.portal => tr.enemyPortalName,
    EnemyName.tribeKing => tr.enemyTribeKingName,
    EnemyName.totem => tr.enemyTotemName,
    EnemyName.highPriest => tr.enemyHighPriestName,
    EnemyName.serpent => tr.enemySerpentName,
    EnemyName.serpentBody => tr.enemySerpentBodyName,
    EnemyName.serpentTail => tr.enemySerpentTailName,
    EnemyName.voidEye => tr.enemyVoidEyeName,
    EnemyName.hemisphere => tr.enemyHemisphereName,
    EnemyName.shadowGun => tr.enemyShadowGunName,
    EnemyName.shadowFly => tr.enemyShadowFlyName,
    EnemyName.shadowJumper => tr.enemyShadowJumperName,
    EnemyName.shadowNest => tr.enemyShadowNestName,
    EnemyName.shadowTick => tr.enemyShadowTickName,
    EnemyName.predator => tr.enemyPredatorName,
    EnemyName.stalker => tr.enemyStalkerName,
  };
}
