import 'package:starcop/ui/theme.dart';

import '../battle/battle_state.dart';
import '../battle/enemies.dart' show EnemyKind;
import '../battle/panels.dart';
import '../grid.dart';
import 'battle_chip.dart';

/// Every card in the game. Ported from the `--cartas` tab of the cart.
abstract final class Chips {
  static const shot = ChipDef(
    id: 'shot',
    name: 'Tiro Rápido',
    description: 'Dispara um projétil.',
    cost: 0,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 5,
    effect: ProjectileEffect(),
  );

  static const cannon = ChipDef(
    id: 'cannon',
    name: 'Tiro Mirado',
    description: 'Dispara um projétil.',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 15,
    effect: ProjectileEffect(),
  );

  static const smg = ChipDef(
    id: 'smg',
    name: 'SMG',
    description: 'Rajada de 3 tiros.',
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
    name: 'Escopeta',
    description: 'Acerta o alvo e o painel atrás.',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: ProjectileEffect(pattern: [GridPos(0, 0), GridPos(1, 0)]),
  );

  static const vShot = ChipDef(
    id: 'vshot',
    name: 'Plasma',
    description: 'Acerta o alvo e as diagonais atrás dele.',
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
    name: 'Melta',
    description: 'Acerta toda a linha à sua frente.',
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
    name: 'Míssil',
    description: 'Explode em cruz no primeiro alvo da linha.',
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
    name: 'Cacetete',
    description: 'Golpe frontal que atordoa por 3 s.',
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
    name: 'Espada',
    description: 'Golpeia a coluna a frente.',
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
    name: 'Ombrada',
    description: 'Golpe frontal que empurra o alvo.',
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
    name: 'Chicote de Energia',
    description: 'Acerta os 2 painéis à frente e puxa quem está no segundo.',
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
    name: 'Martelo Sísmico',
    description: 'Acerta o painel à frente e o racha.',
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
    name: 'Granada',
    description: 'Atira no 3º painel à frente. Uso único.',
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
    name: 'Granada Incendiária',
    description:
        'Atira no 3º painel à frente: centro vira Lava. '
        'Uso único.',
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
    name: 'Granada de Fumaça',
    description: 'Atira no 3º painel à frente: deixa Fumaça. Uso único.',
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
    name: 'Granada Atordoante',
    description: 'Atira no 3º painel à frente: atordoa. Uso único.',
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
    name: 'Primeiros Socorros',
    description: 'Recupera 10 de vida. Uso único.',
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
    name: 'Bala Oca',
    description: 'O próximo ataque causa +10 de dano.',
    cost: 1,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: DamageBoostEffect(10),
    pose: ChipPose.consumo,
  );

  static const energyDrink = ChipDef(
    id: 'energy_drink',
    name: 'Energético',
    description: '+2 de Energia neste turno.',
    cost: 1,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: EnergyBurstEffect(2),
    pose: ChipPose.toss,
  );

  static const energyTank = ChipDef(
    id: 'energy_tank',
    name: 'Tanque de Energia',
    description: '+1 de Energia máxima até o fim da luta. Uso único.',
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
    name: 'Gerador de Energia',
    description:
        'A carga carrega 20% mais rápido até o fim da luta. Uso único.',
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
    name: 'Rachador',
    description: 'Projetil que racha o painel do alvo .',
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
    name: 'Canhão d\'agua',
    description: 'Molha e empurra o alvo.',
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
    name: 'Chama Cruzada',
    description:
        'Lançada no primeiro inimigo da linha, por cima de obstáculos: '
        'explode em cruz.',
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
    name: 'Lança Trovão',
    description: 'Acerta as 3 colunas inimigas da sua linha.',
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
    name: 'Escudo de Energia',
    description: 'Anula o próximo dano. Dura até 5 s.',
    cost: 2,
    family: ChipFamily.equipment,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: BarrierEffect(5 * ticksPerSecond),
    pose: ChipPose.toss,
  );

  static const mirror = ChipDef(
    id: 'mirror',
    name: 'Escudo Refletor',
    description:
        'Escudo no seu painel por 5 s: devolve tiros inimigos com o dobro do dano.',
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
    name: 'Semear Grama',
    description: 'Seus painéis viram Grama por 15 s.',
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
    name: 'Avanço',
    description:
        'Rouba uma coluna inimiga, causa 5 de dano e empurra quem lá estiver.',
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
    name: 'Barricada',
    description: 'Barricada de 40 HP à sua frente. Bloqueia tiros inimigos.',
    cost: 1,
    family: ChipFamily.equipment,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.barricade),
    pose: ChipPose.toss,
  );

  static const mine = ChipDef(
    id: 'mine',
    name: 'Mina',
    description: 'Mina escondida no lado inimigo: 40 de dano.',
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
    name: 'Drone',
    description: 'Drone de 30 HP que atira 5 de dano por segundo por 10 s.',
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
    name: 'Gancho',
    description: 'Puxa o primeiro alvo da linha para a frente e o atordoa.',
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
    name: 'Criogranada',
    description:
        'Atira no 3º painel à frente: molha e centro congela. Uso único.',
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
    name: 'Pulso EMP',
    description: 'Atira no 3º painel à frente: derruba escudos. Uso único.',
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
    name: 'Vinha Neural',
    description: 'Projetil que enraíza o alvo por 3 s.',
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
    name: 'Mira Laser',
    description: 'Marca o primeiro alvo da linha.',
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
    name: 'Sobrecarga',
    description: 'A próxima carta de Ataque conta 2 vezes na corrente.',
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
    name: 'Feixe Trator',
    description: 'Puxa 1 painel todos os inimigos da linha.',
    cost: 2,
    family: ChipFamily.tactical,
    rarity: Rarity.uncommon,
    type: ChipType.support,
    target: ChipTarget.row,
    effect: TractorEffect(),
  );

  static const teslaCoil = ChipDef(
    id: 'tesla_coil',
    name: 'Bobina Tesla',
    description: 'Bobina de 30 HP na frente: causa 5 de dano de energia.',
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
    name: 'Overclock',
    description: 'A próxima carta é usada 2 vezes. Uso único.',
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
    name: 'Rifle de Precisão',
    description:
        'Dispare um projetil; +15 se o alvo estiver na coluna do fundo.',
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
    name: 'Bala Incendiária',
    description: 'Dispare um projetil que incendeia o alvo.',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 10,
    effect: StatusShotEffect(Status.burning, burnTicks),
  );

  static const piercingShot = ChipDef(
    id: 'piercing_shot',
    name: 'Tiro Perfurante',
    description: 'Dispare um projetil que atravessa alvos.',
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
    name: 'Dardo Tranquilizante',
    description: 'Dispare um projetil que atordoa o alvo.',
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
    name: 'Granada Frag.',
    description:
        'Atira no 3º painel à frente: explode num quadrado 3x3. Uso único.',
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
    name: 'Morteiro',
    description: 'Bombardeia a coluna do fundo. Uso único.',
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
    name: 'Bomba de Fissura',
    description: 'Atira no 3º painel à frente: racha a coluna. Uso único.',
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
    name: 'Laser de Fusão',
    description:
        'Laser que atravessa toda a linha; o painel do primeiro alvo vira Lava.',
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
    name: 'Raio Congelante',
    description: 'Raio que molha o alvo e congela seu painél',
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
    name: 'Feixe Contínuo',
    description: 'Feixe Contínuo de energia.',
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
    name: 'Adaga',
    description: 'Golpe frontal.',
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
    name: 'Lâmina Térmica',
    description: 'Golpeia a coluna a frente e incendeia os alvos.',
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
    name: 'Foice',
    description: 'Golpeia os 2 painéis diagonais à frente.',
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
    name: 'Punho Hidráulico',
    description: 'Golpe frontal que empurra o alvo 3 painéis.',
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
    name: 'Torre Incendiária',
    description:
        'Torre de 30 HP que causa 5 de dano a cada 2 s por 10 s; '
        'alvos são incendiados.',
    cost: 2,
    family: ChipFamily.equipment,
    rarity: Rarity.uncommon,
    type: ChipType.attack,
    target: ChipTarget.self,
    effect: SpawnObstacleEffect(ObstacleKind.turret, status: Status.burning),
  );

  static const minefield = ChipDef(
    id: 'minefield',
    name: 'Campo Minado',
    description: '2 minas escondidas no lado inimigo: 25 de dano cada.',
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
    name: 'Estimulante',
    description: '+3 de Energia neste turno. Uso único.',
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
    name: 'Munição Especial',
    description:
        'Suas cartas de Projétil causam +3 de dano até o fim da luta. Uso '
        'único.',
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
    name: 'Análise de Combate',
    description: 'Marca todos os inimigos por 3 s: cada acerto causa +5.',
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
    name: 'Interferência',
    description: 'Atordoa todos os inimigos por 3 s.',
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
    name: 'Investida',
    description: 'Avança até a frente do seu lado e golpeia o painel à frente.',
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
    name: 'Drone Médico',
    description: 'Drone de 20 HP que cura 2 de vida por segundo por 8 s.',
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
    name: 'Gerador de Domo',
    description: 'Anula os 3 próximos danos. Dura até 10 s.',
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
    name: 'Kit de Reparos',
    description: 'Recupera 5 de vida e remove os status negativos. Uso único.',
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
    name: 'Nanobots',
    description: 'Regenera 1 de vida por segundo por 15 s. Uso único.',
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
    name: 'Recarga Tática',
    description: 'Compra 2 cartas (máximo 7 cartas).',
    cost: 1,
    family: ChipFamily.tactical,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: DrawEffect(2),
    pose: ChipPose.toss,
  );

  static const resonance = ChipDef(
    id: 'resonance',
    name: 'Pulso Ressonante',
    description: 'Projetil de energia: dano extra pela posição na corrente.',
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
    name: 'Coringa',
    description:
        'A próxima carta de Ataque conta como da família da corrente atual.',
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
    name: 'Adrenalina',
    description: 'Os 3 próximos ataques causam +5 de dano. Uso único.',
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
    name: 'Ricochete',
    description: 'Atira um projétil que rebate em um alvo aleatório.',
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
    name: 'Arco Voltaico',
    description:
        'Projétil de energia que salta para um inimigo adjacente ao alvo',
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
    name: 'Foguete Teleguiado',
    description:
        'Acerta alvo com menos vida; explode em cruz. '
        'Uso único.',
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
    name: 'Carga C4',
    description:
        'Gruda no primeiro inimigo da linha e explode em cruz 3 s depois. '
        'Uso único.',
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
    name: 'TNT',
    description:
        'Lançada uma tnt no 3º painel à frente, que explode 2 s depois. Uso único.',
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
    name: 'Mira Assistida',
    description:
        'O próximo tiro acerta o alvo com menos vida, em qualquer linha.',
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
    name: 'Holograma',
    description: 'Isca de 40 HP no seu painel por 5 s: Atrai inimigos.',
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
    name: 'Lança',
    description:
        'Lança que empurra o alvo e crava no chão bloqueando movimentos inimigos.',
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
    name: 'Canhão de braço',
    description: 'Projetil de energia.',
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
    name: 'Arma de Haste',
    description:
        'Golpeia os 2 painéis à frente e empurra o alvo que estiver no segundo painel.',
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
    name: 'Bug',
    description: 'Não faz nada.',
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
    name: 'Sussurro',
    description: 'Ao ser comprada, causa 2 de dano em você.',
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
    name: 'Tiro de Execução',
    description:
        'Dispara um projetil; +20 de dano se o alvo estiver abaixo de 30% da vida.',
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
    name: 'Tiro Contínuo',
    description:
        'Dispara um projetil. +5 de dano em todas as copias desta carta.',
    cost: 1,
    family: ChipFamily.projectile,
    type: ChipType.attack,
    target: ChipTarget.row,
    damage: 5,
    effect: StackingShotEffect(5),
  );

  static const staticDischarge = ChipDef(
    id: 'static_discharge',
    name: 'Descarga Estática',
    description:
        'Dispara um projetil de energia; se o alvo estiver Molhado, '
        'atordoa por 1 s.',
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
    name: 'Condutor',
    description:
        'Projetil de energia; se o alvo estiver Molhado, salta para todos os alvos molhados.',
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
    name: 'Ancoragem Quântica',
    description:
        'Dispara um projetil de energia; um alvo Etéreo atingido fica sólido '
        'por 3 s.',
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
    name: 'Sobrecarga de Rede',
    description: 'Atinge todas as Máquinas da arena.',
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
    name: 'Laser de Varredura',
    description: 'Dispara laseres nos primeiros alvos das 3 linhas.',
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
    name: 'Detonador',
    description:
        'Cada inimigo Queimando leva o dano da carta e deixa de queimar.',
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
    name: 'Granada Grav.',
    description:
        'Atira no 3º painel à frente: atrai os alvos para o centro. Uso único.',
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
    name: 'Aparar',
    description:
        'Por 3 s, apara todo ataque e revida no primeiro inimigo da sua linha.',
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
    name: 'Salto Acrobático',
    description: 'Golpeia o painel à frente e recua 1 painel.',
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
    name: 'Lâmina Vampírica',
    description: 'Golpe frontal que cura metade do dano causado.',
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
    name: 'Kit de Munição',
    description: 'Põe 2 Tiros Rápidos na mão, nesta luta. Uso único.',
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
    name: 'Reciclagem',
    description:
        'A última carta usada volta do descarte para a mão. Uso único.',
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
    name: 'Bateria Reserva',
    description:
        'A Energia que sobrar neste turno passa para a próxima. Uso único.',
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
    name: 'Estabilizador',
    description: 'As cartas da próxima mão custam 1 a menos. Uso único.',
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
    name: 'Seringa Emergêncial',
    description:
        'Cura 25 de vida se você estiver abaixo de 30% da vida; senão, '
        'cura 5. Uso único.',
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
    name: 'Nitrogenio Líq.',
    description: 'Os painéis a sua frente congelam.',
    cost: 1,
    family: ChipFamily.equipment,
    type: ChipType.support,
    target: ChipTarget.self,
    effect: EnemyRowPanelEffect(PanelState.ice),
    pose: ChipPose.toss,
  );

  static const repairPlatform = ChipDef(
    id: 'repair_platform',
    name: 'Plataforma de Reparo',
    description: 'Restaura os painéis do seu lado.',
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
    name: 'Placa de Recarga',
    description:
        'Seu painel enche a carga 50% mais rápido enquanto você estiver '
        'nele, por 10 s.',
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
    name: 'Intimidar',
    description: 'Empurra todos os inimigos 1 painel para trás.',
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
    name: 'Leitura de Padrão',
    description: 'Por 5 s, você leva metade do dano.',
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
    String? description,
    ChipEffect? effect,
  }) => ChipDef(
    id: base.id,
    name: '${base.name}+',
    description: description ?? base.description,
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
      _up(smg, description: 'Rajada de 4 tiros.', effect: const BurstEffect(4)),
      _up(shotgun, damage: 15),
      _up(vShot, damage: 15),
      _up(melta, damage: 15),
      _up(missile, damage: 20),
      _up(
        baton,
        damage: 15,
        description: 'Golpeia a coluna à frente e atordoa por 4 s.',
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
        description: 'Atira no 3º painel à frente: atordoa por 4 s. Uso único.',
        effect: const GrenadeEffect(stunTicks: 4 * ticksPerSecond),
      ),
      _up(
        smokeGrenade,
        description:
            'Atira no 3º painel à frente: deixa Fumaça por 15 s. Uso único.',
        effect: const GrenadeEffect(smokeTicks: 15 * ticksPerSecond),
      ),
      _up(
        recover,
        description: 'Recupera 15 de vida. Uso único.',
        effect: const HealEffect(15),
      ),
      _up(
        atkBoost,
        description: 'O próximo ataque causa +20 de dano.',
        effect: const DamageBoostEffect(20),
      ),
      _up(energyDrink, cost: 0),
      _up(energyTank, cost: 1),
      _up(
        powerGenerator,
        description:
            'A carga carrega 30% mais rápido até o fim da luta. Uso único.',
        effect: const GaugeSpeedEffect(30),
      ),
      _up(cracker, damage: 30),
      _up(
        bubblePush,
        damage: 15,
        description: 'Molha e empurra o alvo 2 painéis.',
        effect: const PushEffect(2, status: Status.wet),
      ),
      _up(crossFlame, damage: 20),
      _up(thunderLance, cost: 1),
      _up(
        barrier,
        description: 'Anula o próximo dano. Dura até 8 s.',
        effect: const BarrierEffect(8 * ticksPerSecond),
      ),
      _up(
        mirror,
        description:
            'Escudo no seu painel por 8 s: devolve tiros inimigos com o dobro do dano.',
        effect: const SpawnObstacleEffect(
          ObstacleKind.reflector,
          amount: 8 * ticksPerSecond,
        ),
      ),
      _up(seedGrass, cost: 0),
      _up(
        areaSteal,
        description:
            'Rouba uma coluna inimiga, causa 10 de dano e empurra quem lá estiver.',
        effect: const AreaStealEffect(15 * ticksPerSecond, hitDamage: 10),
      ),
      _up(
        barricade,
        description:
            'Barricada de 60 HP à sua frente. Bloqueia tiros inimigos.',
        effect: const SpawnObstacleEffect(ObstacleKind.barricade, amount: 60),
      ),
      _up(
        mine,
        description: 'Mina escondida no lado inimigo: 60 de dano.',
        effect: const SpawnObstacleEffect(ObstacleKind.mine, amount: 60),
      ),
      _up(
        turret,
        description: 'Drone de 30 HP que atira 5 de dano por segundo por 15 s.',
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
        description: 'Marca o primeiro alvo da linha por 8 s.',
        effect: const StatusShotEffect(Status.marked, 8 * ticksPerSecond),
      ),
      _up(overcharge, cost: 0),
      _up(
        tractorBeam,
        description: 'Puxa 2 painéis todos os inimigos da linha.',
        effect: const TractorEffect(steps: 2),
      ),
      _up(
        teslaCoil,
        description:
            'Bobina de 30 HP na frente: causa 5 de dano de energia por 12 s.',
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
        description: 'Dispare um projetil que atordoa o alvo por 4 s.',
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
        description:
            'Torre de 30 HP que causa 5 de dano a cada 2 s por 15 s; '
            'alvos são incendiados.',
        effect: const SpawnObstacleEffect(
          ObstacleKind.turret,
          amount: 15 * ticksPerSecond,
          status: Status.burning,
        ),
      ),
      _up(
        minefield,
        description: '3 minas escondidas no lado inimigo: 25 de dano cada.',
        effect: const SpawnObstacleEffect(
          ObstacleKind.mine,
          amount: 25,
          count: 3,
        ),
      ),
      _up(
        stimulant,
        description: '+4 de Energia neste turno. Uso único.',
        effect: const EnergyBurstEffect(4),
      ),
      _up(
        specialAmmo,
        description:
            'Suas cartas de Projétil causam +5 de dano até o fim da luta. Uso '
            'único.',
        effect: const ProjectileBonusEffect(5),
      ),
      _up(
        combatScan,
        description: 'Marca todos os inimigos por 5 s: cada acerto causa +5.',
        effect: const StatusAllEffect(Status.marked, 5 * ticksPerSecond),
      ),
      _up(jammer, cost: 0),
      _up(dash, damage: 25),
      _up(
        medicDrone,
        description: 'Drone de 20 HP que cura 2 de vida por segundo por 12 s.',
        effect: const SpawnObstacleEffect(
          ObstacleKind.medic,
          amount: 12 * ticksPerSecond,
        ),
      ),
      _up(
        domeGenerator,
        description: 'Anula os 4 próximos danos. Dura até 10 s.',
        effect: const BarrierEffect(10 * ticksPerSecond, charges: 4),
      ),
      _up(
        repairKit,
        description:
            'Recupera 10 de vida e remove os status negativos. Uso único.',
        effect: const CleanseEffect(10),
      ),
      _up(
        nanobots,
        description: 'Regenera 1 de vida por segundo por 20 s. Uso único.',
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
      _up(
        stackingRound,
        description:
            'Dispara um projetil. +8 de dano em todas as copias desta carta.',
        effect: const StackingShotEffect(8),
      ),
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
      _up(
        ammoKit,
        description: 'Põe 3 Tiros Rápidos na mão, nesta luta. Uso único.',
        effect: const AddCardsEffect('shot', 3),
      ),
      _up(recycleCapsule, cost: 0),
      _up(reserveBattery, cost: 0),
      _up(stabilizer, cost: 0),
      _up(
        emergencySyringe,
        description:
            'Cura 35 de vida se você estiver abaixo de 30% da vida; senão, '
            'cura 8. Uso único.',
        effect: const EmergencyHealEffect(urgent: 35, normal: 8),
      ),
      _up(freezeSpray, cost: 0),
      _up(repairPlatform, cost: 0),
      _up(
        chargePad,
        description:
            'Seu painel enche a carga 50% mais rápido enquanto você estiver '
            'nele, por 15 s.',
        effect: const ChargePadEffect(15 * ticksPerSecond),
      ),
      _up(retreatOrder, cost: 0),
      _up(
        patternReading,
        description: 'Por 8 s, você leva metade do dano.',
        effect: const GuardEffect(8 * ticksPerSecond),
      ),
      _up(
        hologram,
        description: 'Isca de 40 HP no seu painel por 8 s: Atrai inimigos.',
        effect: const SpawnObstacleEffect(
          ObstacleKind.decoy,
          amount: 8 * ticksPerSecond,
        ),
      ),
      _up(
        assistedAim,
        description:
            'Os 2 próximos tiros acertam o alvo com menos vida, em qualquer '
            'linha.',
        effect: const HomingEffect(2),
      ),
      _up(
        adrenaline,
        description: 'Os 3 próximos ataques causam +8 de dano. Uso único.',
        effect: const AttackChargesEffect(3, 8),
      ),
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

  /// The decks a new run can start with, picked after "Novo jogo".
  static const starterDecks = [
    /*  StarterDeck(
      name: 'teste e animação',
      tagline: 'Testar animações das cartas.',
      cards: [
        (sniper, 2),
        (medicDrone, 2),
        (homingRocket, 2),
        (laserSight, 1),
        (neuralVine, 1),
        (mortar, 1),
        (seismicHammer, 1),
      ],
    ),
    */
    StarterDeck(
      name: 'Kit Padrão',
      tagline: 'Esteja equipado e preparado para qualquer desafio.',
      cards: [
        (shotgun, 2),
        (cannon, 2),
        (baton, 2),
        (hook, 1),
        (freezeRay, 1),
        (melta, 1),
        (grenade, 1),
      ],
    ),
    StarterDeck(
      name: 'Projéteis',
      tagline: 'Encare seus inimigos com puro poder de fogo.',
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
      name: 'Corpo-a-corpo',
      tagline: 'Enfrente seus inimigos cara a cara.',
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
      name: 'Energia',
      tagline: 'Cause dano em área e atrapalhe seus inimigos.',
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
      name: 'Explosivos',
      tagline: 'Exploda seus problemas.',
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
  const StarterDeck({
    required this.name,
    required this.tagline,
    required this.cards,
  });

  final String name;
  final String tagline;
  final List<(ChipDef, int)> cards;

  /// Fresh copies for a new run.
  List<ChipCard> build() => [
    for (final (def, count) in cards)
      for (var i = 0; i < count; i++) ChipCard(def),
  ];
}
