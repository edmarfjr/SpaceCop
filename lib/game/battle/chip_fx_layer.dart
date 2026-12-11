import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart';

import '../../domain/battle/battle_state.dart';
import '../../domain/battle/panels.dart';
import '../../domain/chips/battle_chip.dart';
import '../../domain/element.dart';
import '../../domain/grid.dart';
import '../../ui/theme.dart';
import 'fighter_component.dart';
import '../player_attack_art.dart';
import '../sprites.dart';
import 'grid_component.dart';
import 'projectile_layer.dart';
import 'shield_link_layer.dart';

/// Card effects over every fighter (see [ChipFx]): lightning, beams and
/// streaks, plus what helps read the battle: the Carga C4 blinking on its
/// victim, a reticle on Marked enemies, the Mira Assistida's aim and the
/// barrier's charges.
class ChipFxLayer extends Component with ParentIsA<GridComponent> {
  ChipFxLayer(this.battle, this.sprites, this.viewOf) : super(priority: 1001);

  final BattleState battle;
  final GameSprites sprites;
  final FighterComponent? Function(Fighter fighter) viewOf;

  /// Seconds before the bolts take a new shape and the beam flickers.
  static const _reshapeTime = 0.06;

  /// Half heights of the beam's layers, in screen px (2 per art pixel).
  static const double _beamGlow = 5;
  static const double _beamCore = 3;

  /// Outer, middle and inner colors of a beam of each element.
  static final beamColors = {
    for (final MapEntry(:key, :value) in {
      Element.elec: (Pico.royal, Pico.blue, Pico.yellow),
      Element.fire: (Pico.red, Pico.orange, Pico.yellow),
      Element.aqua: (Pico.royal, Pico.blue, Pico.white),
      Element.wood: (Pico.darkGreen, Pico.green, Pico.lime),
      Element.neutral: (Pico.darkGreen, Pico.green, Pico.white),
    }.entries)
      key: (
        Paint()
          ..color = value.$1
          ..isAntiAlias = false,
        Paint()
          ..color = value.$2
          ..isAntiAlias = false,
        Paint()
          ..color = value.$3
          ..isAntiAlias = false,
      ),
  };

  /// Recolored for each tracer (its card's `corFx`).
  static final _tracer = Paint()
    ..color = Pico.white
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  /// Laser de Varredura: a white core with red edges. The core has its own
  /// paint, so a colored tracer drawn before can't tint it.
  static final _laserEdge = Paint()
    ..color = Pico.red
    ..strokeWidth = 6
    ..style = PaintingStyle.stroke;
  static final _laserCore = Paint()
    ..color = Pico.white
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  /// The Drone Laser's beam: red, with a pink core.
  static final _redLaserEdge = Paint()
    ..color = Pico.red
    ..strokeWidth = 4
    ..style = PaintingStyle.stroke;
  static final _redLaserEdgeFill = Paint()..color = Pico.red;
  static final _redLaserCore = Paint()
    ..color = Pico.pink
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  static final _red = Paint()..color = Pico.red;
  static final _white = Paint()..color = Pico.white;
  static final _blue = Paint()..color = Pico.blue;
  static final _reticle = Paint()
    ..color = Pico.red
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  /// Seconds a reticle takes to close on a newly Marked enemy.
  static const _lockTime = 0.25;

  final _random = Random();
  double _clock = 0;
  double _time = 0;
  int _seed = 0;

  /// Since when each enemy has been Marked, for its reticle.
  final _markedSince = <Fighter, double>{};

  /// Smoke puffs and fire sparks left behind by shots and lobs.
  final _particles = <_Particle>[];
  double _emit = 0;

  /// Seconds between two particles from the same shot.
  static const _emitEvery = 0.03;

  static final _ghost = Paint()..color = const Color(0x66FFFFFF);

  static final _chainLight = Paint()
    ..color = Pico.lightGray
    ..strokeWidth = 2;
  static final _chainDark = Paint()
    ..color = Pico.darkGray
    ..strokeWidth = 2;
  static final _tractorGlow = Paint()
    ..color = Pico.blue.withValues(alpha: 0.35)
    ..strokeWidth = 10;
  static final _tractorCore = Paint()
    ..color = Pico.blue
    ..strokeWidth = 2;
  static final _ring = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;
  static final _static = Paint();
  static final _flash = Paint();
  static final _aura = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;
  static final _cross = Paint()
    ..color = Pico.white
    ..strokeWidth = 2;

  /// Panels turning into something, column after column from the player.
  final _waves = <_Wave>[];

  /// Rings of air pushed out of the player (Intimidar), by start time.
  final _shocks = <double>[];

  /// Card icons rising out of the player (Recarga Tática, Kit de Munição,
  /// Reciclagem): when they started, how many, and whether green (back
  /// from the discard pile).
  final _cardPops = <(double, int, bool)>[];

  /// Seconds a card icon rises, and between one icon and the next.
  static const _cardPopTime = 0.5;
  static const _cardPopStagger = 0.08;

  static final _cardPaint = Paint()..filterQuality = FilterQuality.none;

  /// Until when static covers the player (Bug, Sussurro used).
  double _fizzleUntil = -1;

  /// When the last parry landed, for its white cross.
  double _parryAt = -1;

  /// Seconds a parry's cross shows.
  static const _parryTime = 0.2;

  /// Seconds a ring pushed out by Intimidar grows.
  static const _shockTime = 0.3;

  /// The Placa de Recarga's panel, and since when it stands there.
  GridPos? _padAt;
  double _padSince = 0;

  /// Zaps already seen, so each one sparks once.
  final _seenZaps = <Zap>{};

  static final _column = Paint()..isAntiAlias = false;

  /// Reads what the last battle tick did. Called by the battle once per
  /// tick, so nothing is seen twice or missed.
  void afterTick() {
    final player = battle.player;
    // Panels a card turned into something else or took this tick.
    final changed = {
      for (final MapEntry(key: pos, value: was) in _panelsBefore.entries)
        if (was != _panelLook(pos)) pos,
    };
    for (final event in battle.events) {
      switch (event.kind) {
        case BattleEventKind.chipUsed:
          final effect = event.chip?.effect;
          if (effect is PushAllEffect) _shocks.add(_time);
          if (_waveOf(effect, changed) case final wave?) _waves.add(wave);
          if (effect is DrawEffect ||
              effect is AddCardsEffect ||
              effect is RecycleEffect) {
            // As many as actually joined the hand this tick.
            final joined = battle.freshCards.values
                .where((ticks) => ticks >= freshCardTicks - 1)
                .length;
            if (joined > 0) {
              _cardPops.add((_time, joined, effect is RecycleEffect));
            }
          }
        case BattleEventKind.fizzled:
          _fizzleUntil = _time + 0.4;
        case BattleEventKind.parried:
          _parryAt = _time;
        case BattleEventKind.cleansed:
          _puffs(player, Pico.lightGray, 8);
        case BattleEventKind.guarded:
          _puffs(player, Pico.lightGray, 3, sparks: true);
        case BattleEventKind.whispered:
          _puffs(player, Pico.lavender, 6);
        case BattleEventKind.emergency:
          _puffs(player, Pico.red, 6, sparks: true);
        default:
      }
    }
    // Bobina Tesla: sparks off its sphere and off what it zaps.
    for (final zap in battle.zaps) {
      if (!_seenZaps.add(zap)) continue;
      final from = zap.from;
      if (from == null) continue;
      if (battle.unitAt(from) case final Obstacle coil
          when coil.kind == ObstacleKind.tesla) {
        if (viewOf(coil) case final view?) {
          final top = _coilTop(view);
          final hit = _body(zap.to);
          for (var i = 0; i < 4; i++) {
            _particles
              ..add(
                _Particle.spark(top, _random, color: Pico.yellow, spread: true),
              )
              ..add(
                _Particle.spark(
                  hit,
                  _random,
                  color: i.isEven ? Pico.yellow : Pico.white,
                  spread: true,
                ),
              );
          }
        }
      }
    }
    _seenZaps.retainAll(battle.zaps);
    _panelsBefore = {
      for (var x = 0; x < gridColumns; x++)
        for (var y = 0; y < gridRows; y++)
          GridPos(x, y): _panelLook(GridPos(x, y)),
    };
  }

  /// Who owns each panel and what it is, after the last tick: what a card
  /// changes shows against it.
  var _panelsBefore = <GridPos, (Team, PanelState)>{};

  (Team, PanelState) _panelLook(GridPos pos) =>
      (battle.ownerAt(pos), battle.panelAt(pos).state);

  /// The panels [effect] just changed ([changed], when it changed any of
  /// their owner or look; else the ones it would change, already as it
  /// leaves them) and the color they flash.
  _Wave? _waveOf(ChipEffect? effect, Set<GridPos> changed) {
    if (effect is! PanelChangeEffect &&
        effect is! EnemyRowPanelEffect &&
        effect is! RepairPanelsEffect &&
        effect is! AreaStealEffect) {
      return null;
    }
    final player = battle.player.pos;
    Iterable<GridPos> where(bool Function(GridPos pos) test) sync* {
      for (var x = 0; x < gridColumns; x++) {
        for (var y = 0; y < gridRows; y++) {
          final pos = GridPos(x, y);
          if (test(pos)) yield pos;
        }
      }
    }

    bool mine(GridPos pos) => battle.ownerAt(pos) == Team.player;
    final (cells, color) = switch (effect) {
      PanelChangeEffect(:final state) => (
        where((p) => mine(p) && battle.panelAt(p).walkable),
        _panelColor(state),
      ),
      EnemyRowPanelEffect(:final state) => (
        where((p) => p.y == player.y && !mine(p)),
        _panelColor(state),
      ),
      RepairPanelsEffect() => (
        where((p) => mine(p) && battle.panelAt(p).walkable),
        Pico.yellow,
      ),
      // The stolen panels: the player's off their own side.
      AreaStealEffect() => (
        where((p) => mine(p) && p.homeSide != Team.player),
        Pico.blue,
      ),
      _ => (const <GridPos>[], Pico.white),
    };
    final list = changed.isNotEmpty ? changed.toList() : cells.toList();
    if (list.isEmpty) return null;
    return _Wave(list, color, _time, player.x);
  }

  static Color _panelColor(PanelState state) => switch (state) {
    PanelState.grass => Pico.green,
    PanelState.ice => Pico.white,
    PanelState.lava => Pico.orange,
    _ => Pico.lightGray,
  };

  /// [count] puffs (or sparks) out of [unit]'s body in [color].
  void _puffs(Fighter unit, Color color, int count, {bool sparks = false}) {
    final at = _body(unit.pos);
    for (var i = 0; i < count; i++) {
      final from = at + Vector2(_random.nextDouble() * 16 - 8, 0);
      _particles.add(
        sparks
            ? _Particle.spark(from, _random, color: color, spread: true)
            : _Particle.smoke(from, _random, color: color, spread: true),
      );
    }
  }

  @override
  void update(double dt) {
    _time += dt;
    if (battle.chargePad != _padAt) {
      _padAt = battle.chargePad;
      _padSince = _time;
      // A burst of energy as the column shoots up.
      if (_padAt case final pad?) {
        for (var i = 0; i < 10; i++) {
          _particles.add(
            _Particle.rise(
              _padBase(pad) + Vector2(_random.nextDouble() * 24 - 12, 0),
              _random,
              color: i.isEven ? Pico.lime : Pico.white,
            ),
          );
        }
      }
    }
    for (final enemy in battle.enemies) {
      if (enemy.has(Status.marked) && !enemy.hidden) {
        _markedSince.putIfAbsent(enemy, () => _time);
      }
    }
    _markedSince.removeWhere(
      (enemy, _) => !enemy.has(Status.marked) || enemy.isDead,
    );
    for (final particle in _particles) {
      particle.age += dt;
    }
    _particles.removeWhere((p) => p.age >= p.life);
    for (final wave in _waves) {
      for (final cell in wave.cells) {
        if (wave.popped.contains(cell) || _time < wave.startOf(cell)) {
          continue;
        }
        wave.popped.add(cell);
        // Bits of the new panel jumping off it.
        for (var i = 0; i < 3; i++) {
          final at =
              parent.cellCenter(cell) +
              Vector2(_random.nextDouble() * 24 - 12, 4);
          _particles.add(
            _Particle.smoke(at, _random, color: wave.color, spread: true),
          );
        }
      }
    }
    _waves.removeWhere((w) => _time > w.end);
    _shocks.removeWhere((start) => _time - start > _shockTime);
    _cardPops.removeWhere(
      (pop) => _time - pop.$1 > _cardPopTime + _cardPopStagger * (pop.$2 - 1),
    );
    _emit += dt;
    if (_emit >= _emitEvery) {
      _emit = 0;
      _emitParticles();
    }
    _clock += dt;
    if (_clock >= _reshapeTime) {
      _clock = 0;
      _seed = _random.nextInt(1 << 30);
    }
  }

  @override
  void render(Canvas canvas) {
    final hand = _hand();
    if (hand == null) return;
    final shape = Random(_seed);
    for (final wave in _waves) {
      _drawWave(canvas, wave);
    }
    if (_padAt case final pad?) {
      final base = _padBase(pad);
      drawChargeColumn(
        canvas,
        Offset(base.x, base.y),
        _time - _padSince,
        charging: battle.player.pos == pad,
      );
    }
    _drawAura(canvas);
    for (final pop in _cardPops) {
      _drawCardPop(canvas, pop);
    }
    for (final start in _shocks) {
      final t = (_time - start) / _shockTime;
      final at = _body(battle.player.pos);
      _aura
        ..color = Pico.orange.withValues(alpha: (1 - t).clamp(0, 1))
        ..strokeWidth = 4 * (1 - t) + 1;
      canvas.drawCircle(Offset(at.x, at.y), 8 + 150 * t, _aura);
    }
    if (_time < _fizzleUntil) {
      if (viewOf(battle.player) case final view?) {
        drawStatic(
          canvas,
          Rect.fromLTWH(
            view.position.x - view.size.x / 2,
            view.position.y - view.size.y,
            view.size.x,
            view.size.y,
          ),
          shape,
        );
      }
    }
    if (_time - _parryAt < _parryTime) {
      final at = _body(battle.player.pos) + Vector2(8, 0);
      final half = 4 + 6 * (_time - _parryAt) / _parryTime;
      canvas
        ..drawLine(
          Offset(at.x - half, at.y - half),
          Offset(at.x + half, at.y + half),
          _cross,
        )
        ..drawLine(
          Offset(at.x - half, at.y + half),
          Offset(at.x + half, at.y - half),
          _cross,
        );
    }
    for (final shot in battle.projectiles) {
      if (shot.fx != ChipFx.bolt && !shot.hooked) continue;
      final to = _body(shot.pos);
      final tip = Vector2(to.x, hand.y);
      // Arco Voltaico: lightning to its shot. Gancho: the chain reaching
      // out with the hook.
      shot.hooked
          ? _drawChain(canvas, hand, tip)
          : ShieldLinkLayer.drawBolt(canvas, hand, tip, shape);
    }
    for (final zap in battle.zaps) {
      final from = switch (zap.from) {
        final GridPos pos => _zapFrom(pos, zap.style),
        null => hand,
      };
      var to = _body(zap.to);
      // From the hand down its own row: level with the hand.
      if (zap.from == null && zap.to.y == battle.player.pos.y) {
        to = Vector2(to.x, from.y);
      }
      if (zap.style == ZapStyle.chain) to = _chainEnd(from, to, zap);
      drawZap(canvas, zap.style, from, to, shape, zap.corFx);
    }
    for (final particle in _particles) {
      particle.render(canvas);
    }
    for (final trail in battle.trails) {
      _drawTrail(canvas, trail);
    }
    for (final ring in battle.rings) {
      drawRings(canvas, hand, ring.count, Ring.lifetime - ring.ticksLeft);
    }
    if (battle.glitchTicks > 0) {
      for (final enemy in battle.enemies) {
        if (enemy.hidden) continue;
        if (viewOf(enemy) case final view?) {
          drawStatic(
            canvas,
            Rect.fromLTWH(
              view.position.x - view.size.x / 2,
              view.position.y - view.size.y,
              view.size.x,
              view.size.y,
            ),
            shape,
          );
        }
      }
    }
    for (final beam in battle.beams) {
      _beam(canvas, hand, beam, shape);
    }
    for (final MapEntry(key: enemy, value: since) in _markedSince.entries) {
      _drawReticle(canvas, enemy, min(1, (_time - since) / _lockTime));
    }
    if (battle.homingShots > 0) {
      if (battle.weakestEnemy() case final target?) {
        _dashed(canvas, hand, _body(target.pos));
      }
    }
    for (final bomb in battle.stickies) {
      _drawBomb(canvas, bomb, hand);
    }
    _drawCharges(canvas);
  }

  /// The card icons of [pop] rising out of the player one after the other
  /// and fading at the top, like the card showcase's; tinted green when
  /// back from the discard pile.
  void _drawCardPop(Canvas canvas, (double, int, bool) pop) {
    final (start, count, recycled) = pop;
    final icon = sprites.cardIcon;
    final body = _body(battle.player.pos);
    // 12 art pixels a side, as in the showcase.
    const size = 24.0;
    _cardPaint.colorFilter = recycled
        ? ColorFilter.mode(Pico.green.withValues(alpha: 0.6), BlendMode.srcATop)
        : null;
    for (var i = 0; i < count; i++) {
      final t = (_time - start - i * _cardPopStagger) / _cardPopTime;
      if (t < 0 || t >= 1) continue;
      final x = body.x + (i - (count - 1) / 2) * 18;
      final y = body.y - 12 - 28 * t;
      _cardPaint.color = Pico.white.withValues(
        alpha: t < 0.7 ? 1.0 : (1 - t) / 0.3,
      );
      canvas.drawImageRect(
        icon.image,
        icon.src,
        Rect.fromCenter(
          center: Offset(
            (x / 2).roundToDouble() * 2,
            (y / 2).roundToDouble() * 2,
          ),
          width: size,
          height: size,
        ),
        _cardPaint,
      );
    }
  }

  /// Each panel of [wave] flashes its color as the wave reaches it.
  void _drawWave(Canvas canvas, _Wave wave) {
    for (final cell in wave.cells) {
      final t = (_time - wave.startOf(cell)) / _Wave.flashTime;
      if (t < 0 || t >= 1) continue;
      _flash.color = wave.color.withValues(alpha: 0.6 * (1 - t));
      final rect = parent.cellRect(cell);
      canvas.drawRect(
        Rect.fromLTWH(rect.left + 2, rect.top + 2, rect.width - 4, 28),
        _flash,
      );
    }
  }

  /// Sobrecarga (yellow) and Overclock (blue): a ring pulsing at the
  /// player's feet until the next card spends it.
  void _drawAura(Canvas canvas) {
    final surge = battle.chainSurge;
    final clock = battle.overclocked;
    if (!surge && !clock) return;
    final view = viewOf(battle.player);
    if (view == null) return;
    // Both: they take turns.
    final yellow = surge && (!clock || (_time * 4).floor().isEven);
    drawAura(
      canvas,
      Offset(view.position.x, view.position.y),
      view.size.x,
      yellow ? Pico.yellow : Pico.blue,
      _time,
    );
  }

  /// The ring of Sobrecarga or Overclock at the feet of a body [width]
  /// wide standing on [feet], in battle pixels, [seconds] into its pulse.
  /// Shared with the card showcase.
  static void drawAura(
    Canvas canvas,
    Offset feet,
    double width,
    Color color,
    double seconds,
  ) {
    final pulse = (sin(seconds * 10) + 1) / 2;
    _aura
      ..color = color.withValues(alpha: 0.5 + 0.5 * pulse)
      ..strokeWidth = 2;
    canvas.drawOval(
      Rect.fromCenter(
        center: feet - const Offset(0, 4),
        width: width * 0.8 + 4 * pulse,
        height: 10 + 2 * pulse,
      ),
      _aura,
    );
  }

  /// Smoke behind Míssil shots and Foguete lobs, sparks behind every Fire
  /// shot of the player's side (Bala Incendiária, Torre Incendiária), gold
  /// embers behind Projectile shots while Munição Especial lasts, and
  /// sparks off the gun while the next attack is boosted (Bala Oca,
  /// Adrenalina).
  void _emitParticles() {
    for (final shot in battle.projectiles) {
      if (shot.team != Team.player) continue;
      final at = _shotAt(shot);
      if (shot.fx == ChipFx.smoke) {
        _particles.add(_Particle.smoke(at - Vector2(10, 0), _random));
      } else if (shot.element == Element.fire && shot.shooter is Obstacle) {
        // Torre Incendiária: flames licking off its fireball.
        for (var i = 0; i < 2; i++) {
          _particles.add(_Particle.flame(at - Vector2(6, 0), _random));
        }
      } else if (shot.element == Element.fire) {
        _particles.add(_Particle.spark(at, _random));
      } else if (shot.family == ChipFamily.projectile &&
          battle.projectileBonus > 0) {
        _particles.add(_Particle.spark(at, _random, color: Pico.yellow));
      }
    }
    if (_padAt case final pad? when _random.nextInt(3) == 0) {
      _particles.add(
        _Particle.rise(
          _padBase(pad) + Vector2(_random.nextDouble() * 20 - 10, 0),
          _random,
          color: _random.nextBool() ? Pico.lime : Pico.green,
        ),
      );
    }
    if (battle.attackBonus > 0 && _random.nextInt(4) == 0) {
      if (_hand() case final hand?) {
        _particles.add(
          _Particle.spark(hand, _random, color: Pico.yellow, spread: true),
        );
      }
    }
    for (final lob in battle.lobs) {
      if (lob.lob != Lob.rocket) continue;
      final t = 1 - lob.ticksLeft / lob.flightTicks;
      final at = ProjectileLayer.lobAt(
        ProjectileLayer.lobFrom(lob, parent, sprites, viewOf),
        parent.cellCenter(lob.to),
        t,
      );
      _particles.add(_Particle.smoke(at, _random));
    }
  }

  /// A streak of [style] from [from] to [to], in battle pixels (2 per art
  /// pixel). [shape] bends the bolts.
  static void drawZap(
    Canvas canvas,
    ZapStyle style,
    Vector2 from,
    Vector2 to,
    Random shape,
    Color corFx,
  ) {
    switch (style) {
      case ZapStyle.bolt:
        ShieldLinkLayer.drawBolt(canvas, from, to, shape);
      case ZapStyle.tracer:
        _tracer.color = corFx;
        canvas.drawLine(Offset(from.x, from.y), Offset(to.x, to.y), _tracer);
      case ZapStyle.laser:
        final a = Offset(from.x, from.y);
        final b = Offset(to.x, to.y);
        canvas
          ..drawCircle(
            a,
            _laserEdge.strokeWidth,
            Paint()..color = _laserEdge.color,
          )
          ..drawCircle(
            a,
            _laserCore.strokeWidth,
            Paint()..color = _laserCore.color,
          )
          ..drawCircle(
            b,
            _laserEdge.strokeWidth,
            Paint()..color = _laserEdge.color,
          )
          ..drawCircle(
            b,
            _laserCore.strokeWidth,
            Paint()..color = _laserCore.color,
          )
          ..drawLine(a, b, _laserEdge)
          ..drawLine(a, b, _laserCore);
      case ZapStyle.redLaser:
        final a = Offset(from.x, from.y);
        final b = Offset(to.x, to.y);
        canvas
          ..drawCircle(b, _redLaserEdge.strokeWidth, _redLaserEdgeFill)
          ..drawLine(a, b, _redLaserEdge)
          ..drawLine(a, b, _redLaserCore);
      case ZapStyle.chain:
        _drawChain(canvas, from, to);
      case ZapStyle.tractor:
        _drawTractor(canvas, from, to);
    }
  }

  /// The Gancho's chain end, [zap] being its chain from [hand] to the
  /// target at [target]: the first half it stays on the target (pulled in,
  /// its view gliding), the second half it winds back into the hand.
  static Vector2 _chainEnd(Vector2 hand, Vector2 target, Zap zap) {
    final age = 1 - zap.ticksLeft / zap.length;
    final back = (age * 2 - 1).clamp(0.0, 1.0);
    return target + (hand - target) * back;
  }

  /// Links alternating light and dark from [a] to [b] (Gancho).
  static void _drawChain(Canvas canvas, Vector2 a, Vector2 b) {
    const link = 6.0;
    final along = b - a;
    final length = along.length;
    if (length == 0) return;
    final step = along / length;
    for (var d = 0.0, i = 0; d < length; d += link, i++) {
      final from = a + step * d;
      final to = a + step * min(length, d + link);
      canvas.drawLine(
        Offset(from.x, from.y),
        Offset(to.x, to.y),
        i.isEven ? _chainLight : _chainDark,
      );
    }
  }

  /// A see-through blue band from [a] to [b] (Feixe Trator).
  static void _drawTractor(Canvas canvas, Vector2 a, Vector2 b) {
    final (from, to) = (Offset(a.x, a.y), Offset(b.x, b.y));
    canvas
      ..drawLine(from, to, _tractorGlow)
      ..drawLine(from, to, _tractorCore);
  }

  /// [count] rings growing out of the hand, one after the other, fading
  /// out; [age] in ticks, up to [Ring.lifetime].
  static void drawRings(Canvas canvas, Vector2 hand, int count, int age) {
    for (var i = 0; i < count; i++) {
      final grown = age - i * 3;
      if (grown <= 0) continue;
      final t = grown / Ring.lifetime;
      _ring.color = Pico.blue.withValues(alpha: (1 - t).clamp(0, 1));
      canvas.drawCircle(Offset(hand.x, hand.y), 4 + grown * 3, _ring);
    }
  }

  /// A few bars of static across an enemy's sprite, its [body] in battle
  /// pixels (Interferência).
  static void drawStatic(Canvas canvas, Rect body, Random shape) {
    for (var i = 0; i < 3; i++) {
      final y = body.top + (shape.nextInt((body.height ~/ 2).clamp(1, 99)) * 2);
      final x = body.left + shape.nextInt((body.width ~/ 4).clamp(1, 99)) * 2;
      final width = (4 + shape.nextInt(8) * 2).toDouble();
      _static.color = (shape.nextBool() ? Pico.white : Pico.lightGray)
          .withValues(alpha: 0.8);
      canvas.drawRect(Rect.fromLTWH(x, y, width, 2), _static);
    }
  }

  /// Fading ghosts of the player on each panel left behind by Investida or
  /// the Salto Acrobático's recoil.
  void _drawTrail(Canvas canvas, Trail trail) {
    final sprite = sprites.playerIdle;
    final alpha = trail.ticksLeft / Trail.lifetime;
    _ghost.color = Pico.blue.withValues(alpha: 0.5 * alpha);
    // Every panel left behind, from where they started, either way.
    final dir = trail.to.x > trail.from.x ? 1 : -1;
    for (var x = trail.from.x; x != trail.to.x; x += dir) {
      sprite.render(
        canvas,
        position: parent.cellFeet(GridPos(x, trail.from.y)),
        size: sprite.srcSize * 2,
        anchor: Anchor.bottomCenter,
        overridePaint: _ghost,
      );
    }
  }

  /// Four red corners closing in on [enemy] as [lock] goes from 0 to 1.
  void _drawReticle(Canvas canvas, Fighter enemy, double lock) {
    final view = viewOf(enemy);
    if (view == null) return;
    final center = view.position - Vector2(0, view.size.y / 2);
    final half = 12 + 16 * (1 - lock);
    const arm = 6.0;
    for (final (sx, sy) in const [(-1, -1), (1, -1), (-1, 1), (1, 1)]) {
      final corner = Offset(center.x + sx * half, center.y + sy * half);
      canvas
        ..drawLine(corner, corner.translate(-sx * arm, 0), _reticle)
        ..drawLine(corner, corner.translate(0, -sy * arm), _reticle);
    }
  }

  /// A red dashed line from [a] to [b], marching toward [b].
  void _dashed(Canvas canvas, Vector2 a, Vector2 b) {
    const dash = 6.0;
    final along = b - a;
    final length = along.length;
    if (length == 0) return;
    final step = along / length;
    final shift = (_time * 24) % (dash * 2);
    for (var d = shift - dash * 2; d < length; d += dash * 2) {
      final from = a + step * max(0, d);
      final to = a + step * min(length, d + dash);
      if (d + dash <= 0) continue;
      canvas.drawLine(Offset(from.x, from.y), Offset(to.x, to.y), _reticle);
    }
  }

  /// When each C4 was stuck on, for its flight from the hand.
  final _bombSince = Expando<double>();

  /// Seconds the C4 flies from the hand to its victim.
  static const bombFlight = 0.15;

  /// The C4: thrown from [hand], then stuck on its victim with a red light
  /// over it, blinking faster as it runs out.
  void _drawBomb(Canvas canvas, StickyBomb bomb, Vector2 hand) {
    final view = viewOf(bomb.victim);
    final body = view == null
        ? parent.cellCenter(bomb.victim.pos)
        : view.position - Vector2(0, view.size.y / 2);
    final flown = (_time - (_bombSince[bomb] ??= _time)) / bombFlight;
    drawC4(
      canvas,
      sprites.c4,
      Offset(hand.x, hand.y),
      Offset(body.x, body.y),
      flown,
      bomb.ticksLeft,
    );
  }

  static final _c4Paint = Paint()..filterQuality = FilterQuality.none;

  /// The C4 [flown] of its way from [from] to [to] (1 and over: stuck
  /// there, squashing flat as it lands), in battle px; once stuck, its red
  /// light blinks by [ticksLeft] of its fuse.
  static void drawC4(
    Canvas canvas,
    Sprite c4,
    Offset from,
    Offset to,
    double flown,
    int ticksLeft,
  ) {
    final size = c4.srcSize * 2;
    if (flown < 1) {
      // A low arc, spinning.
      final at =
          Offset.lerp(from, to, flown)! -
          Offset(0, 12 * 4 * flown * (1 - flown));
      canvas
        ..save()
        ..translate(at.dx, at.dy)
        ..rotate(flown * pi);
      c4.render(
        canvas,
        size: size,
        anchor: Anchor.center,
        overridePaint: _c4Paint,
      );
      canvas.restore();
      return;
    }
    // Stuck: wider and flatter for a moment.
    final squash = max(0.0, 1 - (flown - 1) * 3) * 0.25;
    canvas
      ..save()
      ..translate(to.dx, to.dy)
      ..scale(1 + squash, 1 - squash);
    c4.render(
      canvas,
      size: size,
      anchor: Anchor.center,
      overridePaint: _c4Paint,
    );
    canvas.restore();
    drawBombLight(canvas, Vector2(to.dx, to.dy), ticksLeft);
  }

  /// The C4's red light at [at], blinking faster as [ticksLeft] runs out.
  static void drawBombLight(Canvas canvas, Vector2 at, int ticksLeft) {
    final period = (ticksLeft ~/ 6).clamp(2, 10);
    if ((ticksLeft ~/ period).isOdd) return;
    canvas
      ..drawRect(
        Rect.fromCenter(center: Offset(at.x, at.y), width: 6, height: 6),
        _red,
      )
      ..drawRect(
        Rect.fromCenter(center: Offset(at.x, at.y), width: 2, height: 2),
        _white,
      );
  }

  /// One pip over the player's head per hit the barrier still cancels, when
  /// it can take more than one (Gerador de Domo).
  void _drawCharges(Canvas canvas) {
    final player = battle.player;
    if (player.barrierTicks <= 0 || player.barrierCharges <= 1) return;
    final view = viewOf(player);
    if (view == null) return;
    final top = view.position - Vector2(0, view.size.y + 4);
    final count = player.barrierCharges;
    for (var i = 0; i < count; i++) {
      final x = top.x - (count * 6 - 2) / 2 + i * 6;
      canvas.drawRect(Rect.fromLTWH(x, top.y, 4, 4), _blue);
    }
  }

  /// Down the row from the hand to the first enemy in it, or to the edge;
  /// it swells in, flickers, and thins out at the end.
  void _beam(Canvas canvas, Vector2 hand, Beam beam, Random shape) {
    final row = battle.player.pos.y;
    // Level with the gun barrel, like the line effects.
    final y = hand.y;
    var end = parent.size.x;
    for (
      var x = battle.player.pos.x + 1;
      !beam.pierce && x < gridColumns;
      x++
    ) {
      final unit = battle.unitAt(GridPos(x, row));
      if (unit != null && unit.team == Team.enemy) {
        end = parent.cellCenter(GridPos(x, row)).x;
        break;
      }
    }
    final age = beam.lifetime - beam.ticksLeft;
    final swell = min(1.0, (min(age, beam.ticksLeft) + 1) / 3);
    final flicker = shape.nextBool() ? 2.0 : 0.0;
    double snap(double v) => (v / 2).roundToDouble() * 2;
    void band(double half, Paint paint) {
      final h = snap(half * swell);
      if (h <= 0) return;
      canvas.drawCircle(Offset(hand.x, snap(y)), h * 1.25, paint);
      canvas.drawCircle(Offset(end, snap(y)), h * 1.25, paint);
      canvas.drawRect(
        Rect.fromLTRB(hand.x, snap(y) - h, end, snap(y) + h),
        paint,
      );
    }

    final (outer, middle, inner) = beamColors[beam.element]!;
    band(_beamGlow + flicker, outer);
    band(_beamCore + flicker / 2, middle);
    band(1, inner);
    // A burst of sparks where it hits.
    if (end < parent.size.x) {
      for (var i = 0; i < 4; i++) {
        final spark = Vector2(
          end + shape.nextInt(5) * 2 - 4,
          y + shape.nextInt(9) * 2 - 8,
        );
        canvas.drawRect(
          Rect.fromLTWH(snap(spark.x), snap(spark.y), 4, 4),
          inner,
        );
      }
    }
  }

  /// The player's gun barrel: the middle of the muzzle flash.
  ///
  /// Effects leave the end of what the last card used put in the fist,
  /// like its muzzle flash (see [PlayerAttackArt.emitter]), even after the
  /// attack frame is over (a beam outlasts it).
  Vector2? _hand() {
    final view = viewOf(battle.player);
    if (view == null) return null;
    final emitter = switch (battle.player.lastChip) {
      final def? => _artOf(def).emitter,
      null => PlayerAttackArt.hand,
    };
    return view.position - Vector2(view.size.x / 2, view.size.y) + emitter * 2;
  }

  /// The attack frame's layout of the last card used, kept while it is.
  PlayerAttackArt? _art;

  PlayerAttackArt _artOf(ChipDef def) {
    if (_art?.def != def) _art = PlayerAttackArt(sprites, def);
    return _art!;
  }

  /// Middle of whoever stands on [pos]: their view if there is one, else
  /// a body's height over the cell's feet line.
  Vector2 _body(GridPos pos) {
    final unit = battle.unitAt(pos);
    final view = unit == null ? null : viewOf(unit);
    if (view != null) return view.position - Vector2(0, view.size.y / 2);
    return parent.cellFeet(pos) - Vector2(0, 20);
  }

  /// The middle of the Placa de Recarga's ring on [pos] (see
  /// [GridComponent]), where its column rises from.
  Vector2 _padBase(GridPos pos) => parent.cellCenter(pos) - Vector2(0, 6);

  /// Height of the Placa de Recarga's column, in battle px.
  static const double _columnHeight = 84;

  /// The Placa de Recarga's column of green energy, risen [age] seconds
  /// ago from [base] (the middle of its ring), in battle px: it shoots up,
  /// then hums with bands climbing it, brighter while [charging] (the
  /// player stands in it).
  static void drawChargeColumn(
    Canvas canvas,
    Offset base,
    double age, {
    bool charging = false,
  }) {
    final grow = (age / 0.2).clamp(0.0, 1.0);
    final height = (_columnHeight * grow / 4).roundToDouble() * 4;
    if (height <= 0) return;
    final pulse = (sin(age * 8) + 1) / 2;
    final width = 22 + (pulse * 2).roundToDouble() * 2;
    final glow = charging ? 0.15 : 0.0;
    // In 4 px slices, fading out toward the top.
    for (var y = 0.0; y < height; y += 4) {
      final fade = 1 - y / height;
      final top = base.dy - y - 4;
      _column.color = Pico.green.withValues(
        alpha: (0.2 + 0.1 * pulse + glow) * fade,
      );
      canvas.drawRect(
        Rect.fromLTWH(base.dx - width / 2, top, width, 4),
        _column,
      );
      _column.color = Pico.lime.withValues(alpha: (0.35 + glow) * fade);
      canvas.drawRect(Rect.fromLTWH(base.dx - 4, top, 8, 4), _column);
      _column.color = Pico.green.withValues(alpha: 0.8 * fade);
      canvas
        ..drawRect(Rect.fromLTWH(base.dx - width / 2, top, 2, 4), _column)
        ..drawRect(Rect.fromLTWH(base.dx + width / 2 - 2, top, 2, 4), _column);
    }
    // Bands of energy climbing it.
    for (var i = 0; i < 3; i++) {
      final up = (age * 60 + i * height / 3) % height;
      _column.color = Pico.lime.withValues(alpha: 0.7 * (1 - up / height));
      canvas.drawRect(
        Rect.fromLTWH(
          base.dx - width / 2,
          ((base.dy - up) / 2).roundToDouble() * 2 - 2,
          width,
          2,
        ),
        _column,
      );
    }
    // A white flash as it shoots up.
    if (age < 0.2) {
      _column.color = Pico.white.withValues(alpha: 0.6 * (1 - age / 0.2));
      canvas.drawRect(
        Rect.fromLTWH(base.dx - width / 2, base.dy - height, width, height),
        _column,
      );
    }
  }

  /// Where a zap from [pos] starts: the sphere atop a Bobina Tesla, an
  /// enemy laser's gun, else the body there.
  Vector2 _zapFrom(GridPos pos, ZapStyle style) {
    if (battle.unitAt(pos) case final Obstacle coil
        when coil.kind == ObstacleKind.tesla) {
      if (viewOf(coil) case final view?) return _coilTop(view);
    }
    // An enemy's laser leaves its gun, as read from its art (Drone Laser).
    if (battle.unitAt(pos) case final EnemyFighter enemy
        when style == ZapStyle.redLaser) {
      final view = viewOf(enemy);
      final tip = sprites.enemyGunTip(enemy.def);
      if (view != null && tip != null) {
        return view.position +
            Vector2(-view.size.x / 2, -view.size.y) +
            tip * FighterComponent.artScale;
      }
    }
    return _body(pos);
  }

  /// The sphere atop a Bobina Tesla's art (row 3 of 16), at its right side.
  static Vector2 _coilTop(FighterComponent view) =>
      view.position + Vector2(6, -view.size.y * 0.78);

  /// Where the particles behind [shot] come from: level with the gun that
  /// fired it, like the shot itself (see [ProjectileLayer]).
  Vector2 _shotAt(Projectile shot) {
    final center = parent.cellCenter(shot.pos);
    return Vector2(center.x, center.y - (_lifts[shot] ??= _liftOf(shot)));
  }

  final _lifts = Expando<double>();

  double _liftOf(Projectile shot) {
    final center = parent.cellCenter(GridPos(0, shot.pos.y)).y;
    switch (shot.shooter) {
      case final Obstacle turret:
        // The barrel is a quarter down the art, like its muzzle flash.
        if (viewOf(turret) case final view?) {
          return center - (view.position.y - view.size.y * 0.75);
        }
      case null || PlayerFighter():
        if (_hand() case final hand? when battle.player.pos.y == shot.pos.y) {
          return parent.cellCenter(battle.player.pos).y - hand.y;
        }
      default:
    }
    return 0;
  }
}

/// Panels changed by a card ([cells]), flashing [color] one column after
/// the other, starting from column [origin] (the player's) at [start].
class _Wave {
  _Wave(this.cells, this.color, this.start, this.origin);

  /// Seconds between one column and the next.
  static const double step = 0.06;

  /// Seconds each panel flashes.
  static const double flashTime = 0.3;

  final List<GridPos> cells;
  final Color color;
  final double start;
  final int origin;

  /// Panels whose bits already jumped off.
  final Set<GridPos> popped = {};

  double startOf(GridPos cell) => start + (cell.x - origin).abs() * step;

  double get end =>
      start +
      cells.map((c) => (c.x - origin).abs()).reduce(max) * step +
      flashTime;
}

/// A square that drifts and fades: a smoke puff or a fire spark.
class _Particle {
  /// With [spread], it flies off any way, up more than down, instead of
  /// trailing behind a shot.
  _Particle.smoke(
    Vector2 at,
    Random random, {
    this.color = Pico.lightGray,
    bool spread = false,
  }) : position = at + Vector2(random.nextDouble() * 4 - 2, 0),
       velocity = spread
           ? Vector2(
               random.nextDouble() * 30 - 15,
               -12 - random.nextDouble() * 18,
             )
           : Vector2(-10, -12),
       life = 0.45,
       grows = true,
       base = 4;

  _Particle.spark(
    Vector2 at,
    Random random, {
    Color? color,
    bool spread = false,
  }) : position = at,
       velocity = spread
           ? Vector2(
               random.nextDouble() * 60 - 30,
               -10 - random.nextDouble() * 30,
             )
           : Vector2(
               -30 - random.nextDouble() * 30,
               random.nextDouble() * 40 - 30,
             ),
       life = 0.25,
       color = color ?? (random.nextBool() ? Pico.orange : Pico.yellow),
       grows = false,
       base = 4;

  /// A tongue of fire trailing a fireball and licking up (Torre
  /// Incendiária).
  _Particle.flame(Vector2 at, Random random)
    : position =
          at +
          Vector2(random.nextDouble() * 6 - 3, random.nextDouble() * 6 - 3),
      velocity = Vector2(
        -20 - random.nextDouble() * 30,
        -10 - random.nextDouble() * 30,
      ),
      life = 0.3,
      color = const [
        Pico.yellow,
        Pico.orange,
        Pico.orange,
        Pico.red,
      ][random.nextInt(4)],
      grows = false,
      base = 6;

  /// A mote of energy rising straight up (Placa de Recarga).
  _Particle.rise(Vector2 at, Random random, {required this.color})
    : position = at,
      velocity = Vector2(0, -50 - random.nextDouble() * 40),
      life = 0.5,
      grows = false,
      base = 4;

  final Vector2 position;
  final Vector2 velocity;
  final double life;
  final Color color;

  /// Smoke swells as it fades; sparks shrink.
  final bool grows;

  /// Size at birth, in battle px.
  final double base;
  double age = 0;

  static final _paint = Paint();

  void render(Canvas canvas) {
    final t = age / life;
    final at = position + velocity * age;
    final size = (grows ? base + 6 * t : base * (1 - t)).roundToDouble();
    if (size <= 0) return;
    _paint.color = color.withValues(alpha: 1 - t);
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(
          (at.x / 2).roundToDouble() * 2,
          (at.y / 2).roundToDouble() * 2,
        ),
        width: size,
        height: size,
      ),
      _paint,
    );
  }
}
