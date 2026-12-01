import '../chips/battle_chip.dart';
import '../chips/chip_library.dart';
import '../grid.dart';
import 'battle_state.dart';
import 'enemies.dart';

/// The tutorial's frames (panels to walk to, the card, the status window)
/// blink on the battle's clock: still while the battle is frozen.
bool tutorialBlink(BattleState battle) => (battle.ticks ~/ 10).isEven;

/// The lessons of the combat tutorial, in order.
enum TutorialStep { move, aim, hold, energy, dodge, turn, chain, combo, free }

/// What the Central says on the tutorial's box; the HUD turns each into
/// its text.
enum TutorialLine {
  move,
  moveDrag,
  aim,
  aimMiss,
  hold,
  energy,
  energyShort,
  energyLeft,
  energyDone,
  dodge,
  dodgeHit,
  turn,
  turnFreeze,
  chain,
  chainBroken,
  chainDone,
  hook,
  baton,
  comboMiss,
  good,
  free,
}

/// The first battle of the first run, scripted: one mechanic at a time,
/// each lesson waiting for the player to do it (see DESIGN.md, "Tutorial
/// de combate").
///
/// Drives [battle] through its scripted switches ([BattleState.enemiesActive],
/// [BattleState.gaugeRunning], [BattleState.enemiesMortal],
/// [BattleState.dealHand]) and reads what happened from its events and
/// hits after each tick ([afterTick]). The battle stays a real one: it gives
/// its rewards like any other.
class CombatTutorial {
  CombatTutorial(this.battle) {
    battle
      ..setGauge(0)
      ..gaugeRunning = false
      ..enemiesActive = false
      ..enemiesMortal = false;
    _enter(TutorialStep.move);
  }

  /// The tutorial's fight: one Capanga Atirador in the top row, so the
  /// player has to move to line up with it.
  static const encounter = Encounter([
    EnemySpawn(Enemies.gruntGun, GridPos(4, 0)),
  ]);

  final BattleState battle;

  TutorialStep step = TutorialStep.move;

  /// The Central's current line; null once the tutorial is done talking.
  TutorialLine? line;

  /// Done out of [goal], for lessons that count ("1/2").
  int progress = 0;
  int goal = 0;

  /// Panels to walk to, blinking.
  Set<GridPos> targets = const {};

  /// The card the lesson asks for, framed in the hand.
  ChipDef? card;

  /// The status window (Energia, CARGA) is framed.
  bool statusHint = false;

  /// Off while the lesson has nothing to do with cards.
  bool showHand = false;

  /// The lessons are over (the free fight or after a skip).
  bool get finished => step == TutorialStep.free;

  /// Ticks a praise or a result stays up before [_next] is entered.
  static const int _praiseTicks = 50;
  static const int _resultTicks = 75;

  /// How long after a card is used the tutorial waits for it to hit.
  static const int _hitWindow = 45;

  /// How long after an enemy shot the player counts as having dodged it.
  static const int _dodgeWindow = 40;

  /// The free fight's line goes away after this.
  static const int _freeLineTicks = 4 * ticksPerSecond;

  TutorialStep? _next;
  int _wait = 0;

  /// The card being watched for a hit, and ticks left to hit.
  ChipDef? _shotCard;
  int _shotTicks = 0;
  bool _hit = false;

  int _dodgeTicks = 0;
  bool _hitByShot = false;
  bool _froze = false;

  /// Combo: the Gancho landed, the Bastão is next.
  bool _hooked = false;

  int _freeTicks = 0;

  EnemyFighter? get _enemy =>
      battle.enemies.isEmpty ? null : battle.enemies.first;

  // ------------------------------------------------------------- input

  /// The player tapped [card] without the Energy for it.
  void onUnaffordable(ChipCard card) {
    if (step == TutorialStep.energy && _next == null) {
      line = TutorialLine.energyShort;
    }
  }

  /// Skips what is left of the lessons (pause, "Pular tutorial").
  void skip() {
    if (finished) return;
    _next = null;
    _enter(TutorialStep.free);
    line = null;
  }

  // -------------------------------------------------------------- tick

  /// Call after every [BattleState.tick].
  void afterTick() {
    if (battle.isOver) return;
    if (_next case final next?) {
      if (battle.waitingForPlayer) return;
      if (--_wait <= 0) {
        _next = null;
        _enter(next);
      }
      return;
    }
    switch (step) {
      case TutorialStep.move:
        _move();
      case TutorialStep.aim:
        _aim();
      case TutorialStep.hold:
        if (_used(Chips.cannon)) _praise(TutorialStep.energy);
      case TutorialStep.energy:
        _energy();
      case TutorialStep.dodge:
        _dodge();
      case TutorialStep.turn:
        _turn();
      case TutorialStep.chain:
        _chain();
      case TutorialStep.combo:
        _combo();
      case TutorialStep.free:
        if (line != null &&
            !battle.waitingForPlayer &&
            ++_freeTicks >= _freeLineTicks) {
          line = null;
        }
    }
  }

  void _move() {
    if (!targets.contains(battle.player.pos)) return;
    progress++;
    if (progress >= goal) {
      targets = const {};
      _praise(TutorialStep.aim);
    } else {
      targets = {const GridPos(0, 2)};
      line = TutorialLine.moveDrag;
    }
  }

  void _aim() {
    _rowTargets();
    switch (_watchHit(Chips.shot)) {
      case true:
        targets = const {};
        _praise(TutorialStep.hold);
      case false:
        line = TutorialLine.aimMiss;
        battle.dealHand([Chips.shot, Chips.cannon]);
      case null:
    }
  }

  void _energy() {
    final hand = battle.hand;
    if (hand.any(battle.canAfford)) return;
    // Wait for the last card's effect to show before talking.
    if (battle.player.attackCooldown > 0) return;
    line = battle.energy > 0
        ? TutorialLine.energyLeft
        : TutorialLine.energyDone;
    _then(TutorialStep.dodge, _resultTicks);
  }

  void _dodge() {
    final enemy = _enemy;
    for (final event in battle.events) {
      // The first warning freezes the battle, like a new hand: time to
      // read it.
      if (event.kind == BattleEventKind.telegraph &&
          event.unit == enemy &&
          !_froze) {
        _froze = true;
        battle.waitingForPlayer = true;
      }
      if (event.kind == BattleEventKind.enemyShot) {
        _dodgeTicks = _dodgeWindow;
        _hitByShot = false;
      }
    }
    if (battle.hits.any((h) => h.target == battle.player)) {
      _hitByShot = true;
      line = TutorialLine.dodgeHit;
    }
    if (_dodgeTicks > 0 && --_dodgeTicks == 0) {
      if (!_hitByShot) progress++;
      if (progress >= goal) {
        battle.enemiesActive = false;
        _praise(TutorialStep.turn);
      } else {
        line = TutorialLine.dodge;
      }
    }
    // Keep the shooting cards coming, so the hand never runs dry.
    if (battle.hand.isEmpty) battle.dealHand([Chips.shot]);
  }

  void _turn() {
    if (battle.events.any((e) => e.kind == BattleEventKind.newHand)) {
      showHand = true;
      statusHint = false;
      line = TutorialLine.turnFreeze;
      return;
    }
    // The new hand was dealt and the player acted: the battle runs again.
    if (line == TutorialLine.turnFreeze && !battle.waitingForPlayer) {
      battle
        ..gaugeRunning = false
        ..enemiesActive = false;
      _praise(TutorialStep.chain);
    }
  }

  void _chain() {
    if (battle.events.any(
      (e) => e.kind == BattleEventKind.chain && e.amount >= 3,
    )) {
      line = TutorialLine.chainDone;
      _then(TutorialStep.combo, _resultTicks);
      return;
    }
    // Every projectile card is gone and no chain of 3: deal them again.
    final left = battle.hand.where(
      (c) => c.def.family == ChipFamily.projectile,
    );
    if (left.isEmpty && battle.player.attackCooldown == 0) {
      line = TutorialLine.chainBroken;
      battle.dealHand(_chainHand);
    }
  }

  static const _chainHand = [Chips.shot, Chips.cannon, Chips.shotgun];

  void _combo() {
    final enemy = _enemy;
    if (!_hooked) {
      _rowTargets();
      switch (_watchHook(enemy)) {
        case true:
          _hooked = true;
          line = TutorialLine.baton;
          card = Chips.baton;
          targets = {if (enemy != null) enemy.pos + const GridPos(-1, 0)};
        case false:
          _comboMiss();
        case null:
      }
      return;
    }
    switch (_watchHit(Chips.baton)) {
      case true:
        targets = const {};
        card = null;
        _praise(TutorialStep.free);
      case false:
        _comboMiss();
      case null:
        // The Bastão was never used and the stun ran out.
        if (_shotCard == null &&
            enemy != null &&
            !enemy.has(Status.stunned) &&
            battle.hand.every((c) => c.def != Chips.baton)) {
          _comboMiss();
        }
    }
  }

  void _comboMiss() {
    _hooked = false;
    line = TutorialLine.comboMiss;
    card = Chips.hook;
    battle.dealHand([Chips.hook, Chips.baton]);
  }

  /// Whether the Gancho stunned [enemy]: null while it can't tell yet.
  bool? _watchHook(EnemyFighter? enemy) {
    if (_used(Chips.hook)) {
      _shotCard = Chips.hook;
      _shotTicks = _hitWindow;
    }
    if (_shotCard != Chips.hook) {
      // The Bastão first, or no Gancho left: start over.
      if (_used(Chips.baton) || battle.hand.every((c) => c.def != Chips.hook)) {
        return false;
      }
      return null;
    }
    if (enemy != null && enemy.has(Status.stunned)) {
      _shotCard = null;
      return true;
    }
    if (--_shotTicks <= 0) {
      _shotCard = null;
      return false;
    }
    return null;
  }

  /// Whether [def], used this tick or a little before, hit an enemy: null
  /// while it is still flying (or wasn't used yet).
  bool? _watchHit(ChipDef def) {
    if (_used(def)) {
      _shotCard = def;
      _shotTicks = _hitWindow;
      _hit = false;
    }
    if (_shotCard != def) return null;
    if (battle.hits.any((h) => h.target is EnemyFighter)) _hit = true;
    if (_hit) {
      _shotCard = null;
      return true;
    }
    if (--_shotTicks <= 0) {
      _shotCard = null;
      return false;
    }
    return null;
  }

  bool _used(ChipDef def) => battle.events.any(
    (e) => e.kind == BattleEventKind.chipUsed && e.chip?.id == def.id,
  );

  /// The player's panels in the enemy's row: where to stand to hit it.
  void _rowTargets() {
    final enemy = _enemy;
    if (enemy == null) return;
    targets = {
      for (var x = 0; x < enemyColumn0; x++)
        if (battle.ownerAt(GridPos(x, enemy.pos.y)) != Team.enemy)
          GridPos(x, enemy.pos.y),
    }..remove(battle.player.pos);
    if (battle.player.pos.y == enemy.pos.y) targets = const {};
  }

  /// "Isso!", then [next].
  void _praise(TutorialStep next) {
    line = TutorialLine.good;
    _then(next, _praiseTicks);
  }

  void _then(TutorialStep next, int ticks) {
    _next = next;
    _wait = ticks;
    targets = const {};
    card = null;
    statusHint = false;
    progress = goal = 0;
  }

  void _enter(TutorialStep next) {
    step = next;
    progress = goal = 0;
    targets = const {};
    card = null;
    statusHint = false;
    switch (next) {
      case TutorialStep.move:
        line = TutorialLine.move;
        goal = 2;
        targets = {const GridPos(1, 0)};
        showHand = false;
        battle.dealHand(const []);
      case TutorialStep.aim:
        line = TutorialLine.aim;
        showHand = true;
        card = Chips.shot;
        battle.dealHand([Chips.shot, Chips.cannon]);
        _rowTargets();
      case TutorialStep.hold:
        line = TutorialLine.hold;
        card = Chips.cannon;
        battle.dealHand([Chips.cannon]);
      case TutorialStep.energy:
        line = TutorialLine.energy;
        statusHint = true;
        battle.dealHand([Chips.cannon, Chips.cannon, Chips.grenade]);
      case TutorialStep.dodge:
        line = TutorialLine.dodge;
        goal = 2;
        _froze = false;
        _dodgeTicks = 0;
        battle
          ..dealHand([Chips.shot])
          ..enemiesActive = true;
      case TutorialStep.turn:
        line = TutorialLine.turn;
        statusHint = true;
        showHand = false;
        battle
          ..dealHand(const [])
          ..setGauge(0.4)
          ..gaugeRunning = true
          ..enemiesActive = true;
      case TutorialStep.chain:
        line = TutorialLine.chain;
        showHand = true;
        battle.dealHand(_chainHand);
      case TutorialStep.combo:
        line = TutorialLine.hook;
        card = Chips.hook;
        _hooked = false;
        _shotCard = null;
        battle.dealHand([Chips.hook, Chips.baton]);
        _rowTargets();
      case TutorialStep.free:
        line = TutorialLine.free;
        showHand = true;
        _freeTicks = 0;
        _startFreeFight();
    }
  }

  /// The real fight: everything back on, the first capanga healed and a
  /// second one joins.
  void _startFreeFight() {
    battle
      ..enemiesActive = true
      ..gaugeRunning = true
      ..enemiesMortal = true
      ..setGauge(1);
    final first = _enemy;
    if (first != null) first.hp = first.maxHp;
    final taken = {for (final e in battle.enemies) e.pos};
    const spots = [GridPos(5, 2), GridPos(5, 1), GridPos(5, 0)];
    for (final pos in spots) {
      if (taken.contains(pos) || battle.unitAt(pos) != null) continue;
      final unit = battle.summon(Enemies.gruntGun, pos);
      Enemies.gruntGun.behavior.onBattleStart(unit);
      break;
    }
  }
}
