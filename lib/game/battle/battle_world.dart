import 'dart:math';
import 'dart:ui' show FilterQuality, Paint;

import 'package:flame/components.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../domain/battle/battle_state.dart';
import '../../domain/battle/combat_tutorial.dart';
import '../../domain/chips/battle_chip.dart';
import '../../domain/grid.dart';
import '../../l10n/l10n.dart';
import '../star_cop_game.dart';
import '../tutorial_progress.dart';
import '../../ui/feedback.dart';
import '../../ui/theme.dart';
import 'battle_sounds.dart';
import 'scrolling_background.dart';
import 'damage_text.dart';
import 'fighter_component.dart';
import 'grid_component.dart';
import 'projectile_layer.dart';
import 'chip_fx_layer.dart';
import 'shield_link_layer.dart';

/// Flame side of one battle: steps [battle] at a fixed rate, turns keys and
/// touch into [PlayerInput] and keeps one [FighterComponent] per living
/// fighter.
///
/// Touch: swipe moves, tapping a chip uses it.
/// Keyboard and mouse: arrows/WASD move; the mouse plays the cards like a
/// finger, and hovering one enlarges it.
class BattleWorld extends World
    with KeyboardHandler, HasGameReference<StarCopGame> {
  BattleWorld({required this.battle, required this.onFinished, this.tutorial});

  final BattleState battle;

  /// The combat tutorial scripting this battle, if it is the tutorial's.
  final CombatTutorial? tutorial;

  /// Called once, about a second after the battle is won or lost.
  final void Function(BattleState battle) onFinished;

  /// Bumped every simulation tick so Flutter overlays can rebuild.
  final ValueNotifier<int> revision = ValueNotifier(0);

  static const double _step = 1 / ticksPerSecond;
  static const double _endDelay = 1;

  late final GridComponent _grid;
  late final ChipFxLayer _fx;
  final Map<Fighter, FighterComponent> _views = {};
  double _accumulator = 0;
  double _endTimer = 0;
  bool _finished = false;

  /// Seconds of screen shake left, after the player is hurt.
  double _shake = 0;
  static const double _shakeTime = 0.25;

  /// Px the grid moves at most while shaking.
  static const double _shakeAmplitude = 3;
  final _random = Random();
  final _sounds = BattleSounds();

  int _keyDx = 0;
  int _keyDy = 0;

  /// A touch can land while the player is still in a move or attack
  /// cooldown, which ignores input; it is kept for this many ticks instead
  /// of being lost.
  static const int _touchBufferTicks = 8;

  (int, int) _swipe = (0, 0);
  int _swipeTicks = 0;

  /// Kept by reference: a refill between the tap and the tick reorders the
  /// hand.
  ChipCard? _tapped;
  int _tappedTicks = 0;

  /// A finger (not the mouse) touched the battle: the tutorial talks about
  /// gestures again.
  void touched() => game.keyboardInput = false;

  /// One cell in direction ([dx], [dy]).
  void swipe(int dx, int dy) {
    _swipe = (dx, dy);
    _swipeTicks = _touchBufferTicks;
  }

  /// Uses [card] on the next tick that can.
  void pressChip(ChipCard card) {
    if (!battle.canAfford(card)) tutorial?.onUnaffordable(card);
    _tapped = card;
    _tappedTicks = _touchBufferTicks;
  }

  /// The card under the player's finger: the battle stands still and the
  /// HUD shows it enlarged until the finger lifts.
  ChipCard? held;

  void holdChip(ChipCard card) {
    held = card;
    revision.value++;
  }

  /// The finger left [card]: [use] it (lifted on it) or not (slid off).
  void releaseChip(ChipCard card, {required bool use}) {
    if (held != card) return;
    held = null;
    if (use) pressChip(card);
    revision.value++;
  }

  /// The card under the mouse, shown enlarged like [held] but without
  /// stopping the battle.
  ChipCard? hovered;

  void hoverChip(ChipCard? card) {
    if (hovered == card) return;
    hovered = card;
    revision.value++;
  }

  @override
  Future<void> onLoad() async {
    final act = game.run.act;
    // Act 3: the scrolling data grid shows through the backdrop's
    // transparent pixels.
    if (act >= 3) {
      await add(ScrollingBackground(game.sprites.battleBackground));
    }
    await add(
      SpriteComponent(
        // One backdrop per act.
        sprite: switch (act) {
          1 => game.sprites.battleBackdrop,
          2 => game.sprites.battleBackdrop2,
          _ => game.sprites.battleBackdrop3,
        },
        size: Vector2(StarCopGame.viewWidth, StarCopGame.viewHeight),
        paint: Paint()..filterQuality = FilterQuality.none,
        // Over the data grid (-100), under everything else.
        priority: -99,
      ),
    );
    _grid = GridComponent(
      battle: battle,
      sprites: game.sprites,
      tutorial: tutorial,
      lateActs: game.run.act >= 2,
      position: GridComponent.origin,
    );
    await add(_grid);
    await _grid.addAll([
      ProjectileLayer.ground(
        battle,
        game.sprites,
        (fighter) => _views[fighter],
      ),
      for (var row = 0; row < gridRows; row++)
        ProjectileLayer.row(
          battle,
          game.sprites,
          (fighter) => _views[fighter],
          row,
        ),
      ShieldLinkLayer(battle, (fighter) => _views[fighter]),
      _fx = ChipFxLayer(battle, game.sprites, (fighter) => _views[fighter]),
    ]);
    _syncViews();
  }

  @override
  void onRemove() {
    revision.dispose();
    super.onRemove();
  }

  /// The damage number over [target]; hurting the player also shakes the
  /// screen and vibrates.
  void _showHit(Fighter target, int amount, double multiplier) {
    _floatOver(
      target,
      '$amount',
      target is PlayerFighter
          ? Pico.red
          : multiplier == 1
          ? Pico.white
          : multiplier > 1
          ? Pico.yellow
          : Pico.lightGray,
    );
    if (target is PlayerFighter) {
      hurtFeedback();
      _shake = _shakeTime;
    }
  }

  /// [text] rising from over [target]'s head (a damage number, a gain).
  void _floatOver(
    Fighter target,
    String text,
    Color color, {
    double delay = 0,
  }) {
    final view = _views[target];
    final head = view == null
        ? _grid.cellCenter(target.pos)
        : view.position - Vector2(0, view.size.y);
    _grid.add(
      DamageText(
        text,
        position: head + Vector2(_random.nextDouble() * 8 - 4, 0),
        color: color,
        delay: delay,
      ),
    );
  }

  /// Seconds a cue waits, so it rises after the damage number it explains.
  static const double _cueDelay = 0.12;

  /// Each fighter's HP after the last tick: a rise is a heal.
  final Map<Fighter, int> _lastHp = {};

  /// Green crosses and the amount ("+X") over every fighter whose HP rose
  /// this tick, whatever healed it (a card, regen, grass, an enemy healer).
  void _showHeals() {
    final alive = {...battle.units};
    for (final fighter in alive) {
      final last = _lastHp[fighter];
      if (last != null && fighter.hp > last && !fighter.hidden) {
        final view = _views[fighter];
        _grid.addAll(
          view == null
              ? HealBurst.over(_grid.cellFeet(fighter.pos), Vector2.all(32))
              : HealBurst.over(view.position.clone(), view.size),
        );
        _floatOver(
          fighter,
          GainText.heal(fighter.hp - last),
          GainText.healColor,
        );
      }
      _lastHp[fighter] = fighter.hp;
    }
    _lastHp.removeWhere((fighter, _) => !alive.contains(fighter));
  }

  /// "+X En." / "+X En. Max" over the player for each card used this tick
  /// that gives Energy (twice for an Overclocked one).
  void _showEnergy() {
    for (final event in battle.events) {
      if (event.kind != BattleEventKind.chipUsed) continue;
      final chip = event.chip;
      final text = chip == null ? null : GainText.energyOf(chip.effect);
      if (text != null) {
        _floatOver(battle.player, text, GainText.energyColor);
      }
    }
  }

  /// What a card did that has no look of its own, as a word over whoever
  /// it concerns: a buff's promise, a bonus that landed, a hit parried.
  void _showCues() {
    final player = battle.player;
    for (final event in battle.events) {
      final unit = event.unit ?? player;
      switch (event.kind) {
        case BattleEventKind.chipUsed:
          final effect = event.chip?.effect;
          if (effect == null) break;
          if (GainText.buffOf(effect) case (final text, final color)) {
            _floatOver(player, text, color);
          }
          // Intimidar: a "!" over everyone it pushed.
          if (effect is PushAllEffect) {
            for (final enemy in battle.enemies) {
              if (enemy.isDead || enemy.hidden) continue;
              _floatOver(enemy, '!', Pico.orange, delay: _cueDelay);
            }
          }
        case BattleEventKind.executed:
          _floatOver(unit, tr.fxExecute, Pico.red, delay: _cueDelay);
        case BattleEventKind.farShot:
          _floatOver(unit, tr.fxFarShot, Pico.yellow, delay: _cueDelay);
        case BattleEventKind.shocked:
          _floatOver(unit, tr.fxShock, Pico.yellow, delay: _cueDelay);
        case BattleEventKind.anchored:
          _floatOver(unit, tr.fxAnchored, Pico.blue, delay: _cueDelay);
        case BattleEventKind.parried:
          _floatOver(unit, tr.fxParried, Pico.white);
        case BattleEventKind.guarded:
          _floatOver(unit, '1/2', Pico.lightGray, delay: _cueDelay);
        case BattleEventKind.cleansed:
          _floatOver(unit, tr.fxCleansed, Pico.white);
        case BattleEventKind.emergency:
          _floatOver(unit, 'SOS!', Pico.red, delay: _cueDelay);
        case BattleEventKind.whispered:
          _floatOver(
            unit,
            event.chip?.name ?? '',
            Pico.lavender,
            delay: _cueDelay,
          );
        case BattleEventKind.fizzled:
          _floatOver(player, tr.fxError, Pico.lightGray);
        case BattleEventKind.energyCarried:
          _floatOver(
            player,
            tr.fxCarried(event.amount),
            GainText.energyColor,
            delay: _cueDelay,
          );
        case BattleEventKind.wildcard:
          if (event.family case final family?) {
            _floatOver(
              player,
              tr.fxWildcard(family.label),
              familyColor(family),
            );
          }
        case BattleEventKind.repeated:
          _floatOver(player, 'x2', Pico.white);
        default:
      }
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_shake > 0) {
      _shake -= dt;
      _grid.position = _shake <= 0
          ? GridComponent.origin.clone()
          : GridComponent.origin +
                (Vector2.random(_random) - Vector2.all(0.5)) *
                    (2 * _shakeAmplitude);
    }
    if (game.halted || battle.peekOpen || held != null) return;
    if (battle.isOver) {
      _endTimer += dt;
      if (!_finished && _endTimer >= _endDelay) {
        _finished = true;
        onFinished(battle);
      }
      return;
    }

    // Fixed timestep: same behaviour at 60 Hz, 120 Hz or a stuttering frame.
    _accumulator = min(_accumulator + dt, 0.25);
    var ticked = false;
    while (_accumulator >= _step) {
      _accumulator -= _step;
      var (dx, dy) = (_keyDx, _keyDy);
      if (dx == 0 && dy == 0 && _swipeTicks > 0) (dx, dy) = _swipe;
      var useChip = false;
      final tapped = _tapped;
      if (tapped != null && _tappedTicks > 0 && battle.hand.contains(tapped)) {
        battle.selectChip(battle.hand.indexOf(tapped));
        useChip = true;
      }
      final from = battle.player.pos;
      battle.tick(PlayerInput(dx: dx, dy: dy, useChip: useChip));
      if (tutorial case final tutorial?) {
        tutorial.afterTick();
        // Finished once its lessons are: losing the free fight doesn't
        // bring it back.
        if (tutorial.finished && !TutorialProgress.instance.done) {
          TutorialProgress.instance.done = true;
        }
      }
      for (final hit in battle.hits) {
        _showHit(hit.target, hit.amount, hit.multiplier);
      }
      _showHeals();
      _showEnergy();
      _showCues();
      _fx.afterTick();
      _sounds.afterTick(battle);
      if (battle.events.any((e) => e.kind == BattleEventKind.quake)) {
        _shake = _shakeTime;
      }
      // Consumed once it moved, or once the chip left the hand.
      _swipeTicks = battle.player.pos != from ? 0 : _swipeTicks - 1;
      if (tapped != null && !battle.hand.contains(tapped)) _tapped = null;
      // A played card leaves the mouse over the one that took its place.
      if (hovered case final card? when !battle.hand.contains(card)) {
        hovered = null;
      }
      _tappedTicks--;
      ticked = true;
    }
    if (!ticked) return;

    _syncViews();
    revision.value++;
  }

  void _syncViews() {
    final alive = {...battle.units, ...battle.barricades};
    for (final fighter in alive) {
      _views.putIfAbsent(fighter, () {
        final view = FighterComponent(fighter, game.sprites);
        _grid.add(view);
        return view;
      });
    }
    _views.removeWhere((fighter, view) {
      if (alive.contains(fighter)) return false;
      view.removeFromParent();
      return true;
    });
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    bool held(List<LogicalKeyboardKey> keys) => keys.any(keysPressed.contains);

    _keyDx =
        (held([LogicalKeyboardKey.arrowRight, LogicalKeyboardKey.keyD])
            ? 1
            : 0) -
        (held([LogicalKeyboardKey.arrowLeft, LogicalKeyboardKey.keyA]) ? 1 : 0);
    _keyDy =
        (held([LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.keyS])
            ? 1
            : 0) -
        (held([LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.keyW]) ? 1 : 0);

    if (event is KeyDownEvent) game.keyboardInput = true;
    return true;
  }
}
