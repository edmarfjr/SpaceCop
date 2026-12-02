import 'package:starcop/ui/theme.dart';

import '../../l10n/l10n.dart';
import '../battle/battle_state.dart';
import '../battle/enemies.dart' show EnemyKind;
import '../battle/panels.dart';
import '../grid.dart';
import 'battle_chip.dart';

/// Every card in the game. Ported from the `--cartas` tab of the cart.
abstract final class Chips {
  static const shot = ChipDef(
    id: 'shot',
    cost: 0,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 5,
    effect: ProjectileEffect(),
  );

  static const cannon = ChipDef(
    id: 'cannon',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 15,
    effect: ProjectileEffect(),
  );

  static const smg = ChipDef(
    id: 'smg',
    cost: 1,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 5,
    effect: BurstEffect(3),
  );

  static const shotgun = ChipDef(
    id: 'shotgun',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: ProjectileEffect(pattern: [GridPos(0, 0), GridPos(1, 0)]),
  );

  static const vShot = ChipDef(
    id: 'vshot',
    cost: 1,
    family: ChipFamily.energy,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: ProjectileEffect(
      pattern: [GridPos(0, 0), GridPos(1, 1), GridPos(1, -1)],
    ),
    fx: ChipFx.beam,
  );

  static const melta = ChipDef(
    id: 'melta',
    cost: 1,
    family: ChipFamily.energy,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: RowStrikeEffect.ahead(),
    fx: ChipFx.beam,
  );

  static const missile = ChipDef(
    id: 'missile',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 15,
    effect: ProjectileEffect(
      pattern: [
        GridPos(0, 0),
        GridPos(1, 0),
        GridPos(-1, 0),
        GridPos(0, 1),
        GridPos(0, -1),
      ],
    ),
    fx: ChipFx.smoke,
  );

  static const baton = ChipDef(
    id: 'baton',
    cost: 1,
    family: ChipFamily.melee,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: MeleeEffect(
      pattern: [GridPos(1, 0)],
      stunTicks: 3 * ticksPerSecond,
    ),
    pose: ChipPose.melee,
    fx: ChipFx.bolt,
  );

  static const sword = ChipDef(
    id: 'sword',
    cost: 1,
    family: ChipFamily.melee,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 20,
    effect: MeleeEffect(slash: true),
    pose: ChipPose.melee2,
  );

  static const shoulderBash = ChipDef(
    id: 'shoulder_bash',
    cost: 1,
    family: ChipFamily.melee,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: MeleeEffect(pattern: [GridPos(1, 0)], push: 1),
    pose: ChipPose.ombrada,
  );

  static const energyWhip = ChipDef(
    id: 'energy_whip',
    cost: 1,
    family: ChipFamily.melee,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: MeleeEffect(pattern: [GridPos(1, 0), GridPos(2, 0)], tipPull: 1),
    pose: ChipPose.melee,
    fx: ChipFx.bolt,
  );

  static const seismicHammer = ChipDef(
    id: 'seismic_hammer',
    cost: 2,
    family: ChipFamily.melee,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 30,
    effect: MeleeEffect(pattern: [GridPos(1, 0)], crack: true),
    pose: ChipPose.melee2,
    fx: ChipFx.quake,
  );

  static const grenade = ChipDef(
    id: 'grenade',
    cost: 2,
    family: ChipFamily.explosive,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 25,
    effect: GrenadeEffect(),
    pose: ChipPose.toss,
    exhaust: true,
  );

  static const incendiaryGrenade = ChipDef(
    id: 'incendiary_grenade',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: GrenadeEffect(panel: PanelState.lava),
    pose: ChipPose.toss,
    exhaust: true,
    fx: ChipFx.blast,
  );

  static const smokeGrenade = ChipDef(
    id: 'smoke_grenade',
    cost: 2,
    family: ChipFamily.explosive,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: GrenadeEffect(smokeTicks: smokeDurationTicks),
    pose: ChipPose.toss,
    exhaust: true,
  );

  static const stunGrenade = ChipDef(
    id: 'stun_grenade',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 5,
    effect: GrenadeEffect(stunTicks: 3 * ticksPerSecond),
    pose: ChipPose.toss,
    exhaust: true,
    fx: ChipFx.blast,
  );

  static const recover = ChipDef(
    id: 'recover',
    cost: 2,
    family: ChipFamily.consumable,
    rarity: Rarity.uncommon,
    type: ChipType.recovery,
    target: ChipTarget.self,
    effect: HealEffect(10),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const atkBoost = ChipDef(
    id: 'atk_boost',
    cost: 1,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: DamageBoostEffect(10),
    pose: ChipPose.consumo,
  );

  static const energyDrink = ChipDef(
    id: 'energy_drink',
    cost: 1,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: EnergyBurstEffect(2),
    pose: ChipPose.toss,
  );

  static const energyTank = ChipDef(
    id: 'energy_tank',
    cost: 2,
    family: ChipFamily.consumable,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: EnergyMaxEffect(1),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const powerGenerator = ChipDef(
    id: 'power_generator',
    cost: 2,
    family: ChipFamily.consumable,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: GaugeSpeedEffect(20),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const cracker = ChipDef(
    id: 'cracker',
    cost: 2,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 20,
    effect: CrackEffect(),
    pose: ChipPose.melee2,
  );

  static const bubblePush = ChipDef(
    id: 'bubble_push',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: PushEffect(1, status: Status.wet),
    fx: ChipFx.beam,
  );

  static const crossFlame = ChipDef(
    id: 'cross_flame',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 15,
    effect: ProjectileEffect(
      pattern: [
        GridPos(0, 0),
        GridPos(1, 0),
        GridPos(-1, 0),
        GridPos(0, 1),
        GridPos(0, -1),
      ],
    ),
    pose: ChipPose.toss,
  );

  static const thunderLance = ChipDef(
    id: 'thunder_lance',
    cost: 2,
    family: ChipFamily.energy,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 20,
    effect: RowStrikeEffect(),
    fx: ChipFx.beam,
  );

  static const barrier = ChipDef(
    id: 'barrier',
    cost: 2,
    family: ChipFamily.equipment,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: BarrierEffect(5 * ticksPerSecond),
    pose: ChipPose.toss,
  );

  static const mirror = ChipDef(
    id: 'mirror',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.reflector),
    pose: ChipPose.toss,
  );

  static const seedGrass = ChipDef(
    id: 'seed_grass',
    cost: 1,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: PanelChangeEffect(PanelState.grass),
    pose: ChipPose.toss,
  );

  static const areaSteal = ChipDef(
    id: 'area_steal',
    cost: 2,
    family: ChipFamily.tactical,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: AreaStealEffect(10 * ticksPerSecond, hitDamage: 5),
    pose: ChipPose.toss,
  );

  // Keeps the old id, so saved runs still load it.
  static const barricade = ChipDef(
    id: 'rock',
    cost: 1,
    family: ChipFamily.equipment,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.barricade),
    pose: ChipPose.toss,
  );

  static const mine = ChipDef(
    id: 'mine',
    cost: 1,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.mine),
    pose: ChipPose.toss,
  );

  static const turret = ChipDef(
    id: 'turret',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.turret),
    pose: ChipPose.toss,
  );

  static const hook = ChipDef(
    id: 'hook',
    cost: 1,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.row,
    effect: PullEffect(stunTicks: 3 * ticksPerSecond),
    pose: ChipPose.melee,
    fx: ChipFx.muzzle,
  );

  static const cryoGrenade = ChipDef(
    id: 'cryo_grenade',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: GrenadeEffect(panel: PanelState.ice, wetTicks: wetTicks),
    pose: ChipPose.toss,
    exhaust: true,
    fx: ChipFx.blast,
  );

  static const emp = ChipDef(
    id: 'emp',
    cost: 2,
    family: ChipFamily.energy,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: GrenadeEffect(shieldTicks: 3 * ticksPerSecond),
    pose: ChipPose.toss,
    exhaust: true,
    fx: ChipFx.pulse,
  );

  static const neuralVine = ChipDef(
    id: 'neural_vine',
    cost: 1,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 15,
    effect: StatusShotEffect(Status.rooted, 3 * ticksPerSecond),
    fx: ChipFx.sniper,
    corFx: Pico.forest,
  );

  static const laserSight = ChipDef(
    id: 'laser_sight',
    cost: 0,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.row,
    effect: StatusShotEffect(Status.marked, markTicks),
    pose: ChipPose.toss,
    fx: ChipFx.sniper,
    corFx: Pico.red,
  );

  static const overcharge = ChipDef(
    id: 'overcharge',
    cost: 1,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: ChainSurgeEffect(),
    pose: ChipPose.toss,
  );

  static const tractorBeam = ChipDef(
    id: 'tractor_beam',
    cost: 2,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.row,
    effect: TractorEffect(),
  );

  static const teslaCoil = ChipDef(
    id: 'tesla_coil',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.tesla),
    pose: ChipPose.toss,
  );

  static const overclock = ChipDef(
    id: 'overclock',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: RepeatNextEffect(),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const sniper = ChipDef(
    id: 'sniper',
    cost: 2,
    family: ChipFamily.projectile,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 30,
    effect: ProjectileEffect(farBonus: 15),
    fx: ChipFx.sniper,
  );

  static const incendiaryRound = ChipDef(
    id: 'incendiary_round',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: StatusShotEffect(Status.burning, burnTicks),
  );

  static const piercingShot = ChipDef(
    id: 'piercing_shot',
    cost: 1,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 12,
    effect: RowStrikeEffect(),
    fx: ChipFx.tracer,
  );

  static const tranqDart = ChipDef(
    id: 'tranq_dart',
    cost: 1,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 5,
    effect: StatusShotEffect(Status.stunned, 2 * ticksPerSecond),
  );

  static const fragGrenade = ChipDef(
    id: 'frag_grenade',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: GrenadeEffect(pattern: _square),
    pose: ChipPose.toss,
    exhaust: true,
  );

  static const mortar = ChipDef(
    id: 'mortar',
    cost: 2,
    family: ChipFamily.explosive,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 20,
    effect: GrenadeEffect(
      pattern: [GridPos(0, -1), GridPos(0, 0), GridPos(0, 1)],
      backColumn: true,
    ),
    pose: ChipPose.toss,
    exhaust: true,
    fx: ChipFx.quake,
  );

  static const fissureBomb = ChipDef(
    id: 'fissure_bomb',
    cost: 1,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: GrenadeEffect(pattern: _column, crack: true),
    pose: ChipPose.toss,
    exhaust: true,
  );

  static const fusionLaser = ChipDef(
    id: 'fusion_laser',
    cost: 2,
    family: ChipFamily.energy,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 15,
    effect: RowStrikeEffect(panel: PanelState.lava),
    fx: ChipFx.beam,
  );

  static const freezeRay = ChipDef(
    id: 'freeze_ray',
    cost: 1,
    family: ChipFamily.energy,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: StatusShotEffect(Status.wet, wetTicks, panel: PanelState.ice),
    fx: ChipFx.beam,
  );

  static const steadyBeam = ChipDef(
    id: 'steady_beam',
    cost: 1,
    family: ChipFamily.energy,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 5,
    effect: BurstEffect(4),
    fx: ChipFx.beam,
  );

  static const dagger = ChipDef(
    id: 'dagger',
    cost: 0,
    family: ChipFamily.melee,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: MeleeEffect(pattern: [GridPos(1, 0)]),
    pose: ChipPose.melee,
    fx: ChipFx.cut,
  );

  static const thermalBlade = ChipDef(
    id: 'thermal_blade',
    cost: 1,
    family: ChipFamily.melee,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: MeleeEffect(slash: true, inflict: Status.burning),
    pose: ChipPose.melee2,
  );

  static const scythe = ChipDef(
    id: 'scythe',
    cost: 1,
    family: ChipFamily.melee,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 20,
    effect: MeleeEffect(pattern: [GridPos(1, -1), GridPos(1, 1)]),
    pose: ChipPose.melee2,
    fx: ChipFx.cut,
  );

  static const hydraulicFist = ChipDef(
    id: 'hydraulic_fist',
    cost: 2,
    family: ChipFamily.melee,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 25,
    effect: MeleeEffect(pattern: [GridPos(1, 0)], push: 3),
    pose: ChipPose.melee,
    fx: ChipFx.quake,
  );

  static const fireTurret = ChipDef(
    id: 'fire_turret',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.turret, status: Status.burning),
  );

  static const minefield = ChipDef(
    id: 'minefield',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.mine, amount: 25, count: 2),
    pose: ChipPose.toss,
  );

  static const stimulant = ChipDef(
    id: 'stimulant',
    cost: 1,
    family: ChipFamily.consumable,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: EnergyBurstEffect(3),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const specialAmmo = ChipDef(
    id: 'special_ammo',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: ProjectileBonusEffect(3),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const combatScan = ChipDef(
    id: 'combat_scan',
    cost: 1,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: StatusAllEffect(Status.marked, 3 * ticksPerSecond),
    pose: ChipPose.toss,
  );

  static const jammer = ChipDef(
    id: 'jammer',
    cost: 1,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: StatusAllEffect(Status.stunned, 3 * ticksPerSecond),
    fx: ChipFx.glitch,
    pose: ChipPose.toss,
  );

  static const dash = ChipDef(
    id: 'dash',
    cost: 1,
    family: ChipFamily.melee,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 20,
    effect: DashEffect(MeleeEffect(pattern: [GridPos(1, 0)])),
    pose: ChipPose.ombrada,
  );

  static const medicDrone = ChipDef(
    id: 'medic_drone',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.recovery,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.medic),
    pose: ChipPose.toss,
  );

  static const domeGenerator = ChipDef(
    id: 'dome_generator',
    cost: 3,
    family: ChipFamily.equipment,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: BarrierEffect(10 * ticksPerSecond, charges: 3),
    pose: ChipPose.toss,
  );

  static const repairKit = ChipDef(
    id: 'repair_kit',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.uncommon,
    type: ChipType.recovery,
    target: ChipTarget.self,
    effect: CleanseEffect(5),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const nanobots = ChipDef(
    id: 'nanobots',
    cost: 2,
    family: ChipFamily.consumable,
    rarity: Rarity.rare,
    type: ChipType.recovery,
    target: ChipTarget.self,
    effect: SelfStatusEffect(Status.regen, regenTicks),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const tacticalReload = ChipDef(
    id: 'tactical_reload',
    cost: 1,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: DrawEffect(2),
    pose: ChipPose.toss,
  );

  static const resonance = ChipDef(
    id: 'resonance',
    cost: 1,
    family: ChipFamily.energy,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: ChainScaleEffect(),
    fx: ChipFx.rings,
    pose: ChipPose.toss,
  );

  static const wildcard = ChipDef(
    id: 'wildcard',
    cost: 1,
    family: ChipFamily.tactical,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: WildcardEffect(),
    pose: ChipPose.toss,
  );

  static const adrenaline = ChipDef(
    id: 'adrenaline',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: AttackChargesEffect(3, 5),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const ricochet = ChipDef(
    id: 'ricochet',
    cost: 1,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: BounceEffect(),
    fx: ChipFx.tracer,
  );

  static const voltaicArc = ChipDef(
    id: 'voltaic_arc',
    cost: 1,
    family: ChipFamily.energy,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: BounceEffect(adjacent: true),
    fx: ChipFx.bolt,
  );

  static const homingRocket = ChipDef(
    id: 'homing_rocket',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: GrenadeEffect(homing: true),
    pose: ChipPose.toss,
    exhaust: true,
    fx: ChipFx.smoke,
  );

  static const c4 = ChipDef(
    id: 'c4',
    cost: 1,
    family: ChipFamily.explosive,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 20,
    effect: StickyBombEffect(3 * ticksPerSecond),
    exhaust: true,
    pose: ChipPose.toss,
  );

  static const tnt = ChipDef(
    id: 'tnt',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 35,
    effect: DynamiteEffect(),
    exhaust: true,
    pose: ChipPose.toss,
  );

  static const assistedAim = ChipDef(
    id: 'assisted_aim',
    cost: 0,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: HomingEffect(1),
    pose: ChipPose.toss,
  );

  static const hologram = ChipDef(
    id: 'hologram',
    cost: 1,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.decoy),
    pose: ChipPose.toss,
  );

  static const spear = ChipDef(
    id: 'spear',
    cost: 1,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: SpearEffect(),
    fx: ChipFx.spear,
    pose: ChipPose.toss,
  );

  static const energyCannon = ChipDef(
    id: 'energy_cannon',
    cost: 1,
    family: ChipFamily.energy,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 15,
    effect: ProjectileEffect(),
    fx: ChipFx.beam,
  );

  static const polearm = ChipDef(
    id: 'polearm',
    cost: 1,
    family: ChipFamily.melee,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: MeleeEffect(
      pattern: [GridPos(1, 0), GridPos(2, 0)],
      tipPush: 1,
      slashH: true,
    ),
    pose: ChipPose.melee,
    //fx: ChipFx.cut,
  );

  static const _square = [
    GridPos(-1, -1),
    GridPos(0, -1),
    GridPos(1, -1),
    GridPos(-1, 0),
    GridPos(0, 0),
    GridPos(1, 0),
    GridPos(-1, 1),
    GridPos(0, 1),
    GridPos(1, 1),
  ];

  static const _column = [GridPos(0, -1), GridPos(0, 0), GridPos(0, 1)];

  /// Junk from events (Enfermaria Clandestina, Hangar de Contrabando).
  /// Never offered as a reward.
  static const bug = ChipDef(
    id: 'bug',
    cost: 0,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: NoEffect(),
    pose: ChipPose.toss,
  );

  /// Curse from the act 3 events: hurts when drawn.
  static const whisper = ChipDef(
    id: 'whisper',
    cost: 0,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: WhisperEffect(),
  );

  /// The "+" version of [def], or null if it can't be upgraded (already
  /// upgraded, Bug).
  static ChipDef? upgradeOf(ChipDef def) =>
      def.upgraded ? null : _upgrades[def.id];

  /// Copy of [base] marked as upgraded, with a "+" name and the changes.
  // New cards: two per family short of 14, see the card review.

  static const executionShot = ChipDef(
    id: 'execution_shot',
    cost: 1,
    family: ChipFamily.projectile,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: ExecuteEffect(),
  );

  static const stackingRound = ChipDef(
    id: 'stacking_round',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 5,
    effect: StackingShotEffect(5),
  );

  static const staticDischarge = ChipDef(
    id: 'static_discharge',
    cost: 1,
    family: ChipFamily.energy,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: WetShockEffect(ticksPerSecond),
    fx: ChipFx.bolt,
  );

  static const conductor = ChipDef(
    id: 'conductor',
    cost: 2,
    family: ChipFamily.energy,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: ConductorEffect(),
    fx: ChipFx.bolt,
  );

  static const quantumAnchor = ChipDef(
    id: 'quantum_anchor',
    cost: 1,
    family: ChipFamily.energy,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: AnchorEffect(3 * ticksPerSecond),
    fx: ChipFx.beam,
  );

  static const networkSurge = ChipDef(
    id: 'network_surge',
    cost: 2,
    family: ChipFamily.energy,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: KindStrikeEffect(EnemyKind.machine),
  );

  static const sweepLaser = ChipDef(
    id: 'sweep_laser',
    cost: 2,
    family: ChipFamily.energy,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 8,
    effect: SweepEffect(),
  );

  static const detonator = ChipDef(
    id: 'detonator',
    cost: 1,
    family: ChipFamily.explosive,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 25,
    effect: DetonateEffect(),
    pose: ChipPose.toss,
  );

  static const gravityGrenade = ChipDef(
    id: 'gravity_grenade',
    cost: 2,
    family: ChipFamily.explosive,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: GrenadeEffect(implode: true),
    exhaust: true,
    pose: ChipPose.toss,
    fx: ChipFx.blast,
  );

  static const parry = ChipDef(
    id: 'parry',
    cost: 1,
    family: ChipFamily.melee,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 20,
    effect: ParryEffect(ticksPerSecond * 3),
    pose: ChipPose.melee,
  );

  static const acrobaticLeap = ChipDef(
    id: 'acrobatic_leap',
    cost: 1,
    family: ChipFamily.melee,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 10,
    effect: MeleeEffect(pattern: [GridPos(1, 0)], recoil: 1),
    pose: ChipPose.melee,
  );

  static const vampireBlade = ChipDef(
    id: 'vampire_blade',
    cost: 1,
    family: ChipFamily.melee,
    rarity: Rarity.rare,
    type: ChipType.attack,
    target: ChipTarget.self,
    damage: 15,
    effect: MeleeEffect(pattern: [GridPos(1, 0)], lifesteal: true),
    pose: ChipPose.melee,
    fx: ChipFx.cut,
  );

  static const ammoKit = ChipDef(
    id: 'ammo_kit',
    cost: 1,
    family: ChipFamily.consumable,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: AddCardsEffect('shot', 2),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const recycleCapsule = ChipDef(
    id: 'recycle_capsule',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: RecycleEffect(),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const reserveBattery = ChipDef(
    id: 'reserve_battery',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: CarryEnergyEffect(),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const stabilizer = ChipDef(
    id: 'stabilizer',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: DiscountNextHandEffect(1),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const emergencySyringe = ChipDef(
    id: 'emergency_syringe',
    cost: 1,
    family: ChipFamily.consumable,
    rarity: Rarity.uncommon,
    type: ChipType.recovery,
    target: ChipTarget.self,
    effect: EmergencyHealEffect(),
    exhaust: true,
    pose: ChipPose.consumo,
  );

  static const freezeSpray = ChipDef(
    id: 'freeze_spray',
    cost: 1,
    family: ChipFamily.equipment,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: EnemyRowPanelEffect(PanelState.ice),
    pose: ChipPose.toss,
  );

  static const repairPlatform = ChipDef(
    id: 'repair_platform',
    cost: 1,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: RepairPanelsEffect(),
    pose: ChipPose.toss,
  );

  static const chargePad = ChipDef(
    id: 'charge_pad',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: ChargePadEffect(10 * ticksPerSecond),
    pose: ChipPose.toss,
  );

  static const retreatOrder = ChipDef(
    id: 'retreat_order',
    cost: 1,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: PushAllEffect(),
    pose: ChipPose.toss,
  );

  static const patternReading = ChipDef(
    id: 'pattern_reading',
    cost: 1,
    family: ChipFamily.tactical,
    rarity: Rarity.rare,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: GuardEffect(5 * ticksPerSecond),
    pose: ChipPose.toss,
  );

  static ChipDef _up(
    ChipDef base, {
    int? damage,
    int? cost,
    ChipEffect? effect,
  }) => ChipDef(
    id: base.id,
    cost: cost ?? base.cost,
    family: base.family,
    type: base.type,
    target: base.target,
    effect: effect ?? base.effect,
    damage: damage ?? base.damage,
    pose: base.pose,
    exhaust: base.exhaust,
    upgraded: true,
    rarity: base.rarity,
    fx: base.fx,
  );

  static final Map<String, ChipDef> _upgrades = {
    for (final up in [
      _up(shot, damage: 10),
      _up(cannon, damage: 25),
      _up(smg, effect: const BurstEffect(4)),
      _up(shotgun, damage: 15),
      _up(vShot, damage: 15),
      _up(melta, damage: 15),
      _up(missile, damage: 20),
      _up(
        baton,
        damage: 15,
        effect: const MeleeEffect(stunTicks: 4 * ticksPerSecond),
      ),
      _up(sword, damage: 30),
      _up(shoulderBash, damage: 20),
      _up(energyWhip, damage: 20),
      _up(seismicHammer, damage: 40),
      _up(grenade, damage: 35),
      _up(incendiaryGrenade, damage: 25),
      _up(
        stunGrenade,
        effect: const GrenadeEffect(stunTicks: 4 * ticksPerSecond),
      ),
      _up(
        smokeGrenade,
        effect: const GrenadeEffect(smokeTicks: 15 * ticksPerSecond),
      ),
      _up(recover, effect: const HealEffect(15)),
      _up(atkBoost, effect: const DamageBoostEffect(20)),
      _up(energyDrink, cost: 0),
      _up(energyTank, cost: 1),
      _up(powerGenerator, effect: const GaugeSpeedEffect(30)),
      _up(cracker, damage: 30),
      _up(
        bubblePush,
        damage: 15,
        effect: const PushEffect(2, status: Status.wet),
      ),
      _up(crossFlame, damage: 20),
      _up(thunderLance, cost: 1),
      _up(barrier, effect: const BarrierEffect(8 * ticksPerSecond)),
      _up(
        mirror,
        effect: const SpawnObstacleEffect(
          ObstacleKind.reflector,
          amount: 8 * ticksPerSecond,
        ),
      ),
      _up(seedGrass, cost: 0),
      _up(
        areaSteal,
        effect: const AreaStealEffect(15 * ticksPerSecond, hitDamage: 10),
      ),
      _up(
        barricade,
        effect: const SpawnObstacleEffect(ObstacleKind.barricade, amount: 60),
      ),
      _up(
        mine,
        effect: const SpawnObstacleEffect(ObstacleKind.mine, amount: 60),
      ),
      _up(
        turret,
        effect: const SpawnObstacleEffect(
          ObstacleKind.turret,
          amount: 15 * ticksPerSecond,
        ),
      ),
      _up(hook, cost: 0),
      _up(cryoGrenade, damage: 20),
      _up(emp, damage: 20),
      _up(neuralVine, damage: 25),
      _up(
        laserSight,
        effect: const StatusShotEffect(Status.marked, 8 * ticksPerSecond),
      ),
      _up(overcharge, cost: 0),
      _up(tractorBeam, effect: const TractorEffect(steps: 2)),
      _up(
        teslaCoil,
        effect: const SpawnObstacleEffect(
          ObstacleKind.tesla,
          amount: 12 * ticksPerSecond,
        ),
      ),
      _up(overclock, cost: 0),
      _up(sniper, damage: 40),
      _up(incendiaryRound, damage: 15),
      _up(piercingShot, damage: 18),
      _up(
        tranqDart,
        effect: const StatusShotEffect(Status.stunned, 4 * ticksPerSecond),
      ),
      _up(fragGrenade, damage: 20),
      _up(mortar, damage: 30),
      _up(fissureBomb, damage: 15),
      _up(fusionLaser, damage: 20),
      _up(freezeRay, damage: 15),
      _up(steadyBeam, damage: 7),
      _up(dagger, damage: 15),
      _up(thermalBlade, damage: 20),
      _up(scythe, damage: 30),
      _up(hydraulicFist, damage: 35),
      _up(
        fireTurret,
        effect: const SpawnObstacleEffect(
          ObstacleKind.turret,
          amount: 15 * ticksPerSecond,
          status: Status.burning,
        ),
      ),
      _up(
        minefield,
        effect: const SpawnObstacleEffect(
          ObstacleKind.mine,
          amount: 25,
          count: 3,
        ),
      ),
      _up(stimulant, effect: const EnergyBurstEffect(4)),
      _up(specialAmmo, effect: const ProjectileBonusEffect(5)),
      _up(
        combatScan,
        effect: const StatusAllEffect(Status.marked, 5 * ticksPerSecond),
      ),
      _up(jammer, cost: 0),
      _up(dash, damage: 25),
      _up(
        medicDrone,
        effect: const SpawnObstacleEffect(
          ObstacleKind.medic,
          amount: 12 * ticksPerSecond,
        ),
      ),
      _up(
        domeGenerator,
        effect: const BarrierEffect(10 * ticksPerSecond, charges: 4),
      ),
      _up(repairKit, effect: const CleanseEffect(10)),
      _up(
        nanobots,
        effect: const SelfStatusEffect(Status.regen, 20 * ticksPerSecond),
      ),
      _up(tacticalReload, cost: 0),
      _up(resonance, damage: 15),
      _up(wildcard, cost: 0),
      _up(ricochet, damage: 15),
      _up(voltaicArc, damage: 15),
      _up(homingRocket, damage: 20),
      _up(c4, damage: 25),
      _up(tnt, damage: 45),
      _up(executionShot, damage: 15),
      _up(stackingRound, effect: const StackingShotEffect(8)),
      _up(staticDischarge, damage: 15),
      _up(conductor, damage: 15),
      _up(quantumAnchor, damage: 15),
      _up(networkSurge, damage: 25),
      _up(sweepLaser, damage: 12),
      _up(detonator, damage: 35),
      _up(gravityGrenade, damage: 15),
      _up(parry, damage: 40),
      _up(acrobaticLeap, damage: 15),
      _up(vampireBlade, damage: 20),
      _up(ammoKit, effect: const AddCardsEffect('shot', 3)),
      _up(recycleCapsule, cost: 0),
      _up(reserveBattery, cost: 0),
      _up(stabilizer, cost: 0),
      _up(
        emergencySyringe,
        effect: const EmergencyHealEffect(urgent: 35, normal: 8),
      ),
      _up(freezeSpray, cost: 0),
      _up(repairPlatform, cost: 0),
      _up(chargePad, effect: const ChargePadEffect(15 * ticksPerSecond)),
      _up(retreatOrder, cost: 0),
      _up(patternReading, effect: const GuardEffect(8 * ticksPerSecond)),
      _up(
        hologram,
        effect: const SpawnObstacleEffect(
          ObstacleKind.decoy,
          amount: 8 * ticksPerSecond,
        ),
      ),
      _up(assistedAim, effect: const HomingEffect(2)),
      _up(adrenaline, effect: const AttackChargesEffect(3, 8)),
      _up(spear, damage: 15),
      _up(energyCannon, damage: 25),
      _up(polearm, damage: 20),
    ])
      up.id: up,
  };

  static const all = [
    shot,
    cannon,
    smg,
    shotgun,
    vShot,
    melta,
    missile,
    baton,
    sword,
    shoulderBash,
    energyWhip,
    seismicHammer,
    grenade,
    incendiaryGrenade,
    smokeGrenade,
    stunGrenade,
    recover,
    atkBoost,
    energyDrink,
    energyTank,
    powerGenerator,
    //cracker,
    bubblePush,
    //crossFlame,
    //thunderLance,
    barrier,
    mirror,
    //seedGrass,
    areaSteal,
    barricade,
    mine,
    turret,
    hook,
    cryoGrenade,
    emp,
    neuralVine,
    laserSight,
    overcharge,
    tractorBeam,
    teslaCoil,
    overclock,
    sniper,
    incendiaryRound,
    piercingShot,
    tranqDart,
    fragGrenade,
    mortar,
    fissureBomb,
    fusionLaser,
    freezeRay,
    steadyBeam,
    dagger,
    thermalBlade,
    scythe,
    hydraulicFist,
    fireTurret,
    minefield,
    stimulant,
    specialAmmo,
    combatScan,
    jammer,
    dash,
    medicDrone,
    domeGenerator,
    repairKit,
    nanobots,
    tacticalReload,
    resonance,
    wildcard,
    adrenaline,
    ricochet,
    voltaicArc,
    homingRocket,
    c4,
    tnt,
    executionShot,
    stackingRound,
    staticDischarge,
    conductor,
    quantumAnchor,
    networkSurge,
    sweepLaser,
    detonator,
    gravityGrenade,
    parry,
    acrobaticLeap,
    vampireBlade,
    ammoKit,
    recycleCapsule,
    reserveBattery,
    stabilizer,
    emergencySyringe,
    freezeSpray,
    repairPlatform,
    chargePad,
    retreatOrder,
    patternReading,
    assistedAim,
    hologram,
    spear,
    energyCannon,
    polearm,
  ];

  /// Every card, offered or not (Bug), by id: what a saved deck
  /// is read back with.
  static final Map<String, ChipDef> _byId = {
    for (final def in const [
      shot,
      cannon,
      smg,
      shotgun,
      vShot,
      melta,
      missile,
      baton,
      sword,
      shoulderBash,
      energyWhip,
      seismicHammer,
      grenade,
      incendiaryGrenade,
      smokeGrenade,
      stunGrenade,
      recover,
      atkBoost,
      energyDrink,
      energyTank,
      powerGenerator,
      cracker,
      bubblePush,
      crossFlame,
      thunderLance,
      barrier,
      mirror,
      seedGrass,
      areaSteal,
      barricade,
      mine,
      turret,
      hook,
      cryoGrenade,
      emp,
      neuralVine,
      laserSight,
      overcharge,
      tractorBeam,
      teslaCoil,
      overclock,
      sniper,
      incendiaryRound,
      piercingShot,
      tranqDart,
      fragGrenade,
      mortar,
      fissureBomb,
      fusionLaser,
      freezeRay,
      steadyBeam,
      dagger,
      thermalBlade,
      scythe,
      hydraulicFist,
      fireTurret,
      minefield,
      stimulant,
      specialAmmo,
      combatScan,
      jammer,
      dash,
      medicDrone,
      domeGenerator,
      repairKit,
      nanobots,
      tacticalReload,
      resonance,
      wildcard,
      adrenaline,
      ricochet,
      voltaicArc,
      homingRocket,
      c4,
      tnt,
      executionShot,
      stackingRound,
      staticDischarge,
      conductor,
      quantumAnchor,
      networkSurge,
      sweepLaser,
      detonator,
      gravityGrenade,
      parry,
      acrobaticLeap,
      vampireBlade,
      ammoKit,
      recycleCapsule,
      reserveBattery,
      stabilizer,
      emergencySyringe,
      freezeSpray,
      repairPlatform,
      chargePad,
      retreatOrder,
      patternReading,
      assistedAim,
      hologram,
      spear,
      energyCannon,
      polearm,
      bug,
      whisper,
    ])
      def.id: def,
  };

  /// The card saved as [id], upgraded if [upgraded]; null if it no longer
  /// exists.
  static ChipDef? byId(String id, {bool upgraded = false}) =>
      upgraded ? _upgrades[id] : _byId[id];

  /// The card counted under [key] (a [ChipDef.usageKey]); null if it no
  /// longer exists.
  static ChipDef? byUsageKey(String key) => key.endsWith('+')
      ? byId(key.substring(0, key.length - 1), upgraded: true)
      : byId(key);

  /// The decks a new run can start with, picked after "Novo jogo".
  static const starterDecks = [
    /*  StarterDeck(
      id: 'test',
      cards: [
        (teslaCoil, 2),
        (medicDrone, 2),
        (fireTurret, 2),
        (laserSight, 1),
        (neuralVine, 1),
        (mortar, 1),
        (seismicHammer, 1),
      ],
    ),
*/
    StarterDeck(
      id: 'standard',
      cards: [
        (shot, 2),
        (cannon, 2),
        (shotgun, 1),
        (baton, 1),
        (hook, 1),
        (vShot, 1),
        (melta, 1),
        (grenade, 1),
      ],
    ),
    StarterDeck(
      id: 'projectile',
      cards: [
        (cannon, 2),
        (shot, 2),
        (shotgun, 2),
        (incendiaryRound, 1),
        (laserSight, 1),
        (smg, 1),
        (piercingShot, 1),
      ],
    ),
    StarterDeck(
      id: 'melee',
      cards: [
        (dagger, 2),
        (baton, 1),
        (sword, 1),
        (areaSteal, 1),
        (shoulderBash, 1),
        (acrobaticLeap, 1),
        (hook, 1),
        (dash, 1),
        (energyWhip, 1),
      ],
    ),
    StarterDeck(
      id: 'energy',
      cards: [
        (energyCannon, 2),
        (vShot, 2),
        (melta, 1),
        (voltaicArc, 1),
        (staticDischarge, 1),
        (bubblePush, 1),
        (freezeRay, 1),
        (conductor, 1),
      ],
    ),
    StarterDeck(
      id: 'explosive',
      cards: [
        (grenade, 2),
        (cannon, 3),
        (shot, 1),
        (incendiaryGrenade, 1),
        (smokeGrenade, 1),
        (fragGrenade, 1),
        (tnt, 1),
      ],
    ),
  ];
}

/// One of the decks a new run can start with: each card and its copies.
class StarterDeck {
  const StarterDeck({required this.id, required this.cards});

  /// Not shown: picks the deck's texts.
  final String id;
  final List<(ChipDef, int)> cards;

  /// Name shown in game.
  String get name => switch (id) {
    'test' => tr.deckTestName,
    'standard' => tr.deckStandardName,
    'projectile' => tr.deckProjectileName,
    'melee' => tr.deckMeleeName,
    'energy' => tr.deckEnergyName,
    'explosive' => tr.deckExplosiveName,
    _ => id,
  };

  /// One line under the name.
  String get tagline => switch (id) {
    'test' => tr.deckTestTagline,
    'standard' => tr.deckStandardTagline,
    'projectile' => tr.deckProjectileTagline,
    'melee' => tr.deckMeleeTagline,
    'energy' => tr.deckEnergyTagline,
    'explosive' => tr.deckExplosiveTagline,
    _ => '',
  };

  /// Fresh copies for a new run.
  List<ChipCard> build() => [
    for (final (def, count) in cards)
      for (var i = 0; i < count; i++) ChipCard(def),
  ];
}

/// Name shown for the card [id] (without the "+" of an upgrade).
String chipName(String id) => switch (id) {
  'shot' => tr.chipShotName,
  'cannon' => tr.chipCannonName,
  'smg' => tr.chipSmgName,
  'shotgun' => tr.chipShotgunName,
  'vshot' => tr.chipVShotName,
  'melta' => tr.chipMeltaName,
  'missile' => tr.chipMissileName,
  'baton' => tr.chipBatonName,
  'sword' => tr.chipSwordName,
  'shoulder_bash' => tr.chipShoulderBashName,
  'energy_whip' => tr.chipEnergyWhipName,
  'seismic_hammer' => tr.chipSeismicHammerName,
  'grenade' => tr.chipGrenadeName,
  'incendiary_grenade' => tr.chipIncendiaryGrenadeName,
  'smoke_grenade' => tr.chipSmokeGrenadeName,
  'stun_grenade' => tr.chipStunGrenadeName,
  'recover' => tr.chipRecoverName,
  'atk_boost' => tr.chipAtkBoostName,
  'energy_drink' => tr.chipEnergyDrinkName,
  'energy_tank' => tr.chipEnergyTankName,
  'power_generator' => tr.chipPowerGeneratorName,
  'cracker' => tr.chipCrackerName,
  'bubble_push' => tr.chipBubblePushName,
  'cross_flame' => tr.chipCrossFlameName,
  'thunder_lance' => tr.chipThunderLanceName,
  'barrier' => tr.chipBarrierName,
  'mirror' => tr.chipMirrorName,
  'seed_grass' => tr.chipSeedGrassName,
  'area_steal' => tr.chipAreaStealName,
  'rock' => tr.chipBarricadeName,
  'mine' => tr.chipMineName,
  'turret' => tr.chipTurretName,
  'hook' => tr.chipHookName,
  'cryo_grenade' => tr.chipCryoGrenadeName,
  'emp' => tr.chipEmpName,
  'neural_vine' => tr.chipNeuralVineName,
  'laser_sight' => tr.chipLaserSightName,
  'overcharge' => tr.chipOverchargeName,
  'tractor_beam' => tr.chipTractorBeamName,
  'tesla_coil' => tr.chipTeslaCoilName,
  'overclock' => tr.chipOverclockName,
  'sniper' => tr.chipSniperName,
  'incendiary_round' => tr.chipIncendiaryRoundName,
  'piercing_shot' => tr.chipPiercingShotName,
  'tranq_dart' => tr.chipTranqDartName,
  'frag_grenade' => tr.chipFragGrenadeName,
  'mortar' => tr.chipMortarName,
  'fissure_bomb' => tr.chipFissureBombName,
  'fusion_laser' => tr.chipFusionLaserName,
  'freeze_ray' => tr.chipFreezeRayName,
  'steady_beam' => tr.chipSteadyBeamName,
  'dagger' => tr.chipDaggerName,
  'thermal_blade' => tr.chipThermalBladeName,
  'scythe' => tr.chipScytheName,
  'hydraulic_fist' => tr.chipHydraulicFistName,
  'fire_turret' => tr.chipFireTurretName,
  'minefield' => tr.chipMinefieldName,
  'stimulant' => tr.chipStimulantName,
  'special_ammo' => tr.chipSpecialAmmoName,
  'combat_scan' => tr.chipCombatScanName,
  'jammer' => tr.chipJammerName,
  'dash' => tr.chipDashName,
  'medic_drone' => tr.chipMedicDroneName,
  'dome_generator' => tr.chipDomeGeneratorName,
  'repair_kit' => tr.chipRepairKitName,
  'nanobots' => tr.chipNanobotsName,
  'tactical_reload' => tr.chipTacticalReloadName,
  'resonance' => tr.chipResonanceName,
  'wildcard' => tr.chipWildcardName,
  'adrenaline' => tr.chipAdrenalineName,
  'ricochet' => tr.chipRicochetName,
  'voltaic_arc' => tr.chipVoltaicArcName,
  'homing_rocket' => tr.chipHomingRocketName,
  'c4' => tr.chipC4Name,
  'tnt' => tr.chipTntName,
  'assisted_aim' => tr.chipAssistedAimName,
  'hologram' => tr.chipHologramName,
  'spear' => tr.chipSpearName,
  'energy_cannon' => tr.chipEnergyCannonName,
  'polearm' => tr.chipPolearmName,
  'bug' => tr.chipBugName,
  'whisper' => tr.chipWhisperName,
  'execution_shot' => tr.chipExecutionShotName,
  'stacking_round' => tr.chipStackingRoundName,
  'static_discharge' => tr.chipStaticDischargeName,
  'conductor' => tr.chipConductorName,
  'quantum_anchor' => tr.chipQuantumAnchorName,
  'network_surge' => tr.chipNetworkSurgeName,
  'sweep_laser' => tr.chipSweepLaserName,
  'detonator' => tr.chipDetonatorName,
  'gravity_grenade' => tr.chipGravityGrenadeName,
  'parry' => tr.chipParryName,
  'acrobatic_leap' => tr.chipAcrobaticLeapName,
  'vampire_blade' => tr.chipVampireBladeName,
  'ammo_kit' => tr.chipAmmoKitName,
  'recycle_capsule' => tr.chipRecycleCapsuleName,
  'reserve_battery' => tr.chipReserveBatteryName,
  'stabilizer' => tr.chipStabilizerName,
  'emergency_syringe' => tr.chipEmergencySyringeName,
  'freeze_spray' => tr.chipFreezeSprayName,
  'repair_platform' => tr.chipRepairPlatformName,
  'charge_pad' => tr.chipChargePadName,
  'retreat_order' => tr.chipRetreatOrderName,
  'pattern_reading' => tr.chipPatternReadingName,
  _ => id,
};

/// Description shown for the card [id]; the upgraded one if [upgraded]
/// and its upgrade changes it.
String chipDescription(String id, {bool upgraded = false}) =>
    (upgraded ? _upgradedDescription(id) : null) ?? _baseDescription(id);

String _baseDescription(String id) => switch (id) {
  'shot' => tr.chipShotDesc,
  'cannon' => tr.chipCannonDesc,
  'smg' => tr.chipSmgDesc,
  'shotgun' => tr.chipShotgunDesc,
  'vshot' => tr.chipVShotDesc,
  'melta' => tr.chipMeltaDesc,
  'missile' => tr.chipMissileDesc,
  'baton' => tr.chipBatonDesc,
  'sword' => tr.chipSwordDesc,
  'shoulder_bash' => tr.chipShoulderBashDesc,
  'energy_whip' => tr.chipEnergyWhipDesc,
  'seismic_hammer' => tr.chipSeismicHammerDesc,
  'grenade' => tr.chipGrenadeDesc,
  'incendiary_grenade' => tr.chipIncendiaryGrenadeDesc,
  'smoke_grenade' => tr.chipSmokeGrenadeDesc,
  'stun_grenade' => tr.chipStunGrenadeDesc,
  'recover' => tr.chipRecoverDesc,
  'atk_boost' => tr.chipAtkBoostDesc,
  'energy_drink' => tr.chipEnergyDrinkDesc,
  'energy_tank' => tr.chipEnergyTankDesc,
  'power_generator' => tr.chipPowerGeneratorDesc,
  'cracker' => tr.chipCrackerDesc,
  'bubble_push' => tr.chipBubblePushDesc,
  'cross_flame' => tr.chipCrossFlameDesc,
  'thunder_lance' => tr.chipThunderLanceDesc,
  'barrier' => tr.chipBarrierDesc,
  'mirror' => tr.chipMirrorDesc,
  'seed_grass' => tr.chipSeedGrassDesc,
  'area_steal' => tr.chipAreaStealDesc,
  'rock' => tr.chipBarricadeDesc,
  'mine' => tr.chipMineDesc,
  'turret' => tr.chipTurretDesc,
  'hook' => tr.chipHookDesc,
  'cryo_grenade' => tr.chipCryoGrenadeDesc,
  'emp' => tr.chipEmpDesc,
  'neural_vine' => tr.chipNeuralVineDesc,
  'laser_sight' => tr.chipLaserSightDesc,
  'overcharge' => tr.chipOverchargeDesc,
  'tractor_beam' => tr.chipTractorBeamDesc,
  'tesla_coil' => tr.chipTeslaCoilDesc,
  'overclock' => tr.chipOverclockDesc,
  'sniper' => tr.chipSniperDesc,
  'incendiary_round' => tr.chipIncendiaryRoundDesc,
  'piercing_shot' => tr.chipPiercingShotDesc,
  'tranq_dart' => tr.chipTranqDartDesc,
  'frag_grenade' => tr.chipFragGrenadeDesc,
  'mortar' => tr.chipMortarDesc,
  'fissure_bomb' => tr.chipFissureBombDesc,
  'fusion_laser' => tr.chipFusionLaserDesc,
  'freeze_ray' => tr.chipFreezeRayDesc,
  'steady_beam' => tr.chipSteadyBeamDesc,
  'dagger' => tr.chipDaggerDesc,
  'thermal_blade' => tr.chipThermalBladeDesc,
  'scythe' => tr.chipScytheDesc,
  'hydraulic_fist' => tr.chipHydraulicFistDesc,
  'fire_turret' => tr.chipFireTurretDesc,
  'minefield' => tr.chipMinefieldDesc,
  'stimulant' => tr.chipStimulantDesc,
  'special_ammo' => tr.chipSpecialAmmoDesc,
  'combat_scan' => tr.chipCombatScanDesc,
  'jammer' => tr.chipJammerDesc,
  'dash' => tr.chipDashDesc,
  'medic_drone' => tr.chipMedicDroneDesc,
  'dome_generator' => tr.chipDomeGeneratorDesc,
  'repair_kit' => tr.chipRepairKitDesc,
  'nanobots' => tr.chipNanobotsDesc,
  'tactical_reload' => tr.chipTacticalReloadDesc,
  'resonance' => tr.chipResonanceDesc,
  'wildcard' => tr.chipWildcardDesc,
  'adrenaline' => tr.chipAdrenalineDesc,
  'ricochet' => tr.chipRicochetDesc,
  'voltaic_arc' => tr.chipVoltaicArcDesc,
  'homing_rocket' => tr.chipHomingRocketDesc,
  'c4' => tr.chipC4Desc,
  'tnt' => tr.chipTntDesc,
  'assisted_aim' => tr.chipAssistedAimDesc,
  'hologram' => tr.chipHologramDesc,
  'spear' => tr.chipSpearDesc,
  'energy_cannon' => tr.chipEnergyCannonDesc,
  'polearm' => tr.chipPolearmDesc,
  'bug' => tr.chipBugDesc,
  'whisper' => tr.chipWhisperDesc,
  'execution_shot' => tr.chipExecutionShotDesc,
  'stacking_round' => tr.chipStackingRoundDesc,
  'static_discharge' => tr.chipStaticDischargeDesc,
  'conductor' => tr.chipConductorDesc,
  'quantum_anchor' => tr.chipQuantumAnchorDesc,
  'network_surge' => tr.chipNetworkSurgeDesc,
  'sweep_laser' => tr.chipSweepLaserDesc,
  'detonator' => tr.chipDetonatorDesc,
  'gravity_grenade' => tr.chipGravityGrenadeDesc,
  'parry' => tr.chipParryDesc,
  'acrobatic_leap' => tr.chipAcrobaticLeapDesc,
  'vampire_blade' => tr.chipVampireBladeDesc,
  'ammo_kit' => tr.chipAmmoKitDesc,
  'recycle_capsule' => tr.chipRecycleCapsuleDesc,
  'reserve_battery' => tr.chipReserveBatteryDesc,
  'stabilizer' => tr.chipStabilizerDesc,
  'emergency_syringe' => tr.chipEmergencySyringeDesc,
  'freeze_spray' => tr.chipFreezeSprayDesc,
  'repair_platform' => tr.chipRepairPlatformDesc,
  'charge_pad' => tr.chipChargePadDesc,
  'retreat_order' => tr.chipRetreatOrderDesc,
  'pattern_reading' => tr.chipPatternReadingDesc,
  _ => '',
};

String? _upgradedDescription(String id) => switch (id) {
  'smg' => tr.chipSmgUpDesc,
  'baton' => tr.chipBatonUpDesc,
  'stun_grenade' => tr.chipStunGrenadeUpDesc,
  'smoke_grenade' => tr.chipSmokeGrenadeUpDesc,
  'recover' => tr.chipRecoverUpDesc,
  'atk_boost' => tr.chipAtkBoostUpDesc,
  'power_generator' => tr.chipPowerGeneratorUpDesc,
  'bubble_push' => tr.chipBubblePushUpDesc,
  'barrier' => tr.chipBarrierUpDesc,
  'mirror' => tr.chipMirrorUpDesc,
  'area_steal' => tr.chipAreaStealUpDesc,
  'rock' => tr.chipBarricadeUpDesc,
  'mine' => tr.chipMineUpDesc,
  'turret' => tr.chipTurretUpDesc,
  'laser_sight' => tr.chipLaserSightUpDesc,
  'tractor_beam' => tr.chipTractorBeamUpDesc,
  'tesla_coil' => tr.chipTeslaCoilUpDesc,
  'tranq_dart' => tr.chipTranqDartUpDesc,
  'fire_turret' => tr.chipFireTurretUpDesc,
  'minefield' => tr.chipMinefieldUpDesc,
  'stimulant' => tr.chipStimulantUpDesc,
  'special_ammo' => tr.chipSpecialAmmoUpDesc,
  'combat_scan' => tr.chipCombatScanUpDesc,
  'medic_drone' => tr.chipMedicDroneUpDesc,
  'dome_generator' => tr.chipDomeGeneratorUpDesc,
  'repair_kit' => tr.chipRepairKitUpDesc,
  'nanobots' => tr.chipNanobotsUpDesc,
  'stacking_round' => tr.chipStackingRoundUpDesc,
  'ammo_kit' => tr.chipAmmoKitUpDesc,
  'emergency_syringe' => tr.chipEmergencySyringeUpDesc,
  'charge_pad' => tr.chipChargePadUpDesc,
  'pattern_reading' => tr.chipPatternReadingUpDesc,
  'hologram' => tr.chipHologramUpDesc,
  'assisted_aim' => tr.chipAssistedAimUpDesc,
  'adrenaline' => tr.chipAdrenalineUpDesc,
  _ => null,
};
