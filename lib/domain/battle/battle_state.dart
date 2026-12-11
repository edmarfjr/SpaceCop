import 'dart:math';
import 'dart:ui';

import 'package:starcop/ui/theme.dart';

import '../chips/battle_chip.dart';
import '../chips/chip_library.dart';
import '../deck/deck.dart';
import '../element.dart';
import '../grid.dart';
import '../run/relics.dart';
import 'enemies.dart';
import 'panels.dart';

/// Simulation rate. Cart timings (PICO-8 frames at 30 fps) port 1:1.
const int ticksPerSecond = 30;

/// Ticks to fill the gauge (cart: `turn_tmr` up to 300).
const int gaugeTicks = 300;
const int playerMoveCooldown = 5;

/// [playerMoveCooldown] with the Exoesqueleto Pesado: 50% slower.
const int heavyMoveCooldown = 8;

/// Percent the Implante Neural slows the gauge down.
const int neuralGaugeSlow = 25;

/// Share of max HP the Núcleo Fênix brings the player back with.
const double phoenixHeal = 0.3;

/// Escudo de Energia the player starts the boss fight with (Transmissão
/// para a Base).
const int openingBarrierTicks = 5 * ticksPerSecond;

/// Damage a Sussurro deals to the player when drawn.
const int whisperDamage = 2;

/// Drone de Escolta: a shot this strong this often.
const int droneEvery = 5 * ticksPerSecond;
const int droneDamage = 5;

/// Damage the Espinhos Reativos deal to each enemy next to the player.
const int spikesDamage = 5;

/// Gatilho Duplo: every this many cards, the next one runs twice.
const int doubleTriggerEvery = 8;
const int playerAttackCooldown = 10;

/// Overclock (and Gatilho Duplo): ticks between the card's first use and
/// its second (0.2 s).
const int overclockGapTicks = ticksPerSecond ~/ 5;

/// Cards drawn from the top of the deck on each refill.
const int handSize = 5;

/// Energy available per hand before any bonus.
const int baseEnergy = 3;

/// Player shots move one cell per tick; enemy shots use [EnemyDef.shotStepTicks].
const int projectileLifetime = 180;

/// Two units crashing into each other (or one into a wall).
const int collisionDamage = 10;
const int collisionStunTicks = ticksPerSecond ~/ 2;

/// A rock is heavier: collisions involving one hurt more.
const int rockCollisionDamage = 30;

/// Pushed into a hole.
const int fallDamage = 20;
const int fallStunTicks = ticksPerSecond;

/// A chain is kept by using a chip of the same family within this window.
const int chainWindowTicks = 2 * ticksPerSecond;

/// Card family against enemy type (see `BattleState._kindMultiplier`).
const double machineProjectileMultiplier = 0.5;
const double machineEnergyMultiplier = 2;
const double organicProjectileMultiplier = 1.5;
const double organicEnergyMultiplier = 0.5;

/// Explosivo on a phased Etéreo.
const double phasedExplosiveMultiplier = 0.5;

/// Energia on ARGOS while its core is open, instead of
/// [machineEnergyMultiplier].
const double argosOpenEnergyMultiplier = 3;

/// An Etéreo hit by an Explosivo stays solid this long.
const int materializeTicks = 2 * ticksPerSecond;

/// Capacitor: energy left over that carries into the next hand, at most.
const int capacitorCarry = 2;

/// Kit de Engenharia: how much longer gear lasts.
const double engineeringKitBonus = 1.5;

/// Damage of the 2nd and 3rd chip of a chain.
const double chain2Multiplier = 1.25;
const double chain3Multiplier = 1.5;

/// Pulled while already in the front enemy column.
const int pullStunTicks = ticksPerSecond;

const int rockHp = 40;
const int mineDamage = 40;
const int turretHp = 30;
const int turretTicks = 10 * ticksPerSecond;
const int turretShotDamage = 5;

/// Torre Incendiária: one Fire shot (that burns) every 2 s.
const int fireTurretEvery = 2 * ticksPerSecond;

/// How long the Escudo Refletor stands in front of the player.
const int reflectorTicks = 5 * ticksPerSecond;

/// Bobina Tesla: zaps the first enemy of its row every second.
const int teslaHp = 30;
const int teslaTicks = 8 * ticksPerSecond;
const int teslaZapDamage = 5;
const int medicHp = 20;
const int medicTicks = 8 * ticksPerSecond;
const int medicHeal = 2;
const int decoyHp = 40;
const int decoyTicks = 5 * ticksPerSecond;

/// How long a Lança stays stuck in the ground.
const int spearTicks = 8 * ticksPerSecond;

/// Mira Laser: a marked unit takes this much more from each hit.
const int markBonus = 5;
const int markTicks = 5 * ticksPerSecond;

/// Damage to the Colossus's fist reaches the body multiplied by this.
const int weakPointMultiplier = 2;

/// How long the player's tossed chips fly. Shorter than the attack
/// cooldown, so a toss lands before the player can act again.
const int playerTossTicks = 9;

/// How long a lobbed ball or pickaxe flies before it lands.
const int lobFlightTicks = 18;

/// Warning before the Morteiro's barrage lands on the back column.
const int barrageWarnTicks = ticksPerSecond;

/// How long a unit flashes after taking damage.
const int hurtFlashTicks = 12;

/// An enemy keeps its attack pose this long after its attack lands.
const int attackPoseTicks = 8;

/// Brute shield stays down this long after a collision.
const int shieldDownTicks = 2 * ticksPerSecond;

enum BattlePhase { fighting, won, lost }

enum Status {
  /// Takes [burnDamage] every second.
  burning,

  /// The next Elec hit deals double damage and removes it.
  wet,

  /// Can't move, attack or use chips.
  stunned,

  /// Can't move.
  rooted,

  /// Takes [markBonus] more from each hit (Mira Laser).
  marked,

  /// Heals [regenHeal] every second (Nanobots).
  regen;

  /// Whether it hurts: Kit de Reparos clears these.
  bool get harmful => this != regen;
}

const int regenHeal = 1;
const int regenTicks = 15 * ticksPerSecond;

/// Most cards in hand: Recarga Tática draws no further.
const int maxHand = 7;

const int burnTicks = 3 * ticksPerSecond;
const int burnDamage = 3;
const int wetTicks = 5 * ticksPerSecond;
const int rootTicks = 2 * ticksPerSecond;

/// How a hit reached its target. Shields and reflectors only stop
/// [straight] projectile hits.
enum HitKind {
  /// The impact cell of a projectile.
  straight,

  /// Any other cell of a projectile's pattern (diagonals, spread).
  spread,

  /// Everything that isn't a projectile: strikes, terrain, collisions.
  area,
}

enum ObstacleKind {
  rock,
  barricade,
  mine,
  turret,
  reflector,
  tesla,
  medic,
  decoy,

  /// A Lança stuck in an enemy panel: blocks enemies, not shots.
  spear,

  /// The TNT's stick, lying on a panel: blocks nothing, nothing can hit
  /// it, and it blows up when its fuse runs out.
  dynamite,
}

/// Red outlines warn of damage, blue ones of terrain changes.
enum TelegraphKind { damage, terrain }

/// What a [BattleEvent] reports.
enum BattleEventKind {
  /// The player used [BattleEvent.chip] (once per run of its effect).
  chipUsed,

  /// A chain reached [BattleEvent.amount] chips (2 or 3).
  chain,

  /// An attack by [BattleEvent.unit] started warning its panels.
  telegraph,

  /// [BattleEvent.unit] fired a straight shot.
  enemyShot,

  /// A [HitFlash] appeared.
  explosion,
  slash,
  slashH,

  /// A hit on [BattleEvent.unit] was stopped: barrier, shield, prism or
  /// reflector.
  blocked,

  /// [BattleEvent.unit], an enemy, died.
  death,

  /// The gauge filled and a new hand was drawn.
  newHand,

  /// A heavy hit that shakes the screen.
  quake,

  /// The player tried a card that puts gear on the arena with no room for
  /// it; the card stays in hand.
  noRoom,
  won,
  lost,

  /// Tiro de Execução's bonus landed on [BattleEvent.unit].
  executed,

  /// Rifle de Precisão's bonus for the back column landed on
  /// [BattleEvent.unit].
  farShot,

  /// A shock card found [BattleEvent.unit] Wet (Descarga Estática,
  /// Condutor).
  shocked,

  /// Ancoragem Quântica made [BattleEvent.unit], an Etéreo, solid.
  anchored,

  /// Aparar cancelled a hit on the player and struck back.
  parried,

  /// Leitura de Padrão halved a hit on the player.
  guarded,

  /// Kit de Reparos cleared [BattleEvent.amount] harmful statuses.
  cleansed,

  /// Seringa de Emergência healed its big amount.
  emergency,

  /// A Sussurro was drawn and hurt the player ([BattleEvent.chip]).
  whispered,

  /// A card that does nothing was used (Bug, Sussurro).
  fizzled,

  /// The new hand got [BattleEvent.amount] Energy left from the last one
  /// (Bateria Reserva).
  energyCarried,

  /// Coringa turned [BattleEvent.chip] into [BattleEvent.family].
  wildcard,

  /// Overclock ran [BattleEvent.chip] a second time.
  repeated,
}

/// Something that happened during the last [BattleState.tick], for sounds
/// and effects. Damage dealt is in [BattleState.hits] instead.
class BattleEvent {
  const BattleEvent(
    this.kind, {
    this.chip,
    this.unit,
    this.amount = 0,
    this.family,
  });

  final BattleEventKind kind;
  final ChipDef? chip;
  final Fighter? unit;
  final int amount;
  final ChipFamily? family;
}

/// A panel an enemy attack is about to hit, drawn ahead of time.
class Telegraph {
  Telegraph(this.pos, this.kind, this.ticksLeft, [this.owner]);

  final GridPos pos;
  final TelegraphKind kind;
  int ticksLeft;

  /// The attacker, so a stun can take its warnings away.
  final Fighter? owner;
}

/// A collision about to be applied. Relics can make it hurt more.
class Collision {
  Collision(this.damage, this.stunTicks);

  int damage;
  int stunTicks;
}

/// What an enemy throws at the targeted panels of a scheduled attack.
/// Purely visual: it lands on the tick the attack resolves.
enum Lob {
  none,
  ball,
  pickaxe,
  molotov,

  /// A missile leaving a smoke trail (Foguete Teleguiado, the Tanque de
  /// Guerra's missiles, the Capanga de Artilharia's and the Artilharia
  /// Autônoma's shells).
  rocket,

  /// A stick grenade (Capanga Granada, Capanga de Duas Cabeças).
  stickGrenade,

  /// A mortar shell (no enemy throws one for now).
  mortar,

  /// The owner itself leaps along the arc (Saltador).
  self,
}

/// What the player lobs using [def]; the card's own art, if it has one,
/// is picked by the renderer from [LobView.chip].
Lob playerLob(ChipDef def) => def.fx == ChipFx.smoke ? Lob.rocket : Lob.ball;

/// An enemy attack waiting for its telegraph to run out.
class _Scheduled {
  _Scheduled(
    this.owner,
    this.ticksLeft,
    this.action,
    this.lob,
    this.cells,
    this.chip,
  ) : flightTicks = min(ticksLeft, lobFlightTicks);

  final Fighter? owner;
  final int flightTicks;
  int ticksLeft;
  final void Function() action;
  final Lob lob;
  final List<GridPos> cells;

  /// Something leaves the owner's hands along the arc (not the owner
  /// itself leaping, [Lob.self]).
  bool get thrown => lob != Lob.none && lob != Lob.self;

  /// The card the player threw [lob] with.
  final ChipDef? chip;
}

/// One [Lob] in the air, for the renderer: thrown by [from] at [to],
/// landing in [ticksLeft] of its [flightTicks]. [chip] is the card the
/// player threw it with, null for enemies' lobs and rocks and mines laid.
typedef LobView = ({
  Lob lob,
  Fighter from,
  GridPos to,
  int ticksLeft,
  int flightTicks,
  ChipDef? chip,
});

/// Input for one tick. Directions are held keys; the booleans are presses.
class PlayerInput {
  const PlayerInput({
    this.dx = 0,
    this.dy = 0,
    this.useChip = false,
    this.cycleChip = false,
  });

  static const none = PlayerInput();

  final int dx;
  final int dy;
  final bool useChip;

  final bool cycleChip;

  /// Any move or card input; ends [BattleState.waitingForPlayer].
  bool get acts => dx != 0 || dy != 0 || useChip || cycleChip;
}

/// Anything that stands on a panel: the player, enemies and obstacles.
class Fighter {
  Fighter({
    required this.team,
    required this.pos,
    required this.hp,
    required this.maxHp,
    this.element = Element.neutral,
  });

  /// Null for neutral units (rocks), which block both sides.
  final Team? team;
  Element element;
  GridPos pos;
  int hp;
  final int maxHp;

  /// Counts down after taking damage; the renderer uses it to flash.
  int hurtTicks = 0;

  /// Ticks left on each active status.
  final Map<Status, int> statuses = {};

  /// Multiplies the statuses applied to this unit, and Queimando on top:
  /// the player's relics, on enemies.
  int statusScale = 1;
  int burnScale = 1;

  bool get isDead => hp <= 0;

  /// Whether pushes and pulls can move this unit.
  bool get pushable => true;

  /// Underground or otherwise off the field: can't be hit or blocked.
  bool get hidden => false;

  /// Whether this unit stands on [cell]. Multi-cell units override it.
  bool occupies(GridPos cell) => cell == pos;

  bool has(Status status) => statuses.containsKey(status);

  /// Re-applying keeps the longer of the two durations.
  void applyStatus(Status status, int ticks) {
    ticks *= statusScale * (status == Status.burning ? burnScale : 1);
    statuses[status] = max(statuses[status] ?? 0, ticks);
  }

  void takeDamage(int amount) {
    hp = max(0, hp - amount);
    hurtTicks = hurtFlashTicks;
  }
}

class PlayerFighter extends Fighter {
  PlayerFighter({required super.pos, required super.hp, required super.maxHp})
    : super(team: Team.player);

  int moveCooldown = 0;
  int attackCooldown = 0;

  /// Pose of the last chip used, drawn while [attackCooldown] runs.
  ChipPose pose = ChipPose.shoot;

  /// The last chip used, for the weapon in hand during a melee swing.
  ChipDef? lastChip;

  /// While positive, the next damage is cancelled.
  int barrierTicks = 0;

  /// Hits the barrier still cancels before it goes down.
  int barrierCharges = 0;
}

enum EnemyState { idle, moving, attacking }

class EnemyFighter extends Fighter {
  /// [hpScale] raises its HP (Nível de Ameaça).
  EnemyFighter(this.def, GridPos pos, {double hpScale = 1})
    : super(
        team: Team.enemy,
        pos: pos,
        hp: (def.hp * hpScale).round(),
        maxHp: (def.hp * hpScale).round(),
        element: def.element,
      );

  final EnemyDef def;

  /// Set while the behavior winds up or fires an attack by itself (Canhão Móvel,
  /// Canhão Fixo). Attacks scheduled through [BattleState.schedule] count
  /// on their own: see [attacking].
  EnemyState state = EnemyState.idle;
  int moveTimer = 0;
  int attackTimer = 0;

  /// Free-form AI state for [EnemyDef.behavior]: a phase counter and a
  /// second timer.
  int stage = 0;
  int timer = 0;

  /// Attacks this unit scheduled that haven't landed yet, and ticks left of
  /// the attack pose once the last one lands.
  int pendingAttacks = 0;
  int attackPose = 0;

  /// Ticks left of the muzzle flash at its gun, after a shot.
  int muzzleTicks = 0;

  /// Winding up or executing an attack: it can't move meanwhile, and is
  /// drawn with its attack frame.
  bool get attacking =>
      state == EnemyState.attacking || pendingAttacks > 0 || attackPose > 0;

  @override
  bool hidden = false;
  bool invulnerable = false;

  /// How far into the ground the unit is drawn, 0 (standing) to 1, while it
  /// digs in or climbs out. Visual only: it can still be hit.
  double buried = 0;
  int shieldDown = 0;

  /// Etéreo: ticks left solid after an Explosivo hit.
  int materialTicks = 0;

  /// Dug into the floor (ET Emboscador): only Explosivo hurts it, and
  /// shots fly over it.
  bool burrowed = false;

  /// About to blow itself up: drawn blinking (Escaravelho, Carrapato).
  bool fusing = false;

  /// Ticks left taking double damage (Rei da Tribo's overheated staff).
  int exposedTicks = 0;

  /// Frame of an enemy drawn by pose (see `SpriteFiles.poseStrips`), set by
  /// its behavior.
  int pose = 0;

  /// Ticks until the next summon, 0 while none is due (the Coronel's
  /// Guarda-costas).
  int summonTimer = 0;

  /// A countdown the behavior runs on its own, 0 when idle (the
  /// Sumo-Sacerdote's Ritual das Runas).
  int countdown = 0;

  /// Segments that follow this unit, head first (Serpente Ancestral).
  final List<EnemyFighter> body = [];

  /// Etéreo out of phase: Projétil and Corpo-a-corpo pass through. It is
  /// solid while it attacks, for [materialTicks], and while rooted.
  bool get phased =>
      def.kind == EnemyKind.ethereal &&
      materialTicks == 0 &&
      !attacking &&
      !has(Status.rooted);

  /// Body this unit is a weak point of (the Colossus's fist).
  EnemyFighter? linkedTo;

  /// Mirrored twin (Dupla Prisma).
  EnemyFighter? partner;

  /// Panel to go back to after an attack away from it, and the panel the
  /// attack aims at, picked when it is triggered (Capanga Corpo-a-Corpo).
  GridPos? home;
  GridPos? aim;

  /// Whether to draw the attack frame: only as an attack lands, never
  /// while it winds up.
  bool get attackFrame => attackPose > 0;

  @override
  bool get pushable => def.pushable;

  Iterable<GridPos> get cells => def.footprint.map((o) => pos + o);

  @override
  bool occupies(GridPos cell) => cells.contains(cell);
}

/// Rock or turret placed by a chip. Mines live on [Panel.mine] instead,
/// since nothing stands on them; barricades on [BattleState.barricades],
/// since anyone walks over them.
class Obstacle extends Fighter {
  Obstacle(
    this.kind, {
    required super.pos,
    required super.hp,
    super.team,
    super.element,
    this.ticksLeft = 0,
    this.payload,
  }) : lifetime = ticksLeft,
       super(maxHp: hp);

  final ObstacleKind kind;

  /// What a Dinamite blows up with when its fuse runs out.
  final Projectile? payload;

  /// Ticks between a turret's shots: Fire turrets fire slower, but burn.
  int get fireEvery =>
      element == Element.fire ? fireTurretEvery : ticksPerSecond;

  /// Removed when this reaches 0; 0 from the start means it never expires.
  int ticksLeft;

  /// [ticksLeft] it started with, for the life bar.
  final int lifetime;
  int fireTimer = ticksPerSecond;

  /// Ticks left of its entrance (falling in, rising, materializing) when a
  /// card or relic summoned it; 0 for the rest. Purely visual.
  int spawnTicks = 0;
}

class Projectile {
  Projectile({
    required this.team,
    required this.pos,
    required this.dir,
    required this.stepTicks,
    required this.damage,
    required this.pattern,
    this.element = Element.neutral,
    this.family,
    this.onHit,
    this.status,
    this.fx = ChipFx.none,
    this.halfSplash = false,
    this.shooter,
  }) : stepTimer = stepTicks;

  final Team team;

  /// Who fired it, so it is drawn leaving their gun; null for shots
  /// that just appear (the escort drone's, thrown payloads).
  final Fighter? shooter;
  GridPos pos;

  /// +1 travels toward the enemy side, -1 toward the player side.
  final int dir;
  final int stepTicks;
  final int damage;
  final List<GridPos> pattern;
  final Element element;

  /// Family of the card that fired it; null for enemy and object shots.
  final ChipFamily? family;

  /// Extra effect on the unit at the impact cell (push, pull, crack).
  final ChipEffect? onHit;

  /// Applied to everything hit (third chip of a chain).
  final Status? status;

  /// How the card that fired it looks.
  final ChipFx fx;

  /// Panels around the center take half the damage, rounded up (grenades).
  final bool halfSplash;
  int stepTimer;
  int ttl = projectileLifetime;
  bool spent = false;

  /// The Gancho's hook: drawn as its chain from the player's hand, not as
  /// a shot.
  bool get hooked => onHit is PullEffect;

  /// Its impact is an explosion: it flashes on every panel it covers.
  bool get explodes => isExplosion(family, fx);
}

/// How a [HitFlash] is drawn.
enum FlashKind {
  explosion,

  /// An explosion in blue (Pulso EMP).
  pulse,

  /// A short slanted slash (Foice).
  cut,

  /// A vertical sword slash centered on [HitFlash.pos], 3 rows tall.
  slash,

  /// A horizontal slash 2 panels long, from [HitFlash.pos] to the panel
  /// past it (Arma de Haste).
  slashH,
}

/// Lightning from [from] (null: the player's hand) to [to], for a moment.
/// Purely visual.
class Zap {
  Zap(
    this.to, {
    this.from,
    this.style = ZapStyle.bolt,
    this.length = lifetime,
    this.corFx = Pico.white,
  }) : ticksLeft = length;

  /// Ticks a zap shows, unless given its own [length].
  static const int lifetime = 8;

  /// The Gancho's chain once the hook hits (or flies off the grid): its
  /// first half it follows the target pulled in, its second half it winds
  /// back into the hand.
  static const int chainLifetime = 14;

  final GridPos? from;
  final GridPos to;
  final ZapStyle style;

  /// Ticks it shows in all.
  final int length;
  int ticksLeft;
  Color corFx;
}

enum ZapStyle {
  bolt,

  /// A straight white streak (Ricochete, Rifle de Precisão).
  tracer,

  /// A white laser with red edges (Laser de Varredura).
  laser,

  /// An all-red laser from [Zap.from] to its panel (Drone Laser).
  redLaser,

  /// A chain to the target pulled in (Gancho).
  chain,

  /// A pulling beam (Feixe Trator).
  tractor,
}

/// [count] rings out of the player's hand (Pulso Ressonante). Purely
/// visual.
class Ring {
  Ring(this.count);

  static const int lifetime = 14;

  final int count;
  int ticksLeft = lifetime;
}

/// A beam from the player's hand down their row (Feixe Contínuo). Purely
/// visual.
class Beam {
  Beam(this.ticksLeft, {required this.element, this.pierce = false})
    : lifetime = ticksLeft;

  final int lifetime;
  int ticksLeft;

  /// Its color.
  final Element element;

  /// Goes through the whole row instead of stopping at the first enemy.
  final bool pierce;
}

/// The player dashed from [from] to [to] along a row, forward (Investida)
/// or back (Salto Acrobático's recoil): ghosts of them fade on every panel
/// left behind. Purely visual.
class Trail {
  Trail(this.from, this.to);

  static const int lifetime = 10;

  final GridPos from;
  final GridPos to;
  int ticksLeft = lifetime;
}

/// A Carga C4 stuck on [victim], [ticksLeft] from blowing up. Purely
/// visual: the blast itself is scheduled.
class StickyBomb {
  StickyBomb(this.victim, this.ticksLeft);

  final Fighter victim;
  int ticksLeft;
}

/// How long the Energy bar glows after a card gives Energy.
const int energyGlowLength = 12;

/// How long a card that joined the hand mid-hand stays lit.
const int freshCardTicks = ticksPerSecond;

/// How long a summon's entrance lasts, and a new mine blinks.
const int summonTicks = 12;

/// How long a row strike's beam shows.
const int rowBeamTicks = 10;

/// How long an enemy's muzzle flash shows after a shot.
const int enemyMuzzleTicks = 4;

/// How high above its panel a [HitFlash] is drawn.
enum FlashHeight {
  /// On the panel itself: grenades, mortar shells, mines, explosives.
  ground,

  /// Level with the body of whoever stands there: blows and charges.
  body,

  /// Level with the [HitFlash.shot] that made it, where it was flying.
  shot,
}

/// A cell that was just hit. Purely visual.
class HitFlash {
  HitFlash(this.pos, [this.kind = FlashKind.explosion, this.element])
    : height = FlashHeight.body,
      shot = null,
      mirrored = false;

  /// A slash swung leftward, by an enemy at the player: the art flipped
  /// and laid out toward the left of [pos] instead of the right.
  HitFlash.mirrored(this.pos, this.kind)
    : height = FlashHeight.body,
      shot = null,
      element = null,
      mirrored = true;

  /// On the panel itself (see [FlashHeight.ground]).
  HitFlash.ground(this.pos, [this.kind = FlashKind.explosion, this.element])
    : height = FlashHeight.ground,
      shot = null,
      mirrored = false;

  /// Where [shot] flew (see [FlashHeight.shot]).
  HitFlash.atShot(
    Projectile this.shot,
    this.pos, [
    this.kind = FlashKind.explosion,
    this.element,
  ]) : height = FlashHeight.shot,
       mirrored = false;

  /// Long enough for the 4-frame explosion.
  static int lifetime = 8;

  final GridPos pos;
  final FlashKind kind;
  final FlashHeight height;

  /// The shot it is level with, for [FlashHeight.shot].
  final Projectile? shot;

  /// Tints it in this element's color; null keeps the art's.
  final Element? element;

  /// Swung leftward (see [HitFlash.mirrored]).
  final bool mirrored;
  int ticksLeft = lifetime;
}

/// The whole battle as a deterministic, Flame-free simulation.
///
/// Call [tick] at [ticksPerSecond]. Rendering and input live in the Flame
/// layer, which only reads this state and feeds [PlayerInput].
class BattleState {
  BattleState({
    required int playerHp,
    required int playerMaxHp,
    required Iterable<ChipCard> deckCards,
    required Encounter encounter,
    Random? random,
    this.relics = const [],
    int energyBaseBonus = 0,
    int openingStunTicks = 0,
    double bossHpCut = 0,
    bool openingBarrier = false,
    double enemyHpScale = 1,
    this.incomingDamageScale = 1,
    this.pauseOnNewHand = false,
  }) : energyMax = baseEnergy + energyBaseBonus,
       player = PlayerFighter(
         pos: const GridPos(1, 1),
         hp: playerHp,
         maxHp: playerMaxHp,
       ),
       random = random ?? Random(),
       deck = Deck(deckCards, random: random) {
    for (final spawn in encounter.spawns) {
      final enemy = _boostStatuses(
        EnemyFighter(spawn.def, spawn.pos, hpScale: enemyHpScale),
      );
      spawn.def.behavior.onBattleStart(enemy);
      if (openingStunTicks > 0) {
        enemy.applyStatus(Status.stunned, openingStunTicks);
      }
      enemies.add(enemy);
    }
    // The first spawn is the boss (Câmara do Sono Eterno).
    if (bossHpCut > 0 && enemies.isNotEmpty) {
      final boss = enemies.first;
      boss.hp = max(1, (boss.hp * (1 - bossHpCut)).round());
    }
    if (openingBarrier) {
      player
        ..barrierTicks = openingBarrierTicks
        ..barrierCharges = 1;
    }
    final prisms = enemies.where((e) => e.def.prism).toList();
    if (prisms.length == 2) {
      prisms[0].partner = prisms[1];
      prisms[1].partner = prisms[0];
    }
    for (final relic in relics) {
      relic.onBattleStart?.call(this);
    }
  }

  /// Multiplies the damage the player takes (Nível de Ameaça).
  final double incomingDamageScale;

  /// The run's relics; their hooks are called throughout the battle.
  final List<RelicDef> relics;

  bool hasRelic(RelicDef relic) => relics.contains(relic);

  final PlayerFighter player;
  final List<EnemyFighter> enemies = [];
  final List<Obstacle> obstacles = [];

  /// Stop enemy shots only; anyone walks over them. Not [units].
  final List<Obstacle> barricades = [];

  /// Living barricade on [pos].
  Obstacle? barricadeAt(GridPos pos) =>
      barricades.where((b) => !b.isDead && b.pos == pos).firstOrNull;

  /// Lit runes on the player's side (Sumo-Sacerdote): stepping on one puts
  /// it out.
  final Set<GridPos> runes = {};
  final List<Projectile> projectiles = [];
  final List<HitFlash> flashes = [];
  final List<Zap> zaps = [];
  final List<Beam> beams = [];
  final List<StickyBomb> stickies = [];
  final List<Trail> trails = [];
  final List<Ring> rings = [];

  /// While positive, static shows over the enemies (Interferência).
  int glitchTicks = 0;

  /// While positive, the Energy bar glows: a card just gave Energy.
  int energyGlowTicks = 0;

  /// While positive, the gauge glows: a card made it fill faster.
  int gaugeGlowTicks = 0;

  /// Cards that just joined the hand mid-hand (Recarga Tática, Kit de
  /// Munição, Cápsula de Reciclagem), with the ticks they stay lit.
  final Map<ChipCard, int> freshCards = {};

  /// The card the Cápsula de Reciclagem brought back, while in the hand.
  ChipCard? recycledCard;

  /// Starts the entrance of every obstacle and barricade not in [before].
  void _markSummoned(Set<Fighter> before) {
    for (final unit in [...obstacles, ...barricades]) {
      if (!before.contains(unit)) unit.spawnTicks = summonTicks;
    }
  }

  /// Marks every card of the hand not in [before] as fresh.
  void _markFresh(Set<ChipCard> before) {
    for (final card in hand) {
      if (!before.contains(card)) freshCards[card] = freshCardTicks;
    }
  }

  /// Damage dealt during the last [tick], for the renderer's numbers and
  /// the player's hurt feedback.
  final List<({Fighter target, int amount, double multiplier})> hits = [];

  /// Everything else that happened during the last [tick].
  final List<BattleEvent> events = [];
  final List<Telegraph> telegraphs = [];
  final List<_Scheduled> _scheduled = [];
  final Random random;

  /// How long holes last. The Colossus stretches it in its second phase.
  int holeReturnTicks = holeTicks;

  /// `panels[x][y]`.
  final List<List<Panel>> panels = [
    for (var x = 0; x < gridColumns; x++)
      [for (var y = 0; y < gridRows; y++) Panel(GridPos(x, y).homeSide)],
  ];

  /// Ticks simulated so far. Per-second effects fire on multiples of
  /// [ticksPerSecond].
  int ticks = 0;

  /// Chips usable in real time are [Deck.hand]; used ones go to the discard.
  final Deck deck;

  BattlePhase phase = BattlePhase.fighting;

  /// Starts full, like the cart (`turn_tmr=300`), so the first hand is drawn
  /// on the first tick.
  int gauge = gaugeTicks;
  int selectedIndex = 0;

  /// Bonus added to the next projectile (cart: `dmg_bonus`).
  int damageBonus = 0;

  /// Attacks left with [chargeBonus] more damage (Adrenalina).
  int attackCharges = 0;
  int chargeBonus = 0;

  /// Extra damage the next attack gets from Bala Oca ([damageBonus]) and
  /// Adrenalina ([chargeBonus]); 0 when none is pending. Shown over the
  /// player.
  int get attackBonus => damageBonus + (attackCharges > 0 ? chargeBonus : 0);

  /// The next chaining card counts as [chainFamily] (Coringa).
  bool wildcard = false;

  /// Shooting cards left that land on [weakestEnemy] (Mira Assistida).
  int homingShots = 0;

  /// Where this card's shots appear, while one homes in.
  GridPos? _homingCell;

  /// Added to every Projectile card until the battle ends (Munição
  /// Especial).
  int projectileBonus = 0;

  /// Energy restored on every refill. Grows with [EnergyMaxEffect].
  int energyMax;

  /// Energy left to spend in the current hand.
  int energy = 0;

  /// Temporary Energy granted by [EnergyBurstEffect]; reset on every refill.
  int energyBonus = 0;

  /// Family of the running chain and how many chips it has (0 = none).
  ChipFamily? chainFamily;
  int chainCount = 0;
  int _chainTicks = 0;

  /// Status the chip being used applies (3rd chip of a chain).
  Status? _chainStatus;

  /// The current gauge fills 50% faster (Gatilho de Corrente).
  bool gaugeBoosted = false;

  /// [gaugeBoosted] for the gauge after the next refill.
  bool boostNextGauge = false;

  /// Extra gauge speed, in percent, for the rest of the battle (Gerador de
  /// Energia; copies multiply).
  int gaugeSpeedBonus = 0;

  /// The next chip counts twice in the chain (Sobrecarga).
  bool chainSurge = false;

  /// The next chip runs twice (Overclock).
  bool overclocked = false;

  /// Uses so far this battle of each stacking card (Bala Acumulativa).
  final Map<String, int> stackUses = {};

  /// Damage a stacking card (Tiro Contínuo) has gained so far this battle;
  /// 0 for any other card. Shown on the card in the hand.
  int stackBonus(ChipDef def) => switch (def.effect) {
    StackingShotEffect(:final step) => step * (stackUses[def.id] ?? 0),
    _ => 0,
  };

  /// While positive, every hit on the player is cancelled and answered
  /// with [parryDamage] (Aparar).
  int parryTicks = 0;
  int parryDamage = 0;

  /// While positive, the player takes half damage (Leitura de Padrão).
  int guardTicks = 0;

  /// The last card used, for the Cápsula de Reciclagem.
  ChipCard? lastUsed;

  /// The energy left carries to the next hand (Bateria Reserva).
  bool carryEnergy = false;

  /// Cards of the next hand cost this much less (Estabilizador), and of
  /// the current hand.
  int nextHandDiscount = 0;
  int handDiscount = 0;

  /// Panel that fills the gauge faster while the player stands on it, and
  /// for how long (Placa de Recarga).
  GridPos? chargePad;
  int chargePadTicks = 0;
  int chargePadPercent = 0;

  /// Carregador Estendido already refunded a Projétil in this hand.
  bool projectileRefunded = false;

  /// Mochila Tática already saved a single-use card in this battle.
  bool packUsed = false;

  /// The Armadura already stopped this battle's first hit.
  bool armorUsed = false;

  /// The Coldre Rápido already paid for this battle's first card.
  bool holsterUsed = false;

  /// The Placa de Absorção already gave its Energia this hand.
  bool plateUsed = false;

  /// Cards used this battle, for the Gatilho Duplo.
  int cardsUsed = 0;

  /// Times each card (by name) was used this battle, for the run's report.
  final Map<String, int> cardUses = {};

  /// Enemies killed this battle (parts of a bigger one don't count), for
  /// the run's report. Counted as they die, since the dead are dropped
  /// from [enemies] on the same tick.
  int enemiesDefeated = 0;

  /// The Núcleo Fênix brought the player back; the run drops it.
  bool phoenixUsed = false;

  /// Cards that exist only for this battle (Impressora 3D): used, they are
  /// exhausted.
  final Set<ChipCard> temporary = {};

  /// Adds a copy of [def] for this battle only, on top of the draw pile.
  void addTemporaryCard(ChipDef def) {
    final card = ChipCard(def);
    temporary.add(card);
    deck.addToTop(card);
  }

  /// Hundredths of a gauge tick not filled yet: each tick adds 100 plus
  /// the speed bonuses.
  int _gaugeProgress = 0;

  /// Pasta Ordenada: the HUD offers to send one of [peekCards] to the
  /// bottom of the deck. The battle doesn't tick until the player picks one
  /// or keeps the order ([dismissPeek]).
  bool peekOpen = false;

  List<ChipCard> get peekCards => peekOpen ? deck.peek(2) : const [];

  void sendToBottom(ChipCard card) {
    if (!peekCards.contains(card)) return;
    deck.sendToBottom(card);
    peekOpen = false;
  }

  void dismissPeek() => peekOpen = false;

  // ------------------------------------------------- scripted (tutorial)

  /// Enemies run their behavior. Off, they stand still and don't attack
  /// (their statuses still count down).
  bool enemiesActive = true;

  /// The gauge fills over time. Off, no new hand is drawn.
  bool gaugeRunning = true;

  /// Off, no enemy drops below 1 HP: a scripted lesson can't end the
  /// battle before it is over.
  bool enemiesMortal = true;

  /// Replaces the hand with one card of each of [defs], taken from the draw
  /// or discard pile (a def with no copy left is skipped), and refills the
  /// Energy. The old hand goes to the discard pile.
  void dealHand(List<ChipDef> defs) {
    deck.discardHand();
    for (final def in defs) {
      deck.pullToHand(def);
    }
    energy = energyMax;
    energyBonus = 0;
    selectedIndex = 0;
  }

  /// Fills the gauge to [share] (0 to 1) of a full turn.
  void setGauge(double share) {
    gauge = (gaugeTicks * share).round().clamp(0, gaugeTicks);
    _gaugeProgress = 0;
  }

  bool get gaugeFull => gauge >= gaugeTicks;

  /// Every new hand (the start of each turn) freezes the battle until the
  /// player moves or uses a card, to give time to plan.
  final bool pauseOnNewHand;

  /// Frozen by [pauseOnNewHand].
  bool waitingForPlayer = false;
  bool get isOver => phase == BattlePhase.won || phase == BattlePhase.lost;

  List<ChipCard> get hand => deck.hand;

  ChipCard? get selectedChip =>
      hand.isEmpty ? null : hand[selectedIndex.clamp(0, hand.length - 1)];

  void selectChip(int index) {
    if (index >= 0 && index < hand.length) selectedIndex = index;
  }

  bool canAfford(ChipCard card) => costOf(card) <= energy;

  /// What [card] costs now: 0 for the first one with the Coldre Rápido.
  int costOf(ChipCard card) => hasRelic(Relics.quickHolster) && !holsterUsed
      ? 0
      : max(0, card.def.cost - handDiscount);

  // ---------------------------------------------------------------- panels

  Panel panelAt(GridPos pos) => panels[pos.x][pos.y];

  Team ownerAt(GridPos pos) => panelAt(pos).owner;

  /// Changes a panel; [ticks] defaults to [Panel.defaultTicks].
  void setPanel(GridPos pos, PanelState state, [int? ticks]) {
    panelAt(pos)
      ..state = state
      ..timer =
          ticks ??
          (state == PanelState.hole
              ? holeReturnTicks
              : Panel.defaultTicks(state));
  }

  /// Gives column [x] to [team] for [ticks] (0 = for good).
  void setColumnOwner(int x, Team team, [int ticks = 0]) {
    for (var y = 0; y < gridRows; y++) {
      panels[x][y]
        ..owner = team
        ..ownerTimer = team == GridPos(x, y).homeSide ? 0 : ticks;
    }
  }

  // ----------------------------------------------------------------- units

  Iterable<Fighter> get units => [player, ...enemies, ...obstacles];

  /// Where enemies aim: a standing Holograma, else the player.
  GridPos get aimPos {
    for (final obstacle in obstacles) {
      if (obstacle.kind == ObstacleKind.decoy && !obstacle.isDead) {
        return obstacle.pos;
      }
    }
    return player.pos;
  }

  /// Living, visible unit standing on [pos], of any team.
  Fighter? unitAt(GridPos pos) {
    for (final unit in units) {
      // A Dinamite lies flat: it blocks nothing and can't be hit.
      if (unit is Obstacle && unit.kind == ObstacleKind.dynamite) continue;
      if (!unit.isDead && !unit.hidden && unit.occupies(pos)) return unit;
    }
    return null;
  }

  /// Whether [unit] may step onto [pos]: in bounds, on its own side, not a
  /// hole and not occupied, for every cell of its footprint. Neutral units
  /// ignore sides.
  bool canEnter(Fighter unit, GridPos pos) {
    final footprint = unit is EnemyFighter ? unit.def.footprint : null;
    final cells = footprint?.map((offset) => pos + offset) ?? [pos];
    // A wide unit stepping sideways may overlap its own current cells.
    final wide = (footprint?.length ?? 1) > 1;
    return cells.every(
      (cell) =>
          cell.inBounds &&
          canStand(unit.team, ownerAt(cell)) &&
          panelAt(cell).walkable &&
          switch (unitAt(cell)) {
            null => true,
            // The player walks through its own Holograma and Escudo
            // Refletor.
            Obstacle(kind: ObstacleKind.decoy || ObstacleKind.reflector)
                when unit == player =>
              true,
            final other => wide && other == unit,
          },
    );
  }

  /// Every full gauge: discard the whole hand, draw [handSize] chips (one
  /// more with the Implante Neural) from the top of the deck and restore
  /// energy.
  void _refillHand() {
    if (!gaugeFull) return;
    deck
      ..discardHand()
      ..draw(hasRelic(Relics.neuralImplant) ? handSize + 1 : handSize);
    for (final card in hand) {
      if (card.def.effect is WhisperEffect) {
        events.add(
          BattleEvent(BattleEventKind.whispered, chip: card.def, unit: player),
        );
        damage(player, whisperDamage);
      }
    }
    final carried = carryEnergy
        ? energy
        : hasRelic(Relics.capacitor)
        ? min(energy, capacitorCarry)
        : 0;
    if (carryEnergy && carried > 0) {
      events.add(BattleEvent(BattleEventKind.energyCarried, amount: carried));
    }
    freshCards.clear();
    recycledCard = null;
    carryEnergy = false;
    handDiscount = nextHandDiscount;
    nextHandDiscount = 0;
    energy = energyMax + carried;
    energyBonus = 0;
    projectileRefunded = false;
    plateUsed = false;
    selectedIndex = 0;
    gauge = 0;
    waitingForPlayer = pauseOnNewHand;
    events.add(const BattleEvent(BattleEventKind.newHand));
    gaugeBoosted = boostNextGauge;
    boostNextGauge = false;
    for (final relic in relics) {
      relic.onHandRefill?.call(this);
    }
  }

  // ------------------------------------------------------------------ tick

  void tick([PlayerInput input = PlayerInput.none]) {
    hits.clear();
    events.clear();
    if (phase != BattlePhase.fighting) return;
    if (waitingForPlayer) {
      if (!input.acts) return;
      waitingForPlayer = false;
    }

    ticks++;
    if (gaugeRunning) _advanceGauge();
    if (_chainTicks > 0 && --_chainTicks == 0) chainCount = 0;
    _refillHand();
    _tickRest(input);
  }

  void _advanceGauge() {
    _gaugeProgress +=
        100 +
        gaugeSpeedBonus +
        (gaugeBoosted ? 50 : 0) +
        (chargePadTicks > 0 && player.pos == chargePad ? chargePadPercent : 0) -
        (hasRelic(Relics.neuralImplant) ? neuralGaugeSlow : 0);
    for (; _gaugeProgress >= 100; _gaugeProgress -= 100) {
      if (!gaugeFull) gauge++;
    }
  }

  void _tickRest(PlayerInput input) {
    _updatePlayer(input);
    if (hasRelic(Relics.escortDrone) && ticks % droneEvery == 0) {
      projectiles.add(
        Projectile(
          team: Team.player,
          pos: player.pos + const GridPos(1, 0),
          dir: 1,
          stepTicks: 0,
          damage: droneDamage,
          pattern: const [GridPos(0, 0)],
          element: Element.neutral,
        ),
      );
    }
    runes.remove(player.pos);
    _updateEnemies();
    _updateObstacles();
    _updateProjectiles();
    _updateTelegraphs();
    _updatePanels();

    for (final unit in units) {
      if (unit.hurtTicks > 0) unit.hurtTicks--;
      _updateStatuses(unit);
    }
    for (final flash in flashes) {
      // Not counted down yet: added this tick.
      if (flash.ticksLeft == HitFlash.lifetime) {
        events.add(
          BattleEvent(switch (flash.kind) {
            FlashKind.slash || FlashKind.cut => BattleEventKind.slash,
            FlashKind.slashH => BattleEventKind.slashH,
            _ => BattleEventKind.explosion,
          }),
        );
      }
      flash.ticksLeft--;
    }
    flashes.removeWhere((f) => f.ticksLeft <= 0);
    for (final zap in zaps) {
      zap.ticksLeft--;
    }
    zaps.removeWhere((z) => z.ticksLeft <= 0);
    for (final beam in beams) {
      beam.ticksLeft--;
    }
    beams.removeWhere((b) => b.ticksLeft <= 0);
    for (final bomb in stickies) {
      bomb.ticksLeft--;
    }
    stickies.removeWhere((b) => b.ticksLeft <= 0);
    for (final trail in trails) {
      trail.ticksLeft--;
    }
    trails.removeWhere((t) => t.ticksLeft <= 0);
    for (final ring in rings) {
      ring.ticksLeft--;
    }
    rings.removeWhere((r) => r.ticksLeft <= 0);
    if (glitchTicks > 0) glitchTicks--;
    if (energyGlowTicks > 0) energyGlowTicks--;
    if (gaugeGlowTicks > 0) gaugeGlowTicks--;
    for (final unit in [...obstacles, ...barricades]) {
      if (unit.spawnTicks > 0) unit.spawnTicks--;
    }
    for (var x = 0; x < gridColumns; x++) {
      for (var y = 0; y < gridRows; y++) {
        final panel = panelAt(GridPos(x, y));
        if (panel.mineFreshTicks > 0) panel.mineFreshTicks--;
      }
    }
    freshCards.updateAll((_, ticks) => ticks - 1);
    freshCards.removeWhere((card, ticks) => ticks <= 0 || !hand.contains(card));
    if (recycledCard case final card? when !hand.contains(card)) {
      recycledCard = null;
    }
    if (!enemiesMortal) {
      for (final enemy in enemies) {
        if (enemy.hp < 1) enemy.hp = 1;
      }
    }
    for (final enemy in enemies) {
      if (enemy.isDead) {
        events.add(BattleEvent(BattleEventKind.death, unit: enemy));
        // Counted now: the dead leave [enemies] right below.
        if (!enemy.def.part) enemiesDefeated++;
      }
    }
    enemies.removeWhere((e) => e.isDead);
    obstacles.removeWhere((o) => o.isDead);
    barricades.removeWhere((b) => b.isDead);

    if (player.isDead &&
        !phoenixUsed &&
        (hasRelic(Relics.phoenixCore) || hasRelic(Relics.lastBlessing))) {
      phoenixUsed = true;
      player.hp = hasRelic(Relics.phoenixCore)
          ? (player.maxHp * phoenixHeal).round()
          : 1;
      events.add(BattleEvent(BattleEventKind.blocked, unit: player));
    }
    if (player.isDead) {
      phase = BattlePhase.lost;
      events.add(const BattleEvent(BattleEventKind.lost));
    } else if (enemies.every((e) => e.def.summon)) {
      enemies.clear();
      phase = BattlePhase.won;
      events.add(const BattleEvent(BattleEventKind.won));
    }
  }

  void _updateTelegraphs() {
    for (final telegraph in telegraphs) {
      telegraph.ticksLeft--;
    }
    telegraphs.removeWhere((t) => t.ticksLeft <= 0);
    for (final action in List.of(_scheduled)) {
      if (--action.ticksLeft == action.flightTicks) _throwPose(action);
      if (action.ticksLeft > 0) continue;
      _scheduled.remove(action);
      final owner = action.owner;
      if (owner is EnemyFighter) {
        owner.pendingAttacks--;
        // Thrown attacks showed it on the throw instead.
        if (!action.thrown) owner.attackPose = attackPoseTicks;
      }
      // Attacks from inside a smoke cloud fizzle.
      if (owner != null && (owner.isDead || inSmoke(owner))) continue;
      action.action();
    }
  }

  /// Ticks until the next attack [enemy] scheduled lands, or null if it has
  /// none pending.
  int? ticksToAttack(EnemyFighter enemy) {
    int? next;
    for (final s in _scheduled) {
      if (s.owner == enemy && (next == null || s.ticksLeft < next)) {
        next = s.ticksLeft;
      }
    }
    return next;
  }

  /// Outlines [cells] for [ticks] without doing anything else.
  ///
  /// The [owner]'s warnings go away if it is stunned (see [_interrupt]).
  void warn(
    Iterable<GridPos> cells,
    int ticks, [
    TelegraphKind kind = TelegraphKind.damage,
    Fighter? owner,
  ]) {
    // Attacks that keep refreshing their warning (aimed beams) report it
    // only once.
    if (kind == TelegraphKind.damage &&
        (owner == null ||
            !telegraphs.any(
              (t) => t.owner == owner && t.kind == TelegraphKind.damage,
            ))) {
      events.add(BattleEvent(BattleEventKind.telegraph, unit: owner));
    }
    for (final cell in cells) {
      if (cell.inBounds) telegraphs.add(Telegraph(cell, kind, ticks, owner));
    }
  }

  /// Telegraphs [cells] and runs [action] when the warning runs out, unless
  /// [owner] died in the meantime.
  ///
  /// With a [lob], the owner throws it at each cell so it lands as the
  /// attack resolves. The player's throws aren't telegraphed ([telegraph]);
  /// [chip] is the card they threw it with.
  void schedule(
    Fighter? owner,
    Iterable<GridPos> cells,
    int ticks,
    void Function() action, {
    TelegraphKind kind = TelegraphKind.damage,
    Lob lob = Lob.none,
    bool telegraph = true,
    ChipDef? chip,
  }) {
    if (telegraph) warn(cells, ticks, kind, owner);
    final scheduled = _Scheduled(
      owner,
      ticks,
      action,
      lob,
      cells.toList(),
      chip,
    );
    _scheduled.add(scheduled);
    if (owner is EnemyFighter) owner.pendingAttacks++;
    // A warning no longer than the flight: thrown right away.
    if (scheduled.ticksLeft == scheduled.flightTicks) _throwPose(scheduled);
  }

  /// An enemy takes its attack pose as it throws [action]'s lob, not when
  /// the lob lands.
  void _throwPose(_Scheduled action) {
    final owner = action.owner;
    if (action.thrown && owner is EnemyFighter) {
      owner.attackPose = attackPoseTicks;
    }
  }

  /// The player lobs [lob] at [cell], thrown with [chip] (drawn as the
  /// card's own art, if it has one); [land] runs when it gets there.
  void _toss(
    GridPos cell,
    void Function() land, {
    Lob lob = Lob.ball,
    ChipDef? chip,
  }) => schedule(
    player,
    [cell],
    playerTossTicks,
    land,
    lob: lob,
    telegraph: false,
    chip: chip,
  );

  /// Where a tossed attack lands: the first target in the player's row, or
  /// the far end of it.
  GridPos _tossTarget() {
    for (var x = player.pos.x + 1; x < gridColumns; x++) {
      final cell = GridPos(x, player.pos.y);
      if (_targetAt(cell, Team.enemy) != null) return cell;
    }
    return GridPos(gridColumns - 1, player.pos.y);
  }

  /// Lobs in flight: each is thrown [lobFlightTicks] before it lands (or
  /// as soon as it is scheduled, if the warning is shorter).
  Iterable<LobView> get lobs sync* {
    for (final s in _scheduled) {
      final owner = s.owner;
      if (s.lob == Lob.none || owner == null || s.ticksLeft > s.flightTicks) {
        continue;
      }
      for (final cell in s.cells) {
        yield (
          lob: s.lob,
          from: owner,
          to: cell,
          ticksLeft: s.ticksLeft,
          flightTicks: s.flightTicks,
          chip: s.chip,
        );
      }
    }
  }

  /// Counts every status down and drops it at zero. Burning hurts once per
  /// second, starting one second after it is applied.
  void _updateStatuses(Fighter fighter) {
    for (final status in List.of(fighter.statuses.keys)) {
      final left = fighter.statuses[status]! - 1;
      if (status == Status.burning && left % ticksPerSecond == 0) {
        damage(fighter, burnDamage);
      }
      if (status == Status.regen && left % ticksPerSecond == 0) {
        fighter.hp = min(fighter.maxHp, fighter.hp + regenHeal);
      }
      if (left <= 0) {
        fighter.statuses.remove(status);
      } else {
        fighter.statuses[status] = left;
      }
    }
  }

  /// Panel and ownership timers, plus grass healing and lava burning once
  /// per second.
  void _updatePanels() {
    for (var x = 0; x < gridColumns; x++) {
      for (var y = 0; y < gridRows; y++) {
        final pos = GridPos(x, y);
        final panel = panelAt(pos);
        if (panel.smokeTicks > 0) panel.smokeTicks--;
        if (panel.ownerTimer > 0 && --panel.ownerTimer == 0) {
          panel.owner = pos.homeSide;
          final intruder = unitAt(pos);
          if (intruder != null && !canStand(intruder.team, panel.owner)) {
            displace(intruder, intruder.team == Team.player ? -1 : 1, 0, 1);
          }
        }
        final unit = unitAt(pos);
        if (panel.state == PanelState.cracked && unit != null) {
          panel.timer = crackedTicks;
        } else if (panel.timer > 0 && --panel.timer == 0) {
          panel.state = PanelState.normal;
        }
        if (unit == null || ticks % ticksPerSecond != 0) continue;
        if (panel.state == PanelState.grass) {
          unit.hp = min(unit.maxHp, unit.hp + grassHeal);
        } else if (panel.state == PanelState.lava &&
            unit.element != Element.fire &&
            !(unit is EnemyFighter && unit.def.lavaImmune) &&
            !(unit == player && hasRelic(Relics.thermalInsulator))) {
          damage(unit, lavaDamage, terrain: true);
        }
      }
    }
  }

  // ---------------------------------------------------------------- player

  void _updatePlayer(PlayerInput input) {
    if (player.barrierTicks > 0) player.barrierTicks--;
    if (parryTicks > 0) parryTicks--;
    if (guardTicks > 0) guardTicks--;
    if (chargePadTicks > 0 && --chargePadTicks == 0) chargePad = null;
    if (player.has(Status.stunned)) return;
    if (player.attackCooldown > 0) {
      player.attackCooldown--;
      return;
    }
    if (player.moveCooldown > 0) {
      player.moveCooldown--;
    } else if ((input.dx != 0 || input.dy != 0) && !player.has(Status.rooted)) {
      _tryMovePlayer(input.dx, input.dy);
    }
    if (input.cycleChip && hand.isNotEmpty) {
      selectedIndex = (selectedIndex + 1) % hand.length;
    }
    final chip = selectedChip;
    if (!input.useChip || chip == null || inSmoke(player)) return;
    if (!canAfford(chip)) return;
    if (!hasRoom(chip.def)) {
      events.add(const BattleEvent(BattleEventKind.noRoom));
      return;
    }
    _useChip(chip);
  }

  /// Whether a card that puts something on the arena has a panel for it;
  /// without one it can't be used, so it isn't lost for nothing.
  bool hasRoom(ChipDef def) {
    final front = player.pos + const GridPos(1, 0);
    return switch (def.effect) {
      SpawnObstacleEffect(
        kind: ObstacleKind.turret || ObstacleKind.medic || ObstacleKind.tesla,
      ) =>
        _gearSpot() != null,
      SpawnObstacleEffect(kind: ObstacleKind.barricade) =>
        front.inBounds && panelAt(front).walkable && barricadeAt(front) == null,
      SpawnObstacleEffect(kind: ObstacleKind.mine) =>
        [
          for (var x = enemyColumn0; x < gridColumns; x++)
            for (var y = 0; y < gridRows; y++) GridPos(x, y),
        ].any(
          (pos) =>
              panelAt(pos).walkable &&
              !panelAt(pos).mine &&
              unitAt(pos) == null,
        ),
      _ => true,
    };
  }

  /// Restores [amount] of the player's HP, up to the max.
  void heal(int amount) => player.hp = min(player.maxHp, player.hp + amount);

  /// Chain bookkeeping for a chip of [family] about to be used. Returns the
  /// damage multiplier ([chain2Multiplier], [chain3Multiplier]). The 3rd
  /// chip also sets [_chainStatus] and completes the chain. After Sobrecarga
  /// ([chainSurge]) the chip counts twice. Families that don't chain leave
  /// the chain, its window and Sobrecarga untouched.
  double _advanceChain(ChipFamily family) {
    _chainStatus = null;
    if (!family.chains) return 1;
    final step = chainSurge ? 2 : 1;
    chainSurge = false;
    if (chainCount > 0 && family == chainFamily) {
      chainCount += step;
    } else {
      chainFamily = family;
      chainCount = step;
    }
    _chainTicks = chainWindowTicks;
    if (chainCount >= 2) {
      events.add(
        BattleEvent(BattleEventKind.chain, amount: min(chainCount, 3)),
      );
    }
    switch (chainCount) {
      case 2:
        return chain2Multiplier;
      case >= 3:
        _chainStatus = switch (family) {
          ChipFamily.projectile => Status.marked,
          ChipFamily.explosive => Status.burning,
          ChipFamily.energy => Status.stunned,
          _ => Status.rooted,
        };
        chainCount = 0;
        for (final relic in relics) {
          relic.onChainComplete?.call(this);
        }
        return chain3Multiplier;
      default:
        return 1;
    }
  }

  void _tryMovePlayer(int dx, int dy) {
    // One axis per step, horizontal first, like holding a d-pad.
    final step = dx != 0 ? GridPos(dx.sign, 0) : GridPos(0, dy.sign);
    if (tryMove(player, step)) {
      player.moveCooldown = hasRelic(Relics.heavyExoskeleton)
          ? heavyMoveCooldown
          : playerMoveCooldown;
    }
  }

  /// Voluntary one-cell move. Fails when rooted, mid-attack or the cell
  /// can't be entered.
  bool tryMove(Fighter unit, GridPos step) {
    final target = unit.pos + step;
    if (unit.has(Status.rooted) ||
        (unit is EnemyFighter && unit.attacking) ||
        !canEnter(unit, target)) {
      return false;
    }
    _moveUnit(unit, target, step);
    return true;
  }

  void _useChip(ChipCard card) {
    final def = card.def;
    cardUses.update(def.usageKey, (n) => n + 1, ifAbsent: () => 1);
    final twice = overclocked;
    overclocked = false;
    _activate(def);
    // Overclock: the second use a moment later, so both can be seen.
    if (twice) {
      schedule(player, const [], overclockGapTicks, () {
        player.attackCooldown = playerAttackCooldown;
        events.add(BattleEvent(BattleEventKind.repeated, chip: def));
        _activate(def);
      }, telegraph: false);
    }
    energy -= costOf(card);
    holsterUsed = true;
    if (hasRelic(Relics.doubleTrigger) &&
        ++cardsUsed % doubleTriggerEvery == 0) {
      overclocked = true;
    }
    if (temporary.contains(card)) {
      deck.exhaust(card);
    } else if (def.exhaust && !(hasRelic(Relics.tacticalPack) && !packUsed)) {
      deck.exhaust(card);
    } else {
      if (def.exhaust) packUsed = true;
      deck.discard(card);
    }
    if (def.effect is! RecycleEffect) lastUsed = card;
    selectedIndex = hand.isEmpty ? 0 : selectedIndex % hand.length;
    player.attackCooldown = playerAttackCooldown;
    for (final relic in relics) {
      relic.onChipUsed?.call(this, def);
    }
  }

  /// Runs [def]'s effect for the player. Damage goes through terrain, chain
  /// and relic bonuses, in that order.
  void _activate(ChipDef def) {
    events.add(BattleEvent(BattleEventKind.chipUsed, chip: def));
    player
      ..pose = def.pose
      ..lastChip = def;
    var family = def.family;
    if (wildcard && family.chains) {
      wildcard = false;
      if (chainCount > 0) {
        family = chainFamily!;
        events.add(
          BattleEvent(BattleEventKind.wildcard, chip: def, family: family),
        );
      }
    }
    // Place of this card in the chain, for Pulso Ressonante.
    final link = min(
      3,
      (family.chains && chainFamily == family ? chainCount : 0) +
          (chainSurge ? 2 : 1),
    );
    final chain = _advanceChain(family);
    final ammo = def.family == ChipFamily.projectile ? projectileBonus : 0;
    final spends = _spendsBonus(def);
    _homingCell = null;
    if (homingShots > 0 && def.firesShots) {
      if (weakestEnemy() case final target?) {
        homingShots--;
        _homingCell = target.pos;
      }
    }
    final bonus = spends ? attackBonus : 0;
    final base = switch (def.effect) {
      ChainScaleEffect() => def.damage * link,
      StackingShotEffect() => def.damage + stackBonus(def),
      _ => def.damage,
    };
    var damage = boosted(player, base + bonus + ammo);
    damage = (damage * chain).round();
    for (final relic in relics) {
      damage = relic.modifyDamage?.call(this, def, damage) ?? damage;
    }
    final status = _chainStatus;
    switch (def.effect) {
      case ProjectileEffect(:final pattern) when def.pose == ChipPose.toss:
        final shot = Projectile(
          team: Team.player,
          pos: _tossTarget(),
          dir: 1,
          stepTicks: 0,
          damage: damage,
          pattern: pattern,
          element: def.tint,
          family: def.family,
          status: status,
          fx: def.fx,
        );
        _toss(shot.pos, () => _impact(shot, Team.enemy), chip: def);
      case ProjectileEffect(:final pattern, :final farBonus):
        // Mira Assistida sends the shot to its own target: the bonus (and
        // the tracer, see _fire) follow it.
        final far = _homingCell ?? _tossTarget();
        final back =
            far.x == gridColumns - 1 && _targetAt(far, Team.enemy) != null;
        if (def.fx == ChipFx.beam) {
          // Until the shot has crossed the row.
          beams.add(Beam(gridColumns + 2, element: def.tint));
        }
        _fire(
          def,
          back ? damage + farBonus : damage,
          pattern: pattern,
          status: status,
          // Only to tell, on the hit, that the bonus landed.
          onHit: back && farBonus > 0 ? def.effect : null,
        );
      case GrenadeEffect(
        :final distance,
        :final pattern,
        :final panel,
        :final smokeTicks,
        :final stunTicks,
        :final wetTicks,
        :final shieldTicks,
        :final crack,
        :final homing,
        :final backColumn,
        :final implode,
      ):
        final target = backColumn
            ? GridPos(gridColumns - 1, 1)
            : (homing ? weakestEnemy()?.pos : null) ??
                  player.pos + GridPos(distance, 0);
        final shot = Projectile(
          team: Team.player,
          pos: target,
          dir: 1,
          stepTicks: 0,
          damage: damage,
          pattern: pattern,
          element: def.tint,
          family: def.family,
          status: status,
          fx: def.fx,
          halfSplash: !backColumn,
        );
        void land() {
          if (def.fx == ChipFx.quake) {
            events.add(BattleEvent(BattleEventKind.quake));
          }
          // Who is in the blast, before the hit can push or kill them.
          final caught = {
            if (stunTicks > 0 || wetTicks > 0 || shieldTicks > 0)
              for (final offset in pattern)
                ?_targetAt(target + offset, Team.enemy),
          };
          // The pulse drops shields first, so they don't stop its own hit.
          for (final unit in caught) {
            if (unit is EnemyFighter && unit.def.frontShield) {
              unit.shieldDown = max(unit.shieldDown, shieldTicks);
            }
          }
          // Who is off the center, before the hit can push or kill them.
          final pulled = [
            if (implode)
              for (final offset in pattern)
                if (offset != const GridPos(0, 0))
                  if (_targetAt(target + offset, Team.enemy) case final unit?)
                    (unit, offset),
          ];
          _impact(shot, Team.enemy);
          for (final (unit, offset) in pulled) {
            if (unit.isDead) continue;
            displace(unit, -offset.x.sign, -offset.y.sign, 1, byPlayer: true);
          }
          for (final unit in caught) {
            if (stunTicks > 0) unit.applyStatus(Status.stunned, stunTicks);
            if (wetTicks > 0) unit.applyStatus(Status.wet, wetTicks);
          }
          if (panel != null && target.inBounds && panelAt(target).walkable) {
            setPanel(target, panel);
          }
          if (smokeTicks > 0 && target.inBounds) {
            panelAt(target).smokeTicks = smokeTicks;
          }
          if (crack) {
            for (final offset in pattern) {
              final cell = target + offset;
              if (cell.inBounds && panelAt(cell).state == PanelState.normal) {
                setPanel(cell, PanelState.cracked);
              }
            }
          }
        }

        if (backColumn) {
          schedule(
            player,
            [for (final offset in pattern) target + offset],
            barrageWarnTicks,
            land,
            lob: playerLob(def),
            chip: def,
          );
        } else {
          _toss(lob: playerLob(def), chip: def, target, land);
        }
      case CrackEffect() ||
          PushEffect() ||
          PullEffect() ||
          SpearEffect() ||
          StatusShotEffect() ||
          BounceEffect():
        if (def.fx == ChipFx.beam) {
          // Until the shot has crossed the row.
          beams.add(Beam(gridColumns + 2, element: def.tint));
        }
        _fire(
          def,
          def.damage == 0 ? 0 : damage,
          onHit: def.effect,
          status: status,
        );
      case ChainScaleEffect():
        _fire(def, damage, status: status);
        if (def.fx == ChipFx.rings) rings.add(Ring(link));
      case DynamiteEffect(:final distance, :final fuse):
        final target = player.pos + GridPos(distance, 0);
        final payload = Projectile(
          team: Team.player,
          pos: target,
          dir: 1,
          stepTicks: 0,
          damage: damage,
          pattern: const GrenadeEffect().pattern,
          element: def.tint,
          family: def.family,
          status: status,
          fx: def.fx,
          halfSplash: true,
        );
        _toss(chip: def, target, () {
          if (!target.inBounds) return;
          obstacles.add(
            Obstacle(
              ObstacleKind.dynamite,
              pos: target,
              hp: 1,
              team: Team.player,
              ticksLeft: fuse,
              payload: payload,
            ),
          );
        });
      case StickyBombEffect(:final delay):
        final victim = _targetAt(_tossTarget(), Team.enemy);
        if (victim != null) {
          // Stuck on, not a hit: the blast flashes later.
          stickies.add(StickyBomb(victim, delay));
          final bomb = damage;
          schedule(player, const [], delay, telegraph: false, () {
            _impact(
              Projectile(
                team: Team.player,
                pos: victim.pos,
                dir: 1,
                stepTicks: 0,
                damage: bomb,
                pattern: const GrenadeEffect().pattern,
                element: def.tint,
                family: def.family,
              ),
              Team.enemy,
              carrier: victim,
            );
          });
        }
      case HomingEffect(:final count):
        homingShots += count;
      case WildcardEffect():
        wildcard = true;
      case AttackChargesEffect(:final count, :final amount):
        attackCharges = count;
        chargeBonus = amount;
      case HealEffect(:final amount):
        heal(amount);
      case DamageBoostEffect(:final amount):
        damageBonus += amount;
      case EnergyBurstEffect(:final amount):
        energy += amount;
        energyBonus += amount;
        energyGlowTicks = energyGlowLength;
      case EnergyMaxEffect(:final amount):
        energyMax += amount;
        energyGlowTicks = energyGlowLength;
      case GaugeSpeedEffect(:final percent):
        // Copies multiply: +20% twice is ×1.2 × 1.2 = +44%, so every copy
        // cuts the fill time by the same share.
        gaugeSpeedBonus =
            ((100 + gaugeSpeedBonus) * (100 + percent) / 100 - 100).round();
        gaugeGlowTicks = energyGlowLength;
      case BurstEffect(:final count, :final gapTicks):
        final from = _homingCell;
        if (def.fx == ChipFx.beam) {
          // Until the last shot has crossed the row.
          beams.add(
            Beam((count - 1) * gapTicks + gridColumns + 2, element: def.tint),
          );
        }
        _fire(def, damage, status: status);
        for (var i = 1; i < count; i++) {
          schedule(
            player,
            const [],
            i * gapTicks,
            () => _fire(def, damage, status: status, from: from),
            telegraph: false,
          );
        }
      case final MeleeEffect melee:
        _melee(def, melee, damage, status);
      case RowStrikeEffect(:final fromColumn, :final panel):
        final from = fromColumn ?? player.pos.x + 1;
        if (def.fx == ChipFx.beam) {
          beams.add(Beam(rowBeamTicks, element: def.tint, pierce: true));
        }
        if (panel != null) {
          for (var x = from; x < gridColumns; x++) {
            final cell = GridPos(x, player.pos.y);
            if (_targetAt(cell, Team.enemy) == null) continue;
            if (panelAt(cell).walkable) setPanel(cell, panel);
            break;
          }
        }
        for (var x = from; x < gridColumns; x++) {
          strike(
            GridPos(x, player.pos.y),
            damage,
            Team.enemy,
            def.tint,
            family: def.family,
            status: status,
          );
        }
      case BarrierEffect(:final ticks, :final charges):
        player
          ..barrierTicks = _lasting(ticks)
          ..barrierCharges = charges;
      case DashEffect(:final melee):
        if (!player.has(Status.rooted)) {
          var to = player.pos;
          while (true) {
            final next = to + const GridPos(1, 0);
            if (!canEnter(player, next)) break;
            to = next;
          }
          if (to != player.pos) {
            trails.add(Trail(player.pos, to));
            _moveUnit(player, to, const GridPos(1, 0));
          }
        }
        _melee(def, melee, damage, status);
      case CleanseEffect(:final heal):
        final cleared = player.statuses.keys.where((s) => s.harmful).length;
        player.statuses.removeWhere((s, _) => s.harmful);
        if (cleared > 0) {
          events.add(BattleEvent(BattleEventKind.cleansed, amount: cleared));
        }
        this.heal(heal);
      case SelfStatusEffect(:final status, :final ticks):
        player.applyStatus(status, ticks);
      case DrawEffect(:final count):
        // The card used still counts in the hand until it is discarded.
        final before = {...hand};
        deck.draw(min(count, maxHand + 1 - hand.length));
        _markFresh(before);
      case PanelChangeEffect(:final state):
        for (var x = 0; x < gridColumns; x++) {
          for (var y = 0; y < gridRows; y++) {
            final pos = GridPos(x, y);
            if (ownerAt(pos) == Team.player && panelAt(pos).walkable) {
              setPanel(pos, state);
            }
          }
        }
      case AreaStealEffect(:final ticks, :final hitDamage):
        _stealArea(ticks, hitDamage);
      case SpawnObstacleEffect(:final kind, :final amount, :final count):
        spawnObstacle(
          kind,
          amount,
          tossed: def.pose == ChipPose.toss,
          count: count,
          element: def.tint,
          chip: def,
        );
      case StatusAllEffect(:final status, :final ticks):
        if (def.fx == ChipFx.glitch) glitchTicks = ticks;
        for (final enemy in enemies) {
          if (!enemy.isDead && !enemy.hidden) enemy.applyStatus(status, ticks);
        }
      case ProjectileBonusEffect(:final amount):
        projectileBonus += amount;
      case StackingShotEffect():
        stackUses.update(def.id, (n) => n + 1, ifAbsent: () => 1);
        _fire(def, damage, status: status);
      case ExecuteEffect() ||
          WetShockEffect() ||
          ConductorEffect() ||
          AnchorEffect():
        _fire(def, damage, onHit: def.effect, status: status);
      case KindStrikeEffect(:final kind):
        for (final enemy in List.of(enemies)) {
          if (enemy.isDead || enemy.hidden || enemy.def.kind != kind) continue;
          zaps.add(Zap(enemy.pos));
          strike(
            enemy.pos,
            damage,
            Team.enemy,
            def.tint,
            family: def.family,
            status: status,
          );
        }
      case SweepEffect():
        for (var y = 0; y < gridRows; y++) {
          for (var x = player.pos.x + 1; x < gridColumns; x++) {
            final cell = GridPos(x, y);
            if (_targetAt(cell, Team.enemy) == null) continue;
            zaps.add(Zap(cell, style: ZapStyle.laser));
            strike(
              cell,
              damage,
              Team.enemy,
              def.tint,
              family: def.family,
              status: status,
            );
            break;
          }
        }
      case DetonateEffect():
        for (final enemy in List.of(enemies)) {
          if (enemy.isDead || enemy.hidden || !enemy.has(Status.burning)) {
            continue;
          }
          enemy.statuses.remove(Status.burning);
          flashes.add(
            HitFlash.ground(enemy.pos, FlashKind.explosion, Element.fire),
          );
          this.damage(enemy, damage, element: def.tint, family: def.family);
        }
      case ParryEffect(:final ticks):
        parryTicks = ticks;
        parryDamage = damage;
      case AddCardsEffect(:final chipId, :final count):
        final added = Chips.byId(chipId);
        if (added != null) {
          for (var i = 0; i < count && hand.length <= maxHand; i++) {
            final card = ChipCard(added);
            temporary.add(card);
            deck.addToHand(card);
            freshCards[card] = freshCardTicks;
          }
        }
      case RecycleEffect():
        if (lastUsed case final card? when deck.takeFromDiscard(card)) {
          freshCards[card] = freshCardTicks;
          recycledCard = card;
        }
      case CarryEnergyEffect():
        carryEnergy = true;
      case DiscountNextHandEffect(:final amount):
        nextHandDiscount += amount;
      case EnemyRowPanelEffect(:final state):
        for (var x = 0; x < gridColumns; x++) {
          final cell = GridPos(x, player.pos.y);
          if (ownerAt(cell) != Team.player && panelAt(cell).walkable) {
            setPanel(cell, state);
          }
        }
      case RepairPanelsEffect():
        for (var x = 0; x < gridColumns; x++) {
          for (var y = 0; y < gridRows; y++) {
            final cell = GridPos(x, y);
            final state = panelAt(cell).state;
            if (ownerAt(cell) == Team.player && (state != PanelState.normal)) {
              setPanel(cell, PanelState.normal);
            }
          }
        }
      case ChargePadEffect(:final ticks, :final percent):
        chargePad = player.pos;
        chargePadTicks = _lasting(ticks);
        chargePadPercent = percent;
      case PushAllEffect(:final steps):
        final pushed = [
          for (final enemy in enemies)
            if (!enemy.isDead && !enemy.hidden) enemy,
        ]..sort((a, b) => b.pos.x.compareTo(a.pos.x));
        for (final enemy in pushed) {
          displace(enemy, 1, 0, steps, byPlayer: true);
        }
      case GuardEffect(:final ticks):
        guardTicks = ticks;
      case EmergencyHealEffect(:final threshold, :final urgent, :final normal):
        final urgentNow = player.hp < player.maxHp * threshold;
        if (urgentNow) {
          events.add(BattleEvent(BattleEventKind.emergency, unit: player));
        }
        heal(urgentNow ? urgent : normal);
      case NoEffect() || WhisperEffect():
        events.add(BattleEvent(BattleEventKind.fizzled, chip: def));
      case TractorEffect(:final steps):
        final row = player.pos.y;
        final pulled = [
          for (final enemy in enemies)
            if (!enemy.hidden &&
                enemy.pos.x > player.pos.x &&
                enemy.cells.any((c) => c.y == row))
              enemy,
        ]..sort((a, b) => a.pos.x.compareTo(b.pos.x));
        for (final enemy in pulled) {
          displace(enemy, -1, 0, steps, byPlayer: true, force: true);
          zaps.add(Zap(enemy.pos, style: ZapStyle.tractor));
        }
      case ChainSurgeEffect():
        chainSurge = true;
      case RepeatNextEffect():
        overclocked = true;
    }
    if (spends) {
      damageBonus = 0;
      if (attackCharges > 0) attackCharges--;
    }
    _homingCell = null;
  }

  /// Living, visible enemy with the least HP; ties go to the front one,
  /// then the top one.
  EnemyFighter? weakestEnemy() {
    final targets = [
      for (final enemy in enemies)
        if (!enemy.isDead && !enemy.hidden) enemy,
    ];
    if (targets.isEmpty) return null;
    int score(EnemyFighter e) =>
        (e.hp * gridColumns + e.pos.x) * gridRows + e.pos.y;
    return targets.reduce((a, b) => score(a) <= score(b) ? a : b);
  }

  /// Attacks that deal damage take Bala Oca and Adrenalina bonuses, and use
  /// them up; damage-free shots (Gancho, Mira Laser) leave them.
  bool _spendsBonus(ChipDef def) =>
      def.damage > 0 &&
      switch (def.effect) {
        ProjectileEffect() ||
        GrenadeEffect() ||
        CrackEffect() ||
        PushEffect() ||
        PullEffect() ||
        SpearEffect() ||
        StatusShotEffect() ||
        BurstEffect() ||
        MeleeEffect() ||
        DashEffect() ||
        RowStrikeEffect() ||
        ChainScaleEffect() ||
        BounceEffect() ||
        StickyBombEffect() ||
        DynamiteEffect() ||
        StackingShotEffect() ||
        ExecuteEffect() ||
        WetShockEffect() ||
        ConductorEffect() ||
        AnchorEffect() ||
        KindStrikeEffect() ||
        SweepEffect() => true,
        _ => false,
      };

  /// Player shot along the row, one cell per tick.
  ///
  /// A card with [ChipFx.sniper] (Rifle de Precisão, Trepadeira Neural,
  /// Mira Laser...) also streaks its tracer, in its [ChipDef.corFx], to
  /// where the shot is headed: the first target of the row, or the
  /// Mira Assistida's.
  void _fire(
    ChipDef def,
    int damage, {
    List<GridPos> pattern = const [GridPos(0, 0)],
    ChipEffect? onHit,
    Status? status,
    GridPos? from,
  }) {
    if (def.fx == ChipFx.sniper) {
      zaps.add(
        Zap(
          from ?? _homingCell ?? _tossTarget(),
          style: ZapStyle.tracer,
          corFx: def.corFx,
        ),
      );
    }
    projectiles.add(
      Projectile(
        team: Team.player,
        // A homing shot appears on its target and lands on the next tick.
        pos: from ?? _homingCell ?? player.pos + const GridPos(1, 0),
        dir: 1,
        stepTicks: 0,
        damage: damage,
        pattern: pattern,
        element: def.tint,
        family: def.family,
        onHit: onHit,
        status: status,
        fx: def.fx,
        shooter: player,
      ),
    );
  }

  /// Pushes the neutral strip one column forward: the first column not
  /// owned by the player becomes theirs and the enemy column right behind
  /// the neutral strip turns neutral, both for [ticks]. Enemies standing in
  /// the taken column take [hitDamage] and are pushed back; panels still
  /// occupied after the push stay the enemy's.
  ///
  /// While a push is still running, using it again only adds [ticks] to it.
  /// A column of the player's own side held by the enemy is simply taken
  /// back.
  void _stealArea(int ticks, int hitDamage) {
    final pushed = [
      for (var x = 0; x < gridColumns; x++)
        for (var y = 0; y < gridRows; y++)
          if (panels[x][y] case final panel
              when panel.ownerTimer > 0 &&
                  ((panel.owner == Team.player &&
                          GridPos(x, y).homeSide == Team.neutral) ||
                      (panel.owner == Team.neutral &&
                          GridPos(x, y).homeSide == Team.enemy)))
            panel,
    ];
    if (pushed.isNotEmpty) {
      for (final panel in pushed) {
        panel.ownerTimer += ticks;
      }
      return;
    }
    final x = _frontStealColumn();
    if (x == null) return;
    // Taking back its own side also returns the neutral panels the enemy
    // pushed into (see [enemyStealArea]).
    if (x < playerColumns) {
      for (var c = 0; c < gridColumns; c++) {
        for (var y = 0; y < gridRows; y++) {
          final cell = GridPos(c, y);
          final panel = panelAt(cell);
          if (cell.homeSide != Team.neutral || panel.owner != Team.enemy) {
            continue;
          }
          panel
            ..owner = Team.neutral
            ..ownerTimer = 0;
        }
      }
    }
    // The enemy column behind the neutral strip turns neutral.
    final behind = x + neutralColumns;
    if (x == playerColumns && behind < gridColumns) {
      for (var y = 0; y < gridRows; y++) {
        final panel = panelAt(GridPos(behind, y));
        if (panel.owner != Team.enemy) continue;
        panel
          ..owner = Team.neutral
          ..ownerTimer = ticks;
      }
    }
    for (var y = 0; y < gridRows; y++) {
      final unit = unitAt(GridPos(x, y));
      if (unit == null || unit.team != Team.enemy) continue;
      damage(unit, hitDamage);
      displace(unit, 1, 0, 1, byPlayer: true);
    }
    for (var y = 0; y < gridRows; y++) {
      final cell = GridPos(x, y);
      if (unitAt(cell)?.team == Team.enemy) continue;
      panelAt(cell)
        ..owner = Team.player
        ..ownerTimer = ticks;
    }
    for (final enemy in List.of(enemies)) {
      enemy.def.behavior.onAreaStolen(enemy, this, x);
    }
  }

  /// Roubo de Área in reverse, for enemies: pushes the neutral strip one
  /// column toward the player. The first column (from the right) not owned
  /// by the enemy becomes theirs and the player column right in front of the
  /// neutral strip turns neutral, both for [ticks] (0 = for good). Player
  /// units standing in the taken column are pushed back; panels still
  /// occupied after the push stay the player's.
  void enemyStealArea([int ticks = 0]) {
    int? x;
    for (var c = gridColumns - 1; c >= 0 && x == null; c--) {
      for (var y = 0; y < gridRows; y++) {
        if (ownerAt(GridPos(c, y)) != Team.enemy) {
          x = c;
          break;
        }
      }
    }
    if (x == null) return;
    int timerFor(GridPos cell) =>
        cell.homeSide == panelAt(cell).owner ? 0 : ticks;
    // The player column in front of the neutral strip turns neutral.
    final front = x - neutralColumns;
    if (x == enemyColumn0 - 1 && front >= 0) {
      for (var y = 0; y < gridRows; y++) {
        final cell = GridPos(front, y);
        final panel = panelAt(cell);
        if (panel.owner != Team.player) continue;
        panel.owner = Team.neutral;
        panel.ownerTimer = timerFor(cell);
      }
    }
    for (var y = 0; y < gridRows; y++) {
      final unit = unitAt(GridPos(x, y));
      if (unit == null || unit.team != Team.player) continue;
      displace(unit, -1, 0, 1);
    }
    for (var y = 0; y < gridRows; y++) {
      final cell = GridPos(x, y);
      if (unitAt(cell)?.team == Team.player) continue;
      panelAt(cell).owner = Team.enemy;
      panelAt(cell).ownerTimer = timerFor(cell);
    }
  }

  int? _frontStealColumn() {
    for (var x = 0; x < gridColumns; x++) {
      for (var y = 0; y < gridRows; y++) {
        if (ownerAt(GridPos(x, y)) != Team.player) return x;
      }
    }
    return null;
  }

  /// [tossed] rocks and mines only appear a toss's flight later (if their
  /// cell is still free); nothing is drawn flying there.
  ///
  /// [amount] overrides the kind's default (see [SpawnObstacleEffect]).
  /// [ticks] of player gear, longer with Kit de Engenharia.
  int _lasting(int ticks) => hasRelic(Relics.engineeringKit)
      ? (ticks * engineeringKitBonus).round()
      : ticks;

  void spawnObstacle(
    ObstacleKind kind,
    int? amount, {
    bool tossed = false,
    int count = 1,
    Element element = Element.elec,
    ChipDef? chip,
  }) {
    final before = {...obstacles, ...barricades};
    // Mines are seen flying to their panels; rocks fall in from above.
    void place(GridPos pos, void Function() put) {
      void landed() {
        final was = {...obstacles, ...barricades};
        put();
        _markSummoned(was);
      }

      tossed
          ? _toss(
              pos,
              landed,
              lob: kind == ObstacleKind.mine ? Lob.ball : Lob.none,
              chip: chip,
            )
          : landed();
    }

    bool free(GridPos pos) =>
        pos.inBounds && panelAt(pos).walkable && unitAt(pos) == null;
    switch (kind) {
      // Only stuck in the ground by the Lança's shot, or thrown by the TNT.
      case ObstacleKind.spear || ObstacleKind.dynamite:
        return;
      case ObstacleKind.rock:
        final pos = player.pos + const GridPos(1, 0);
        if (!free(pos)) return;
        place(pos, () {
          if (free(pos)) {
            obstacles.add(Obstacle(kind, pos: pos, hp: amount ?? rockHp));
          }
        });
      case ObstacleKind.barricade:
        final pos = player.pos + const GridPos(1, 0);
        bool open() =>
            pos.inBounds && panelAt(pos).walkable && barricadeAt(pos) == null;
        if (!open()) return;
        place(pos, () {
          if (open()) {
            barricades.add(Obstacle(kind, pos: pos, hp: amount ?? rockHp));
          }
        });
      case ObstacleKind.reflector:
        // On the player's own panel: it only bounces enemy shots, and the
        // player walks and shoots through it.
        obstacles.add(
          Obstacle(
            kind,
            pos: player.pos,
            hp: 1,
            team: Team.player,
            ticksLeft: _lasting(amount ?? reflectorTicks),
          ),
        );
      case ObstacleKind.turret:
        // Back of the player's row; if the player stands there, the first
        // free panel in front of them.
        final pos = _gearSpot();
        if (pos == null) return;
        obstacles.add(
          Obstacle(
            kind,
            pos: pos,
            hp: turretHp,
            team: Team.player,
            element: element,
            ticksLeft: _lasting(amount ?? turretTicks),
          ),
        );
      case ObstacleKind.decoy:
        // On the player's own panel: hits there still land on the player
        // until they step away.
        final pos = player.pos;
        obstacles.add(
          Obstacle(
            kind,
            pos: pos,
            hp: decoyHp,
            team: Team.player,
            ticksLeft: _lasting(amount ?? decoyTicks),
          ),
        );
      case ObstacleKind.medic:
        // Back of the player's row, like the Drone.
        final pos = _gearSpot();
        if (pos == null) return;
        obstacles.add(
          Obstacle(
            kind,
            pos: pos,
            hp: medicHp,
            team: Team.player,
            ticksLeft: _lasting(amount ?? medicTicks),
          ),
        );
      case ObstacleKind.tesla:
        // The frontmost free panel of the player's side in their row; behind
        // them if they stand at the front.
        final pos = _gearSpot(fromFront: true);
        if (pos == null) return;
        obstacles.add(
          Obstacle(
            kind,
            pos: pos,
            hp: teslaHp,
            team: Team.player,
            ticksLeft: _lasting(amount ?? teslaTicks),
          ),
        );
      case ObstacleKind.mine:
        final spots = [
          for (var x = enemyColumn0; x < gridColumns; x++)
            for (var y = 0; y < gridRows; y++)
              if (GridPos(x, y) case final pos
                  when panelAt(pos).walkable &&
                      !panelAt(pos).mine &&
                      unitAt(pos) == null)
                pos,
        ];
        spots.shuffle(random);
        for (final pos in spots.take(count)) {
          place(pos, () {
            if (panelAt(pos).walkable) {
              panelAt(pos).mineDamage = amount ?? mineDamage;
              panelAt(pos).mineFreshTicks = summonTicks;
            }
          });
        }
    }
    _markSummoned(before);
  }

  /// Melee hit of [def] with [effect]'s shape, for [damage].
  void _melee(ChipDef def, MeleeEffect effect, int damage, Status? status) {
    final MeleeEffect(
      :pattern,
      :stunTicks,
      :push,
      :crack,
      :slash,
      :slashH,
      :inflict,
      :tipPush,
      :tipPull,
      :recoil,
      :lifesteal,
    ) = effect;
    final hitsBefore = hits.length;
    final tip = player.pos + pattern.last;
    final struck = <Fighter>{};
    final front = player.pos + const GridPos(1, 0);
    if (slash && front.inBounds) {
      flashes.add(
        HitFlash(
          front,
          FlashKind.slash,
          def.tint == Element.neutral ? null : def.tint,
        ),
      );
    }
    if (slashH && front.inBounds) {
      flashes.add(
        HitFlash(
          front,
          FlashKind.slashH,
          def.tint == Element.neutral ? null : def.tint,
        ),
      );
    }
    final cut = def.fx == ChipFx.cut;
    if (def.fx == ChipFx.quake) events.add(BattleEvent(BattleEventKind.quake));
    for (final offset in pattern) {
      final cell = player.pos + offset;
      if (cut && cell.inBounds) flashes.add(HitFlash(cell, FlashKind.cut));
      // Sparks from the hand to every panel hit (Cacetete, Chicote).
      if (def.fx == ChipFx.bolt && cell.inBounds) zaps.add(Zap(cell));
      strike(
        player.pos + offset,
        damage,
        Team.enemy,
        def.tint,
        family: def.family,
        status: status,
        struck: struck,
        flash: !slash && !slashH && !cut,
      );
    }
    final steps = push + (hasRelic(Relics.servoArm) ? 1 : 0);
    for (final unit in struck) {
      if (_passesThrough(unit, def.family)) continue;
      if (stunTicks > 0) unit.applyStatus(Status.stunned, stunTicks);
      if (inflict != null) unit.applyStatus(inflict, statusTicks(inflict));
      final pushed = steps + (unit.occupies(tip) ? tipPush : 0);
      if (pushed > 0 && !unit.isDead) {
        displace(unit, 1, 0, pushed, byPlayer: true);
      }
      if (tipPull > 0 && unit.occupies(tip) && !unit.isDead) {
        displace(unit, -1, 0, tipPull, byPlayer: true);
      }
    }
    if (lifesteal) {
      var dealt = 0;
      for (final hit in hits.skip(hitsBefore)) {
        if (hit.target is EnemyFighter) dealt += hit.amount;
      }
      if (dealt > 0) {
        // A red streak from each victim back to the player, before the heal.
        for (final hit in hits.skip(hitsBefore)) {
          if (hit.target is! EnemyFighter) continue;
          zaps.add(
            Zap(
              player.pos,
              from: hit.target.pos,
              style: ZapStyle.tracer,
              corFx: Pico.red,
            ),
          );
        }
        heal(dealt ~/ 2);
      }
    }
    if (recoil > 0 && !player.has(Status.rooted)) {
      final step = GridPos(-recoil, 0);
      final back = player.pos + step;
      if (canEnter(player, back)) {
        final from = player.pos;
        _moveUnit(player, back, step);
        // Ice may slide them further: the trail covers it all.
        trails.add(Trail(from, player.pos));
      }
    }
    if (crack) {
      for (final offset in pattern) {
        final cell = player.pos + offset;
        if (cell.inBounds && panelAt(cell).state == PanelState.normal) {
          setPanel(cell, PanelState.cracked);
        }
      }
    }
  }

  // ------------------------------------------------------------- movement

  /// Every voluntary step goes through here: a cracked panel left behind
  /// becomes a hole, and stepping onto ice keeps the unit sliding along [dir]
  /// until the next cell can't be entered.
  void _moveUnit(Fighter unit, GridPos to, GridPos dir) {
    _step(unit, to);
    if (panelAt(unit.pos).state != PanelState.ice || _iceProof(unit)) return;
    while (canEnter(unit, unit.pos + dir)) {
      _step(unit, unit.pos + dir);
    }
  }

  /// Moves [unit] one cell, cracking what it leaves and setting off mines
  /// where it lands.
  ///
  /// Wide units crack only the panels they really leave and set off mines
  /// only on the panels they newly reach.
  void _step(Fighter unit, GridPos to) {
    final from = _cellsAt(unit, unit.pos);
    final into = _cellsAt(unit, to);
    if (!_iceProof(unit)) {
      for (final cell in from) {
        if (!into.contains(cell) && panelAt(cell).state == PanelState.cracked) {
          setPanel(cell, PanelState.hole);
        }
      }
    }
    unit.pos = to;
    setOffMines(unit, skip: from);
  }

  /// Sets off the mines under [unit], except on the [skip] cells it was
  /// already covering. Each mine is cleared before it hurts, so it can only
  /// go off once. The blast comes from below ([pointBlank]): it reaches
  /// units hidden or burrowed underground, which nothing else can hit.
  void setOffMines(Fighter unit, {Iterable<GridPos> skip = const []}) {
    for (final cell in _cellsAt(unit, unit.pos)) {
      if (skip.contains(cell) || !cell.inBounds) continue;
      final panel = panelAt(cell);
      if (!panel.mine) continue;
      final amount = panel.mineDamage;
      panel.mineDamage = 0;
      flashes.add(HitFlash.ground(cell));
      damage(unit, amount, pointBlank: true);
    }
  }

  /// Whether any cell [unit] covers has a smoke cloud: it can't attack.
  bool inSmoke(Fighter unit) => _cellsAt(
    unit,
    unit.pos,
  ).any((cell) => cell.inBounds && panelAt(cell).smoky);

  /// Cells [unit] covers when standing at [pos].
  List<GridPos> _cellsAt(Fighter unit, GridPos pos) => unit is EnemyFighter
      ? [for (final offset in unit.def.footprint) pos + offset]
      : [pos];

  /// An attack move (Tanque's charge, Capanga Corpo-a-Corpo's lunge): one
  /// step that ignores sides and occupants but, like any step, cracks what
  /// it leaves and sets off mines. Holes are the caller's business.
  void stepOver(Fighter unit, GridPos to) => _step(unit, to);

  /// Forced movement (push, pull, knock-back), resolved cell by cell:
  /// - free cell on the unit's side: move in, and keep going if steps remain;
  /// - occupied cell: both units collide;
  /// - edge or the other side: the unit hits the wall;
  /// - hole: the unit falls and returns to where it started;
  /// - ice: the unit slides on, ignoring the step count.
  ///
  /// Units several panels big check every cell they would cover.
  /// [byPlayer] marks collisions the player caused, for relics; [force]
  /// moves units that are not [Fighter.pushable] (pulls); [soft] stops it
  /// short of another unit instead of colliding.
  void displace(
    Fighter unit,
    int dx,
    int dy,
    int steps, {
    bool byPlayer = false,
    bool force = false,
    bool soft = false,
  }) {
    if ((!unit.pushable && !force) || unit.isDead) return;
    final origin = unit.pos;
    final dir = GridPos(dx, dy);
    var left = steps;
    var sliding = false;
    while (left > 0 || sliding) {
      final next = unit.pos + dir;
      final cells = _cellsAt(unit, next);
      if (cells.any((c) => !c.inBounds || !canStand(unit.team, ownerAt(c)))) {
        _collide(unit, null, byPlayer);
        return;
      }
      final other = cells
          .map(unitAt)
          .firstWhere((u) => u != null && u != unit, orElse: () => null);
      if (other != null) {
        if (!soft) _collide(unit, other, byPlayer);
        return;
      }
      if (cells.any((c) => !panelAt(c).walkable)) {
        unit.pos = origin;
        fall(unit);
        return;
      }
      _step(unit, next);
      if (panelAt(next).state == PanelState.ice && !_iceProof(unit)) {
        sliding = true;
      }
      left--;
    }
  }

  /// Botas de Gelo: the player neither slides nor breaks cracked panels.
  bool _iceProof(Fighter unit) =>
      unit is PlayerFighter && hasRelic(Relics.iceBoots);

  void fall(Fighter unit) {
    damage(unit, fallDamage);
    unit.applyStatus(Status.stunned, fallStunTicks);
  }

  /// Turns [cells] into holes at once. Whoever stands on one falls: takes
  /// [fallDamage], climbs out on a neighbouring panel of its side (any free
  /// panel of its side if no neighbour is free) and is stunned.
  void collapse(Iterable<GridPos> cells) {
    final victims = [for (final cell in cells) ?unitAt(cell)];
    for (final cell in cells) {
      setPanel(cell, PanelState.hole);
    }
    for (final unit in victims.toSet()) {
      if (unit.pushable) {
        final landing = _landingFor(unit);
        if (landing != null) _step(unit, landing);
      }
      fall(unit);
    }
  }

  GridPos? _landingFor(Fighter unit) {
    const sides = [
      GridPos(0, -1),
      GridPos(0, 1),
      GridPos(-1, 0),
      GridPos(1, 0),
    ];
    for (final side in sides) {
      if (canEnter(unit, unit.pos + side)) return unit.pos + side;
    }
    for (var x = 0; x < gridColumns; x++) {
      for (var y = 0; y < gridRows; y++) {
        if (canEnter(unit, GridPos(x, y))) return GridPos(x, y);
      }
    }
    return null;
  }

  /// [unit] crashes into [other], or into a wall when [other] is null.
  void _collide(Fighter unit, Fighter? other, bool byPlayer) {
    final heavy = [
      unit,
      other,
    ].any((u) => u is Obstacle && u.kind == ObstacleKind.rock);
    final collision = Collision(
      heavy ? rockCollisionDamage : collisionDamage,
      collisionStunTicks,
    );
    if (byPlayer) {
      for (final relic in relics) {
        relic.onCollision?.call(this, collision);
      }
    }
    for (final hit in [unit, ?other]) {
      damage(hit, collision.damage);
      hit.applyStatus(Status.stunned, collision.stunTicks);
      if (hit is EnemyFighter && hit.def.frontShield) {
        hit.shieldDown = shieldDownTicks;
      }
    }
  }

  /// Drags [target] to the front column of its side (wherever stolen
  /// panels put it), stopping short of anything in the way; stuns it if it
  /// can't move. Pulls every unit, even those that can't be pushed.
  void _pull(Fighter target) {
    var distance = 0;
    while (_cellsAt(target, target.pos + GridPos(-distance - 1, 0)).every(
      (c) =>
          c.inBounds &&
          canStand(target.team, ownerAt(c)) &&
          switch (unitAt(c)) {
            null => true,
            final other => other == target,
          },
    )) {
      distance++;
    }
    if (distance == 0) {
      target.applyStatus(Status.stunned, pullStunTicks);
    } else {
      // Soft: sliding on ice must not crash it into whoever is in front.
      displace(
        target,
        -1,
        0,
        distance,
        byPlayer: true,
        force: true,
        soft: true,
      );
    }
  }

  // --------------------------------------------------------------- damage

  /// Attacker-side terrain bonus: Fire units on lava hit 30% harder.
  int boosted(Fighter user, int damage) {
    final boosted =
        panelAt(user.pos).state == PanelState.lava &&
        user.element == Element.fire;
    return boosted ? (damage * terrainBoost).round() : damage;
  }

  /// Instant hit on [cell] against [opponent] (and neutral units).
  ///
  /// Attacks covering several cells share a [struck] set so a multi-cell
  /// unit is only hit once.
  ///
  /// The hit flashes where it hits someone; an [explosion] (a grenade, a
  /// mortar shell, a unit blowing up) flashes on the panel either way.
  /// [flash] false draws none (the blow has its own slash or cut).
  void strike(
    GridPos cell,
    int amount,
    Team opponent,
    Element element, {
    ChipFamily? family,
    Status? status,
    Set<Fighter>? struck,
    bool flash = true,
    bool explosion = false,
  }) {
    if (!cell.inBounds) return;
    final target = _targetAt(cell, opponent);
    // An enemy attack shows on every panel it covers, like its warning.
    if (flash && (explosion || target != null || opponent == Team.player)) {
      flashes.add(explosion ? HitFlash.ground(cell) : HitFlash(cell));
    }
    if (target != null && (struck?.add(target) ?? true)) {
      final through = _passesThrough(target, family);
      damage(
        target,
        amount + _markBonus(target),
        element: element,
        family: family,
      );
      if (status != null && !through) {
        target.applyStatus(status, statusTicks(status));
      }
    }
    if (opponent == Team.player) _scorch(cell, element);
  }

  /// A Capanga Infiltrador whose twin lives on another row: projectiles
  /// can't hurt it. The shield drops while either twin is stunned or
  /// rooted.
  bool prismGuarded(EnemyFighter enemy) {
    final twin = enemy.partner;
    bool held(EnemyFighter e) => e.has(Status.stunned) || e.has(Status.rooted);
    return enemy.def.prism &&
        twin != null &&
        !twin.isDead &&
        twin.pos.y != enemy.pos.y &&
        !held(enemy) &&
        !held(twin);
  }

  /// Target-side modifiers, then the hit:
  /// - invulnerable enemies ignore it; weak points pass it on doubled;
  /// - prisms reflect straight shots unless lined up with their twin;
  /// - a front shield stops straight shots coming from the player's side;
  /// - the Escudo Refletor can't be hurt; the player's barrier cancels the
  ///   hit;
  /// - the card [family] against the enemy's kind ([_kindMultiplier]); a
  ///   phased Etéreo lets it through, and an Explosivo makes it solid.
  ///
  /// [pointBlank] marks a blast on the unit itself (a mine it set off, a
  /// Carga C4 stuck on it): it reaches [EnemyFighter.hidden] and [EnemyFighter.burrowed]
  /// units, which stay hidden or burrowed. Targeting is untouched: they
  /// still can't be picked or hit by anything else.
  ///
  /// [terrain] marks a panel burning the unit (lava): Aparar can't parry it.
  void damage(
    Fighter target,
    int amount, {
    Element element = Element.neutral,
    ChipFamily? family,
    HitKind kind = HitKind.area,
    Projectile? shot,
    bool pointBlank = false,
    bool terrain = false,
  }) {
    if (target is EnemyFighter) {
      if (target.invulnerable || (target.hidden && !pointBlank)) return;
      if (target.linkedTo case final body?) {
        damage(
          body,
          amount * weakPointMultiplier,
          element: element,
          family: family,
        );
        return;
      }
      if (kind != HitKind.area && prismGuarded(target)) {
        if (kind == HitKind.straight && shot != null) {
          projectiles.add(
            Projectile(
              team: Team.enemy,
              pos: target.pos + const GridPos(-1, 0),
              dir: -1,
              stepTicks: 4,
              damage: shot.damage,
              pattern: const [GridPos(0, 0)],
              element: shot.element,
              shooter: target,
            ),
          );
        }
        events.add(BattleEvent(BattleEventKind.blocked, unit: target));
        return;
      }
      if (target.def.frontShield &&
          target.shieldDown == 0 &&
          kind == HitKind.straight &&
          shot?.dir == 1) {
        events.add(BattleEvent(BattleEventKind.blocked, unit: target));
        return;
      }
    }
    if (target is Obstacle && target.kind == ObstacleKind.reflector) {
      events.add(BattleEvent(BattleEventKind.blocked, unit: target));
      return;
    }
    var total = amount;
    if (target is EnemyFighter &&
        target.burrowed &&
        !pointBlank &&
        family != ChipFamily.explosive) {
      events.add(BattleEvent(BattleEventKind.blocked, unit: target));
      return;
    }
    double multiplier = 1;
    if (target is EnemyFighter && family != null) {
      multiplier = _kindMultiplier(target, family);
      if (multiplier == 0) {
        events.add(BattleEvent(BattleEventKind.blocked, unit: target));
        return;
      }
      total = (total * multiplier).round();
      if (target.def.kind == EnemyKind.ethereal &&
          family == ChipFamily.explosive) {
        target.materialTicks = materializeTicks;
      }
      for (final relic in relics) {
        relic.onHit?.call(this, target, family);
      }
    }
    if (target is EnemyFighter && target.exposedTicks > 0) total *= 2;
    if (target is PlayerFighter && parryTicks > 0 && total > 0 && !terrain) {
      // Every hit while it lasts is parried, so bursts don't get through.
      events
        ..add(BattleEvent(BattleEventKind.blocked, unit: target))
        ..add(BattleEvent(BattleEventKind.parried, unit: target));
      _counter();
      return;
    }
    if (target is PlayerFighter && guardTicks > 0 && total > 1) {
      total = (total + 1) ~/ 2;
      // Unless the barrier takes the hit anyway.
      if (target.barrierTicks <= 0) {
        events.add(BattleEvent(BattleEventKind.guarded, unit: target));
      }
    }
    if (target is PlayerFighter && target.barrierTicks > 0) {
      if (--target.barrierCharges <= 0) target.barrierTicks = 0;
      events.add(BattleEvent(BattleEventKind.blocked, unit: target));
      return;
    }
    if (target is PlayerFighter &&
        total > 0 &&
        !armorUsed &&
        hasRelic(Relics.armor)) {
      armorUsed = true;
      events.add(BattleEvent(BattleEventKind.blocked, unit: target));
      // The hit still counts as taken, even with nothing lost.
      _playerHurt();
      return;
    }
    if (target is PlayerFighter && total > 0) {
      total = (total * incomingDamageScale).round();
      if (hasRelic(Relics.helmet)) total = max(0, total - 1);
      _playerHurt();
    }
    target.takeDamage(total);
    if (total > 0)
      hits.add((target: target, amount: total, multiplier: multiplier));
  }

  /// The player relics that answer a hit: Placa de Absorção and Espinhos
  /// Reativos. They answer hits the Armadura or Capacete brought to 0 too.
  void _playerHurt() {
    if (hasRelic(Relics.absorbPlate) && !plateUsed) {
      plateUsed = true;
      energy++;
    }
    if (hasRelic(Relics.reactiveSpikes)) {
      for (final enemy in List.of(enemies)) {
        if (enemy.cells.any(
          (c) => (c.x - player.pos.x).abs() + (c.y - player.pos.y).abs() == 1,
        )) {
          damage(enemy, spikesDamage);
        }
      }
    }
  }

  /// How much a card of [family] hurts [target]: by what it is made of,
  /// then the relics. 0 when the hit passes through a phased Etéreo.
  double _kindMultiplier(EnemyFighter target, ChipFamily family) {
    var multiplier = _kindBase(target, family);
    for (final relic in relics) {
      multiplier =
          relic.modifyHit?.call(this, target, family, multiplier) ?? multiplier;
    }
    return multiplier;
  }

  double _kindBase(EnemyFighter target, ChipFamily family) => switch ((
    target.def.kind,
    family,
  )) {
    (EnemyKind.machine, ChipFamily.projectile) => machineProjectileMultiplier,
    // ARGOS with its core open ([EnemyFighter.shieldDown]).
    (EnemyKind.machine, ChipFamily.energy)
        when target.def == Enemies.argos && target.shieldDown > 0 =>
      argosOpenEnergyMultiplier,
    (EnemyKind.machine, ChipFamily.energy) => machineEnergyMultiplier,
    (EnemyKind.organic, ChipFamily.projectile) => organicProjectileMultiplier,
    (EnemyKind.organic, ChipFamily.energy) => organicEnergyMultiplier,
    (EnemyKind.ethereal, ChipFamily.projectile || ChipFamily.melee)
        when target.phased =>
      0,
    (EnemyKind.ethereal, ChipFamily.explosive) when target.phased =>
      phasedExplosiveMultiplier,
    _ => 1,
  };

  /// A hit of [family] on [target] goes through it untouched: no damage,
  /// status or push (a phased Etéreo).
  bool _passesThrough(Fighter target, ChipFamily? family) =>
      target is EnemyFighter &&
      ((target.burrowed && family != ChipFamily.explosive) ||
          (family != null && _kindMultiplier(target, family) == 0));

  /// Mira Laser's extra damage on a marked target.
  int _markBonus(Fighter target) => target.has(Status.marked) ? markBonus : 0;

  /// Escudo Refletor: [shot] bounces off [reflector] and flies back down
  /// the row, doubled.
  void _reflect(Obstacle reflector, Projectile shot) {
    shot.spent = true;
    events.add(BattleEvent(BattleEventKind.blocked, unit: reflector));
    flashes.add(HitFlash.atShot(shot, reflector.pos));
    projectiles.add(
      Projectile(
        team: Team.player,
        pos: reflector.pos + const GridPos(1, 0),
        dir: 1,
        stepTicks: 0,
        damage: shot.damage * 2,
        pattern: const [GridPos(0, 0)],
        element: shot.element,
        family: shot.family,
        shooter: reflector,
      ),
    );
  }

  /// Panel side effects of an enemy attack landing on [cell]: Fire burns
  /// grass away and Aqua puts lava out. Cards don't do this.
  void _scorch(GridPos cell, Element element) {
    final state = panelAt(cell).state;
    if ((element == Element.fire && state == PanelState.grass) ||
        (element == Element.aqua && state == PanelState.lava)) {
      setPanel(cell, PanelState.normal);
    }
  }

  // --------------------------------------------------------------- enemies

  void _updateEnemies() {
    for (final enemy in List.of(enemies)) {
      // A stunned enemy's shield stays down until it recovers.
      if (enemy.shieldDown > 0 && !enemy.has(Status.stunned)) {
        enemy.shieldDown--;
      }
      if (enemy.materialTicks > 0) enemy.materialTicks--;
      if (enemy.exposedTicks > 0) enemy.exposedTicks--;
      if (enemy.attackPose > 0) enemy.attackPose--;
      if (enemy.muzzleTicks > 0) enemy.muzzleTicks--;
      if (enemy.isDead) continue;
      if (enemy.has(Status.stunned)) {
        _interrupt(enemy);
        continue;
      }
      if (!enemiesActive) continue;
      // Wet enemies act at half speed.
      if (enemy.has(Status.wet) && ticks.isOdd) continue;
      enemy.def.behavior.tick(enemy, this);
    }
  }

  /// A stun cancels every attack [enemy] hasn't landed yet, with its
  /// warnings, and its behavior drops the wind-up.
  void _interrupt(EnemyFighter enemy) {
    _scheduled.removeWhere((s) => s.owner == enemy);
    telegraphs.removeWhere((t) => t.owner == enemy);
    enemy.pendingAttacks = 0;
    enemy.def.behavior.onInterrupted(enemy, this);
  }

  /// Straight enemy shot from the cell in front of [enemy].
  void enemyShot(
    EnemyFighter enemy, {
    int? damage,
    int? stepTicks,
    Element? element,
  }) {
    if (inSmoke(enemy)) return;
    events.add(BattleEvent(BattleEventKind.enemyShot, unit: enemy));
    enemy.attackPose = attackPoseTicks;
    enemy.muzzleTicks = enemyMuzzleTicks;
    final shotElement = element ?? enemy.element;
    projectiles.add(
      Projectile(
        team: Team.enemy,
        pos: enemy.pos + const GridPos(-1, 0),
        dir: -1,
        stepTicks: stepTicks ?? enemy.def.shotStepTicks,
        damage: boosted(enemy, damage ?? enemy.def.shotDamage),
        pattern: const [GridPos(0, 0)],
        element: shotElement,
        shooter: enemy,
      ),
    );
  }

  /// Adds an enemy mid-battle (Colossus fist, Maestro notes).
  EnemyFighter summon(EnemyDef def, GridPos pos, {EnemyFighter? linkedTo}) {
    final unit = _boostStatuses(EnemyFighter(def, pos))..linkedTo = linkedTo;
    enemies.add(unit);
    return unit;
  }

  /// Amplificador Elemental and Combustível Extra lengthen the statuses
  /// [enemy] takes.
  EnemyFighter _boostStatuses(EnemyFighter enemy) => enemy
    ..statusScale = hasRelic(Relics.elementalAmp) ? 2 : 1
    ..burnScale = hasRelic(Relics.extraFuel) ? 2 : 1;

  /// Obstacles with a lifetime expire; every second turrets fire an Elec
  /// shot down their row and tesla coils zap the first enemy of theirs.
  void _updateObstacles() {
    final blasts = <Projectile>[];
    for (final obstacle in obstacles) {
      if (obstacle.ticksLeft > 0 && --obstacle.ticksLeft == 0) {
        obstacle.hp = 0;
        if (obstacle.payload case final blast?) blasts.add(blast);
      }
      final shooter =
          obstacle.kind == ObstacleKind.turret ||
          obstacle.kind == ObstacleKind.tesla ||
          obstacle.kind == ObstacleKind.medic;
      if (!shooter || obstacle.isDead || inSmoke(obstacle)) continue;
      if (--obstacle.fireTimer > 0) continue;
      obstacle.fireTimer = obstacle.fireEvery;
      if (obstacle.kind == ObstacleKind.tesla) {
        _zap(obstacle);
        continue;
      }
      if (obstacle.kind == ObstacleKind.medic) {
        heal(medicHeal);
        continue;
      }
      projectiles.add(
        Projectile(
          team: Team.player,
          pos: obstacle.pos + const GridPos(1, 0),
          dir: 1,
          stepTicks: 0,
          damage: turretShotDamage,
          pattern: const [GridPos(0, 0)],
          element: obstacle.element,
          status: obstacle.element == Element.fire ? Status.burning : null,
          shooter: obstacle,
        ),
      );
    }
    // Dinamites whose fuse ran out blow up.
    for (final blast in blasts) {
      _impact(blast, Team.enemy);
    }
  }

  /// Bobina Tesla: an instant Elec hit on the first target of its row.
  void _zap(Obstacle coil) {
    for (var x = coil.pos.x + 1; x < gridColumns; x++) {
      final cell = GridPos(x, coil.pos.y);
      if (_targetAt(cell, Team.enemy) == null) continue;
      // A bolt from the coil's top to its target.
      zaps.add(Zap(cell, from: coil.pos));
      strike(
        cell,
        teslaZapDamage,
        Team.enemy,
        Element.elec,
        family: ChipFamily.energy,
      );
      return;
    }
  }

  // ----------------------------------------------------------- projectiles

  void _updateProjectiles() {
    for (final shot in List.of(projectiles)) {
      final opponent = shot.team == Team.player ? Team.enemy : Team.player;
      if (shot.team == Team.enemy) {
        if (barricadeAt(shot.pos) case final barricade?) {
          shot.spent = true;
          flashes.add(HitFlash.atShot(shot, shot.pos));
          damage(barricade, shot.damage, element: shot.element);
          events.add(BattleEvent(BattleEventKind.blocked, unit: barricade));
          continue;
        }
      }
      // A phased Etéreo lets the shot fly on through it.
      if (_shotTargetAt(shot.pos, opponent) case final target?
          when !_passesThrough(target, shot.family)) {
        _impact(shot, opponent);
        continue;
      }
      if (shot.stepTimer > 0) {
        shot.stepTimer--;
      } else {
        shot
          ..stepTimer = shot.stepTicks
          ..pos = shot.pos + GridPos(shot.dir, 0);
      }
      shot.ttl--;
      if (shot.pos.x < 0 || shot.pos.x >= gridColumns || shot.ttl <= 0) {
        shot.spent = true;
        // A Lança that missed sticks in the last panel of its row.
        if (shot.onHit is SpearEffect && shot.pos.x >= gridColumns) {
          _plantSpear(GridPos(gridColumns - 1, shot.pos.y));
        }
        // A Gancho that missed winds its chain back from the last panel.
        if (shot.hooked) {
          zaps.add(
            Zap(
              GridPos(shot.pos.x.clamp(0, gridColumns - 1), shot.pos.y),
              style: ZapStyle.chain,
              length: Zap.chainLifetime,
            ),
          );
        }
      }
    }
    projectiles.removeWhere((p) => p.spent);
  }

  /// Damage is applied once, on the impact tick, only to the opposing team
  /// and neutral units.
  ///
  /// A [carrier] (the enemy a Carga C4 is stuck on) takes the center cell
  /// even hidden or burrowed: the bomb is on it, not aimed at it. Hidden, it
  /// takes only the damage, no status or on-hit effect.
  void _impact(Projectile shot, Team opponent, {Fighter? carrier}) {
    if (_shotTargetAt(shot.pos, opponent) case final Obstacle reflector
        when reflector.kind == ObstacleKind.reflector) {
      _reflect(reflector, shot);
      return;
    }
    shot.spent = true;
    if (shot.family == ChipFamily.explosive &&
        hasRelic(Relics.shortFuse) &&
        shot.pos.inBounds &&
        panelAt(shot.pos).state == PanelState.normal) {
      setPanel(shot.pos, PanelState.cracked);
    }
    final struck = <Fighter>{};
    // A shot that flew down the row bursts where it flew; one thrown or
    // planted (grenades, Dinamite, C4) and the Explosivos burst on the
    // panel.
    final flown =
        projectiles.contains(shot) && shot.family != ChipFamily.explosive;
    HitFlash flashAt(
      GridPos cell, [
      FlashKind kind = FlashKind.explosion,
      Element? element,
    ]) => flown
        ? HitFlash.atShot(shot, cell, kind, element)
        : HitFlash.ground(cell, kind, element);
    for (final offset in shot.pattern) {
      final cell = shot.pos + GridPos(offset.x * shot.dir, offset.y);
      if (!cell.inBounds) continue;
      final straight = offset == const GridPos(0, 0);
      final pointBlank =
          straight &&
          carrier != null &&
          !carrier.isDead &&
          carrier.occupies(cell);
      final target = pointBlank ? carrier : _targetAt(cell, opponent);
      // On whoever it hits; an explosion on every panel it covers.
      if (target != null || shot.explodes) {
        flashes.add(switch (shot.fx) {
          ChipFx.blast => flashAt(cell, FlashKind.explosion, shot.element),
          ChipFx.pulse => flashAt(cell, FlashKind.pulse),
          _ => flashAt(cell),
        });
      }
      if (target != null && struck.add(target)) {
        final through = _passesThrough(target, shot.family) || target.hidden;
        final execute = switch (shot.onHit) {
          ExecuteEffect(:final threshold, :final bonus)
              when straight && target.hp < target.maxHp * threshold =>
            bonus,
          _ => 0,
        };
        if (execute > 0 && !through) {
          events
            ..add(BattleEvent(BattleEventKind.executed, unit: target))
            ..add(const BattleEvent(BattleEventKind.quake));
        }
        damage(
          target,
          (straight || !shot.halfSplash
                  ? shot.damage
                  : (shot.damage + 1) ~/ 2) +
              _markBonus(target) +
              execute,
          element: shot.element,
          family: shot.family,
          kind: straight ? HitKind.straight : HitKind.spread,
          shot: shot,
          pointBlank: pointBlank,
        );
        if (!through) {
          if (shot.status case final status?) {
            target.applyStatus(status, statusTicks(status));
          }
          if (straight) _applyOnHit(shot, target);
        }
      }
      if (shot.team == Team.enemy) _scorch(cell, shot.element);
    }
  }

  void _applyOnHit(Projectile shot, Fighter target) {
    switch (shot.onHit) {
      case BounceEffect(:final adjacent):
        final others = [
          for (final enemy in enemies)
            if (enemy != target &&
                !enemy.isDead &&
                !enemy.hidden &&
                (!adjacent ||
                    (enemy.pos.x - target.pos.x).abs() +
                            (enemy.pos.y - target.pos.y).abs() ==
                        1))
              enemy,
        ];
        if (shot.fx == ChipFx.bolt) zaps.add(Zap(target.pos));
        if (others.isEmpty) return;
        final next = others[random.nextInt(others.length)];
        if (shot.fx == ChipFx.bolt) {
          zaps.add(Zap(next.pos, from: target.pos));
        }
        if (shot.fx == ChipFx.tracer) {
          zaps.add(Zap(next.pos, from: target.pos, style: ZapStyle.tracer));
        }
        strike(
          next.pos,
          shot.damage,
          Team.enemy,
          shot.element,
          family: shot.family,
        );
      case CrackEffect():
        setPanel(target.pos, PanelState.cracked);
      case PushEffect(:final steps, :final status):
        if (status != null) target.applyStatus(status, statusTicks(status));
        displace(
          target,
          shot.dir,
          0,
          steps,
          byPlayer: shot.team == Team.player,
        );
      case SpearEffect():
        final back = _cellsAt(
          target,
          target.pos + const GridPos(1, 0),
        ).any((c) => !c.inBounds || !canStand(target.team, ownerAt(c)));
        displace(target, 1, 0, 1, byPlayer: true);
        // Already at the back: the wall throws it 1 panel forward.
        final forward = target.pos + const GridPos(-1, 0);
        if (back &&
            target.pushable &&
            !target.isDead &&
            canEnter(target, forward)) {
          _step(target, forward);
        }
        _plantSpear(shot.pos);
      case PullEffect(:final stunTicks):
        _pull(target);
        zaps.add(
          Zap(target.pos, style: ZapStyle.chain, length: Zap.chainLifetime),
        );
        if (stunTicks > 0) target.applyStatus(Status.stunned, stunTicks);
      case StatusShotEffect(:final status, :final ticks, :final panel):
        target.applyStatus(status, ticks);
        if (panel != null && panelAt(target.pos).walkable) {
          setPanel(target.pos, panel);
        }
      case ProjectileEffect(farBonus: > 0):
        events.add(BattleEvent(BattleEventKind.farShot, unit: target));
      case WetShockEffect(:final stunTicks) when target.has(Status.wet):
        events.add(BattleEvent(BattleEventKind.shocked, unit: target));
        target.applyStatus(Status.stunned, stunTicks);
      case ConductorEffect() when target.has(Status.wet):
        events.add(BattleEvent(BattleEventKind.shocked, unit: target));
        for (final enemy in List.of(enemies)) {
          if (enemy == target ||
              enemy.isDead ||
              enemy.hidden ||
              !enemy.has(Status.wet)) {
            continue;
          }
          zaps.add(Zap(enemy.pos, from: target.pos));
          strike(
            enemy.pos,
            shot.damage,
            Team.enemy,
            shot.element,
            family: shot.family,
          );
        }
      case AnchorEffect(:final ticks)
          when target is EnemyFighter && target.def.kind == EnemyKind.ethereal:
        target.materialTicks = max(target.materialTicks, ticks);
        events.add(BattleEvent(BattleEventKind.anchored, unit: target));
      default:
    }
  }

  /// Unit a shot or strike aimed at [opponent] would hit on [pos]: an
  /// opponent or a neutral blocker.
  Fighter? _targetAt(GridPos pos, Team opponent) {
    final unit = unitAt(pos);
    if (unit == null ||
        (unit.team != null && unit.team != opponent) ||
        // Shots and blows fly past a Lança stuck in the ground.
        (unit is Obstacle && unit.kind == ObstacleKind.spear)) {
      return null;
    }
    return unit;
  }

  /// What an enemy or player shot on [pos] runs into: like [_targetAt],
  /// but an Escudo Refletor takes enemy shots before the player standing on
  /// it. Blows and blasts still reach the player.
  Fighter? _shotTargetAt(GridPos pos, Team opponent) {
    if (opponent == Team.player) {
      for (final obstacle in obstacles) {
        if (obstacle.kind == ObstacleKind.reflector &&
            !obstacle.isDead &&
            obstacle.pos == pos) {
          return obstacle;
        }
      }
    }
    return _targetAt(pos, opponent);
  }

  /// Aparar's answer: the first enemy of the player's row takes
  /// [parryDamage].
  void _counter() {
    for (var x = player.pos.x + 1; x < gridColumns; x++) {
      final cell = GridPos(x, player.pos.y);
      if (_targetAt(cell, Team.enemy) == null) continue;
      flashes.add(HitFlash(cell, FlashKind.slash));
      // The counter flies straight from the guard to its target.
      zaps.add(Zap(cell, style: ZapStyle.tracer));
      strike(
        cell,
        parryDamage,
        Team.enemy,
        Element.neutral,
        family: ChipFamily.melee,
      );
      return;
    }
  }

  /// A panel of the player's side, in their reach and empty: where a card
  /// can put a turret, drone or coil. Unlike [canEnter], a Holograma or
  /// Escudo Refletor there counts as taken.
  bool _placeable(GridPos pos) => canEnter(player, pos) && unitAt(pos) == null;

  /// Where a card puts a turret, drone or coil: the first [_placeable]
  /// panel of the player's row, from the back (from the front with
  /// [fromFront]). With that row full, the first free panel of each column
  /// in the same order, the rows nearest the player first.
  GridPos? _gearSpot({bool fromFront = false}) {
    final columns = [for (var x = 0; x < gridColumns; x++) x];
    final order = fromFront ? columns.reversed.toList() : columns;
    for (final x in order) {
      if (GridPos(x, player.pos.y) case final cell when _placeable(cell)) {
        return cell;
      }
    }
    final rows = [for (var y = 0; y < gridRows; y++) y]
      ..sort(
        (a, b) => (a - player.pos.y).abs().compareTo((b - player.pos.y).abs()),
      );
    for (final x in order) {
      for (final y in rows) {
        if (GridPos(x, y) case final cell when _placeable(cell)) return cell;
      }
    }
    return null;
  }

  /// Sticks a Lança in [pos] if nothing stands there.
  void _plantSpear(GridPos pos) {
    if (!pos.inBounds || !panelAt(pos).walkable || unitAt(pos) != null) {
      return;
    }
    obstacles.add(
      Obstacle(
        ObstacleKind.spear,
        pos: pos,
        hp: 1,
        team: Team.player,
        ticksLeft: _lasting(spearTicks),
      ),
    );
  }
}

/// Default duration of [status] when a chip applies it.
int statusTicks(Status status) => switch (status) {
  Status.burning => burnTicks,
  Status.wet => wetTicks,
  Status.stunned => ticksPerSecond,
  Status.rooted => rootTicks,
  Status.marked => markTicks,
  Status.regen => regenTicks,
};
