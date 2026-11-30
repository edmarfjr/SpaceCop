import '../../l10n/l10n.dart';
import '../battle/battle_state.dart';
import '../battle/enemies.dart';
import '../chips/battle_chip.dart';
import '../chips/chip_library.dart';
import '../grid.dart';
import 'run_state.dart';

enum RelicKind {
  /// Works on the map, shop or energy.
  global,

  /// Hooks into battles.
  combat,
}

/// Passive item kept for the whole run. Every hook is optional and called
/// by the [BattleState] (or read by the [RunState]) when it applies.
class RelicDef {
  const RelicDef({
    required this.id,
    required this.kind,
    this.rarity = Rarity.common,
    this.onBattleStart,
    this.modifyDamage,
    this.onCollision,
    this.onChainComplete,
    this.onHandRefill,
    this.modifyHit,
    this.onHit,
    this.onChipUsed,
    this.maxHp = 0,
    this.onPickup,
  });

  final String id;
  String get name => relicName(id);
  String get description => relicDescription(id);
  final RelicKind kind;

  /// How often it is offered and its shop price.
  final Rarity rarity;

  /// Max HP gained (or lost) when the relic is taken.
  final int maxHp;

  /// What happens once, when the relic is taken: choices go to
  /// [RunState.pending].
  final void Function(RunState run)? onPickup;

  final void Function(BattleState battle)? onBattleStart;

  /// Adjusts the damage of [chip], which the player is about to use.
  final int Function(BattleState battle, ChipDef chip, int damage)?
  modifyDamage;

  /// Adjusts the damage multiplier of a hit of [family] on [target], after
  /// the enemy kind (0 = the hit passes through).
  final double Function(
    BattleState battle,
    EnemyFighter target,
    ChipFamily family,
    double multiplier,
  )?
  modifyHit;

  /// A hit of [family] landed on [target], before its statuses react.
  final void Function(
    BattleState battle,
    EnemyFighter target,
    ChipFamily family,
  )?
  onHit;

  /// [chip] was used and paid for.
  final void Function(BattleState battle, ChipDef chip)? onChipUsed;

  /// A collision the player caused (push, pull).
  final void Function(BattleState battle, Collision collision)? onCollision;

  /// A 3-chip chain was completed.
  final void Function(BattleState battle)? onChainComplete;

  /// The gauge filled and a new hand was drawn.
  final void Function(BattleState battle)? onHandRefill;
}

void _extraEnergy(BattleState battle) => battle.energyMax++;

void _peekTop(BattleState battle) =>
    battle.peekOpen = battle.deck.peek(2).isNotEmpty;

/// The player's front column in its row: they can't step onto the next
/// panel ahead (neutral ones count as theirs), even after Roubo de Área
/// moved the line.
int _frontLine(BattleState battle, ChipDef chip, int damage) =>
    !canStand(
      Team.player,
      battle.ownerAt(battle.player.pos + const GridPos(1, 0)),
    )
    ? (damage * 1.2).round()
    : damage;

void _hardCrash(BattleState battle, Collision collision) {
  collision
    ..damage += 20
    ..stunTicks += ticksPerSecond;
}

void _fastGauge(BattleState battle) => battle.boostNextGauge = true;

int _piercingAmmo(BattleState battle, ChipDef chip, int damage) =>
    chip.family == ChipFamily.projectile && damage > 0 ? damage + 3 : damage;

int _doubleCharge(BattleState battle, ChipDef chip, int damage) =>
    chip.family == ChipFamily.explosive && damage > 0 ? damage + 5 : damage;

void _refundProjectile(BattleState battle, ChipDef chip) {
  if (chip.family != ChipFamily.projectile || battle.projectileRefunded) {
    return;
  }
  battle
    ..energy += chip.cost
    ..projectileRefunded = true;
}

void _symbiote(BattleState battle, ChipDef chip) {
  if (chip.family == ChipFamily.consumable) battle.heal(5);
}

void _superconduct(BattleState battle, EnemyFighter target, ChipFamily family) {
  if (family == ChipFamily.energy && target.has(Status.wet)) {
    target.applyStatus(Status.stunned, ticksPerSecond);
  }
}

int _abyssLink(BattleState battle, ChipDef chip, int damage) =>
    chip.exhaust && damage > 0 ? damage + 10 : damage;

double _monoBlade(
  BattleState battle,
  EnemyFighter target,
  ChipFamily family,
  double multiplier,
) => family == ChipFamily.melee && target.has(Status.stunned)
    ? multiplier * 1.5
    : multiplier;

double _decoder(
  BattleState battle,
  EnemyFighter target,
  ChipFamily family,
  double multiplier,
) => target.def.kind == EnemyKind.machine ? multiplier * 1.25 : multiplier;

double _phaseTuner(
  BattleState battle,
  EnemyFighter target,
  ChipFamily family,
  double multiplier,
) => family == ChipFamily.projectile && target.phased ? 0.5 : multiplier;

void _armorPlate(BattleState battle) =>
    battle.spawnObstacle(ObstacleKind.barricade, null);

void _jumpPack(RunState run) => run.jumps += Relics.jumpCount;

void _cloner(RunState run) => run.pending.add(
  DeckPickStep(
    tr.relicClonerPickTitle,
    (run, card) => run.deck.add(ChipCard(card.def)),
  ),
);

void _dataBank(RunState run) => run.pending.addAll([
  for (var i = 1; i <= Relics.dataBankRewards; i++)
    CardRewardStep(
      tr.relicDataBankRewardTitle(i, Relics.dataBankRewards),
      run.rollRewards(3),
    ),
]);

void _dataForge(RunState run) => run.pending.add(
  DeckMultiPickStep(tr.relicDataForgePickTitle, 3, (run, cards) {
    for (final card in cards) {
      final def = run.transformed(card.def);
      run.replace(card, Chips.upgradeOf(def) ?? def);
    }
  }),
);

void _incinerator(RunState run) => run.pending.addAll([
  for (var i = 1; i <= 2; i++)
    DeckPickStep(
      tr.relicIncineratorPickTitle(i, 2),
      (run, card) => run.deck.remove(card),
    ),
]);

void _supplyCrate(RunState run) {
  run.gainCredits(Relics.crateCredits);
  final upgradeable = run.upgradeable;
  if (upgradeable.isNotEmpty) {
    run.upgrade(upgradeable[run.random.nextInt(upgradeable.length)]);
  }
  run.pending.add(CardRewardStep(Relics.supplyCrate.name, run.rollRewards(3)));
}

void _printer(BattleState battle) {
  final pool = Chips.all;
  battle.addTemporaryCard(pool[battle.random.nextInt(pool.length)]);
}

void _humidifier(BattleState battle) {
  for (final enemy in battle.enemies) {
    enemy.applyStatus(Status.wet, wetTicks);
  }
}

abstract final class Relics {
  static const extraBattery = RelicDef(
    id: 'extra_battery',
    kind: RelicKind.global,
    rarity: Rarity.rare,
    onBattleStart: _extraEnergy,
  );

  static const sortedFolder = RelicDef(
    id: 'sorted_folder',
    kind: RelicKind.global,
    rarity: Rarity.uncommon,
    onHandRefill: _peekTop,
  );

  static const memberCard = RelicDef(
    id: 'member_card',
    kind: RelicKind.global,
    rarity: Rarity.uncommon,
  );

  static const frontLine = RelicDef(
    id: 'front_line',
    kind: RelicKind.combat,
    modifyDamage: _frontLine,
  );

  static const collisionCore = RelicDef(
    id: 'collision_core',
    kind: RelicKind.combat,
    onCollision: _hardCrash,
  );

  static const chainTrigger = RelicDef(
    id: 'chain_trigger',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
    onChainComplete: _fastGauge,
  );

  static const iceBoots = RelicDef(id: 'ice_boots', kind: RelicKind.combat);

  static const piercingAmmo = RelicDef(
    id: 'piercing_ammo',
    kind: RelicKind.combat,
    modifyDamage: _piercingAmmo,
  );

  static const extendedMag = RelicDef(
    id: 'extended_mag',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
    onChipUsed: _refundProjectile,
  );

  static const doubleCharge = RelicDef(
    id: 'double_charge',
    kind: RelicKind.combat,
    modifyDamage: _doubleCharge,
  );

  /// Read by the battle where an Explosivo lands.
  static const shortFuse = RelicDef(
    id: 'short_fuse',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
  );

  static const superconductor = RelicDef(
    id: 'superconductor',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
    onHit: _superconduct,
  );

  /// Read by the battle on each refill.
  static const capacitor = RelicDef(
    id: 'capacitor',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// Read by the battle on each melee hit.
  static const servoArm = RelicDef(
    id: 'servo_arm',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
  );

  static const monoBlade = RelicDef(
    id: 'mono_blade',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
    modifyHit: _monoBlade,
  );

  /// Read by the battle when it places gear.
  static const engineeringKit = RelicDef(
    id: 'engineering_kit',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
  );

  static const armorPlate = RelicDef(
    id: 'armor_plate',
    kind: RelicKind.combat,
    onBattleStart: _armorPlate,
  );

  /// Read by the battle when the player is hit.
  static const armor = RelicDef(
    id: 'armor',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// Read by the battle when a single-use card is used.
  static const tacticalPack = RelicDef(
    id: 'tactical_pack',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  static const symbiote = RelicDef(
    id: 'symbiote',
    kind: RelicKind.combat,
    onChipUsed: _symbiote,
  );

  static const phaseTuner = RelicDef(
    id: 'phase_tuner',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
    modifyHit: _phaseTuner,
  );

  static const decoder = RelicDef(
    id: 'decoder',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
    modifyHit: _decoder,
  );

  /// Read by the run when it rolls rewards.
  static const luckyChip = RelicDef(
    id: 'lucky_chip',
    kind: RelicKind.global,
    rarity: Rarity.rare,
  );

  // Max HP.

  static const fieldRation = RelicDef(
    id: 'field_ration',
    kind: RelicKind.global,
    maxHp: 5,
  );

  static const kevlarVest = RelicDef(
    id: 'kevlar_vest',
    kind: RelicKind.global,
    maxHp: 8,
  );

  static const bionicHeart = RelicDef(
    id: 'bionic_heart',
    kind: RelicKind.global,
    rarity: Rarity.uncommon,
    maxHp: 12,
  );

  static const syntheticMarrow = RelicDef(
    id: 'synthetic_marrow',
    kind: RelicKind.global,
    rarity: Rarity.rare,
    maxHp: 16,
  );

  // Taken once: they act when picked up.

  /// Read by the map through [RunState.jumps].
  static const jumpPack = RelicDef(
    id: 'jump_pack',
    kind: RelicKind.global,
    rarity: Rarity.rare,
    onPickup: _jumpPack,
  );

  static const jumpCount = 3;

  static const quantumCloner = RelicDef(
    id: 'quantum_cloner',
    kind: RelicKind.global,
    rarity: Rarity.uncommon,
    onPickup: _cloner,
  );

  static const dataBank = RelicDef(
    id: 'data_bank',
    kind: RelicKind.global,
    rarity: Rarity.rare,
    onPickup: _dataBank,
  );

  static const dataBankRewards = 5;

  static const dataForge = RelicDef(
    id: 'data_forge',
    kind: RelicKind.global,
    rarity: Rarity.rare,
    onPickup: _dataForge,
  );

  static const incinerator = RelicDef(
    id: 'incinerator',
    kind: RelicKind.global,
    rarity: Rarity.uncommon,
    onPickup: _incinerator,
  );

  static const supplyCrate = RelicDef(
    id: 'supply_crate',
    kind: RelicKind.global,
    maxHp: 5,
    onPickup: _supplyCrate,
  );

  static const crateCredits = 50;

  static const printer3d = RelicDef(
    id: 'printer_3d',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
    onBattleStart: _printer,
  );

  // Boss relics: offered only by a boss's spoils, a strong bonus with a
  // drawback.

  /// Read by the campfire.
  static const unstableReactor = RelicDef(
    id: 'unstable_reactor',
    kind: RelicKind.global,
    onBattleStart: _extraEnergy,
  );

  /// Read by the run when it rolls a battle's spoils.
  static const etCrown = RelicDef(
    id: 'et_crown',
    kind: RelicKind.global,
    onBattleStart: _extraEnergy,
  );

  /// Read by the battle when the player moves.
  static const heavyExoskeleton = RelicDef(
    id: 'heavy_exoskeleton',
    kind: RelicKind.combat,
    onBattleStart: _extraEnergy,
  );

  /// Read by the battle when it draws a hand and fills the gauge.
  static const neuralImplant = RelicDef(
    id: 'neural_implant',
    kind: RelicKind.combat,
  );

  /// Read by the run when it gains Créditos.
  static const armoredVault = RelicDef(
    id: 'armored_vault',
    kind: RelicKind.global,
    onBattleStart: _extraEnergy,
  );

  /// Read by the battle screen, which draws the bars.
  static const combatVisor = RelicDef(
    id: 'combat_visor',
    kind: RelicKind.combat,
    maxHp: -15,
  );

  static const boss = [
    unstableReactor,
    etCrown,
    heavyExoskeleton,
    neuralImplant,
    armoredVault,
    combatVisor,
  ];

  // Comum.

  /// Read by the run when a battle is won.
  static const medKit = RelicDef(id: 'med_kit', kind: RelicKind.global);

  /// Read by the battle when the player is hit.
  static const helmet = RelicDef(id: 'helmet', kind: RelicKind.combat);

  /// Read by the battle when it prices a card.
  static const quickHolster = RelicDef(
    id: 'quick_holster',
    kind: RelicKind.combat,
  );

  // Incomum.

  static const humidifier = RelicDef(
    id: 'humidifier',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
    onBattleStart: _humidifier,
  );

  /// Read by the battle when it sets up the enemies.
  static const extraFuel = RelicDef(
    id: 'extra_fuel',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
  );

  /// Read by the battle when the player is hit.
  static const reactiveSpikes = RelicDef(
    id: 'reactive_spikes',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
  );

  /// Read by the map when a "?" node is entered.
  static const routeRadar = RelicDef(
    id: 'route_radar',
    kind: RelicKind.global,
    rarity: Rarity.uncommon,
  );

  /// Read by the run when it rolls a battle's spoils.
  static const rewardChip = RelicDef(
    id: 'reward_chip',
    kind: RelicKind.global,
    rarity: Rarity.uncommon,
  );

  // Raro.

  /// Elo do Abismo, from the Câmara do Sono Eterno.
  static const abyssLink = RelicDef(
    id: 'abyss_link',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
    modifyDamage: _abyssLink,
  );

  /// Read by the battle when the player falls; spent once used, after a
  /// Núcleo Fênix.
  static const lastBlessing = RelicDef(
    id: 'last_blessing',
    kind: RelicKind.combat,
    rarity: Rarity.uncommon,
  );

  /// Read by the battle when the player falls; spent once used.
  static const phoenixCore = RelicDef(
    id: 'phoenix_core',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// Read by the battle every tick.
  static const escortDrone = RelicDef(
    id: 'escort_drone',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// Read by the battle when a card is used.
  static const doubleTrigger = RelicDef(
    id: 'double_trigger',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// Read by the battle when it sets up the enemies.
  static const elementalAmp = RelicDef(
    id: 'elemental_amp',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// Read by the battle when the player is hit.
  static const absorbPlate = RelicDef(
    id: 'absorb_plate',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// Read by the battle on lava panels.
  static const thermalInsulator = RelicDef(
    id: 'thermal_insulator',
    kind: RelicKind.combat,
    rarity: Rarity.rare,
  );

  /// The relic saved as [id]; null if it no longer exists.
  static RelicDef? byId(String id) =>
      [...all, ...boss, ...events].where((r) => r.id == id).firstOrNull;

  /// Only given by their events, never dropped or sold.
  static const events = [decoder, superconductor, abyssLink, lastBlessing];

  static const all = [
    extraBattery,
    sortedFolder,
    memberCard,
    frontLine,
    collisionCore,
    chainTrigger,
    iceBoots,
    piercingAmmo,
    extendedMag,
    doubleCharge,
    shortFuse,
    capacitor,
    servoArm,
    monoBlade,
    engineeringKit,
    armorPlate,
    armor,
    tacticalPack,
    symbiote,
    phaseTuner,
    luckyChip,
    medKit,
    helmet,
    quickHolster,
    humidifier,
    extraFuel,
    reactiveSpikes,
    routeRadar,
    rewardChip,
    phoenixCore,
    escortDrone,
    doubleTrigger,
    elementalAmp,
    absorbPlate,
    thermalInsulator,
    fieldRation,
    kevlarVest,
    bionicHeart,
    syntheticMarrow,
    jumpPack,
    quantumCloner,
    dataBank,
    dataForge,
    incinerator,
    supplyCrate,
    printer3d,
  ];
}

/// The name of the relic saved as [id], in the current language.
String relicName(String id) => switch (id) {
  'extra_battery' => tr.relicExtraBatteryName,
  'sorted_folder' => tr.relicSortedFolderName,
  'member_card' => tr.relicMemberCardName,
  'front_line' => tr.relicFrontLineName,
  'collision_core' => tr.relicCollisionCoreName,
  'chain_trigger' => tr.relicChainTriggerName,
  'ice_boots' => tr.relicIceBootsName,
  'piercing_ammo' => tr.relicPiercingAmmoName,
  'extended_mag' => tr.relicExtendedMagName,
  'double_charge' => tr.relicDoubleChargeName,
  'short_fuse' => tr.relicShortFuseName,
  'superconductor' => tr.relicSuperconductorName,
  'capacitor' => tr.relicCapacitorName,
  'servo_arm' => tr.relicServoArmName,
  'mono_blade' => tr.relicMonoBladeName,
  'engineering_kit' => tr.relicEngineeringKitName,
  'armor_plate' => tr.relicArmorPlateName,
  'armor' => tr.relicArmorName,
  'tactical_pack' => tr.relicTacticalPackName,
  'symbiote' => tr.relicSymbioteName,
  'phase_tuner' => tr.relicPhaseTunerName,
  'decoder' => tr.relicDecoderName,
  'lucky_chip' => tr.relicLuckyChipName,
  'field_ration' => tr.relicFieldRationName,
  'kevlar_vest' => tr.relicKevlarVestName,
  'bionic_heart' => tr.relicBionicHeartName,
  'synthetic_marrow' => tr.relicSyntheticMarrowName,
  'jump_pack' => tr.relicJumpPackName,
  'quantum_cloner' => tr.relicQuantumClonerName,
  'data_bank' => tr.relicDataBankName,
  'data_forge' => tr.relicDataForgeName,
  'incinerator' => tr.relicIncineratorName,
  'supply_crate' => tr.relicSupplyCrateName,
  'printer_3d' => tr.relicPrinter3dName,
  'unstable_reactor' => tr.relicUnstableReactorName,
  'et_crown' => tr.relicEtCrownName,
  'heavy_exoskeleton' => tr.relicHeavyExoskeletonName,
  'neural_implant' => tr.relicNeuralImplantName,
  'armored_vault' => tr.relicArmoredVaultName,
  'combat_visor' => tr.relicCombatVisorName,
  'med_kit' => tr.relicMedKitName,
  'helmet' => tr.relicHelmetName,
  'quick_holster' => tr.relicQuickHolsterName,
  'humidifier' => tr.relicHumidifierName,
  'extra_fuel' => tr.relicExtraFuelName,
  'reactive_spikes' => tr.relicReactiveSpikesName,
  'route_radar' => tr.relicRouteRadarName,
  'reward_chip' => tr.relicRewardChipName,
  'abyss_link' => tr.relicAbyssLinkName,
  'last_blessing' => tr.relicLastBlessingName,
  'phoenix_core' => tr.relicPhoenixCoreName,
  'escort_drone' => tr.relicEscortDroneName,
  'double_trigger' => tr.relicDoubleTriggerName,
  'elemental_amp' => tr.relicElementalAmpName,
  'absorb_plate' => tr.relicAbsorbPlateName,
  'thermal_insulator' => tr.relicThermalInsulatorName,
  _ => id,
};

/// What the relic saved as [id] does, in the current language.
String relicDescription(String id) => switch (id) {
  'extra_battery' => tr.relicExtraBatteryDesc,
  'sorted_folder' => tr.relicSortedFolderDesc,
  'member_card' => tr.relicMemberCardDesc,
  'front_line' => tr.relicFrontLineDesc,
  'collision_core' => tr.relicCollisionCoreDesc,
  'chain_trigger' => tr.relicChainTriggerDesc,
  'ice_boots' => tr.relicIceBootsDesc,
  'piercing_ammo' => tr.relicPiercingAmmoDesc,
  'extended_mag' => tr.relicExtendedMagDesc,
  'double_charge' => tr.relicDoubleChargeDesc,
  'short_fuse' => tr.relicShortFuseDesc,
  'superconductor' => tr.relicSuperconductorDesc,
  'capacitor' => tr.relicCapacitorDesc,
  'servo_arm' => tr.relicServoArmDesc,
  'mono_blade' => tr.relicMonoBladeDesc,
  'engineering_kit' => tr.relicEngineeringKitDesc,
  'armor_plate' => tr.relicArmorPlateDesc,
  'armor' => tr.relicArmorDesc,
  'tactical_pack' => tr.relicTacticalPackDesc,
  'symbiote' => tr.relicSymbioteDesc,
  'phase_tuner' => tr.relicPhaseTunerDesc,
  'decoder' => tr.relicDecoderDesc,
  'lucky_chip' => tr.relicLuckyChipDesc,
  'field_ration' => tr.relicFieldRationDesc,
  'kevlar_vest' => tr.relicKevlarVestDesc,
  'bionic_heart' => tr.relicBionicHeartDesc,
  'synthetic_marrow' => tr.relicSyntheticMarrowDesc,
  'jump_pack' => tr.relicJumpPackDesc,
  'quantum_cloner' => tr.relicQuantumClonerDesc,
  'data_bank' => tr.relicDataBankDesc,
  'data_forge' => tr.relicDataForgeDesc,
  'incinerator' => tr.relicIncineratorDesc,
  'supply_crate' => tr.relicSupplyCrateDesc,
  'printer_3d' => tr.relicPrinter3dDesc,
  'unstable_reactor' => tr.relicUnstableReactorDesc,
  'et_crown' => tr.relicEtCrownDesc,
  'heavy_exoskeleton' => tr.relicHeavyExoskeletonDesc,
  'neural_implant' => tr.relicNeuralImplantDesc,
  'armored_vault' => tr.relicArmoredVaultDesc,
  'combat_visor' => tr.relicCombatVisorDesc,
  'med_kit' => tr.relicMedKitDesc,
  'helmet' => tr.relicHelmetDesc,
  'quick_holster' => tr.relicQuickHolsterDesc,
  'humidifier' => tr.relicHumidifierDesc,
  'extra_fuel' => tr.relicExtraFuelDesc,
  'reactive_spikes' => tr.relicReactiveSpikesDesc,
  'route_radar' => tr.relicRouteRadarDesc,
  'reward_chip' => tr.relicRewardChipDesc,
  'abyss_link' => tr.relicAbyssLinkDesc,
  'last_blessing' => tr.relicLastBlessingDesc,
  'phoenix_core' => tr.relicPhoenixCoreDesc,
  'escort_drone' => tr.relicEscortDroneDesc,
  'double_trigger' => tr.relicDoubleTriggerDesc,
  'elemental_amp' => tr.relicElementalAmpDesc,
  'absorb_plate' => tr.relicAbsorbPlateDesc,
  'thermal_insulator' => tr.relicThermalInsulatorDesc,
  _ => '',
};
