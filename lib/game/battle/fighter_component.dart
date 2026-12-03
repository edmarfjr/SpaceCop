import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/text.dart';

import '../../domain/battle/battle_state.dart';
import '../../domain/battle/enemies.dart';
import '../../domain/run/relics.dart';
import '../../ui/theme.dart';
import '../player_attack_art.dart';
import '../sprites.dart';
import 'damage_text.dart';
import 'grid_component.dart';
import 'projectile_layer.dart';
import 'summon_entrance.dart';

/// Renders one [Fighter] with its cart sprite and glides it toward its
/// simulated cell.
class FighterComponent extends PositionComponent with ParentIsA<GridComponent> {
  FighterComponent(this.fighter, this.sprites)
    : super(anchor: Anchor.bottomCenter) {
    size = _idleSprite.srcSize * artScale;
  }

  final Fighter fighter;
  final GameSprites sprites;

  /// The view is 2x the cart's 128px. Every sprite uses this same scale, so
  /// an art pixel is the same size everywhere; bigger units are bigger in
  /// the art itself.
  static const double artScale = 2;

  Sprite get _idleSprite {
    return switch (fighter) {
      EnemyFighter(:final def, :final stage, :final pose) => sprites.enemy(
        def,
        stage: stage,
        pose: pose,
      ),
      Obstacle(:final kind, :final element) => switch (sprites.obstacleFrames(
        kind,
        element: element,
      )) {
        final frames =>
          frames[(_clock / _obstacleFrameTime).floor() % frames.length],
      },
      _ => sprites.playerIdle,
    };
  }

  bool get _attacking {
    final f = fighter;
    return f is PlayerFighter && f.attackCooldown > 0;
  }

  /// The attack frame's layout for the card being used, kept while the
  /// same card is.
  PlayerAttackArt? _art;

  PlayerAttackArt? get _attackArt {
    final f = fighter;
    if (f is! PlayerFighter || !_attacking) return null;
    final def = f.lastChip;
    if (def == null) return null;
    if (_art?.def != def) _art = PlayerAttackArt(sprites, def);
    return _art;
  }

  /// The card's weapon or gun in the fist of the attack frame, outside the
  /// clip since it reaches past the sprite.
  void _drawHeld(Canvas canvas) {
    final art = _attackArt;
    final held = art?.held;
    final at = art?.heldAt;
    if (held == null || at == null) return;
    held.render(
      canvas,
      position: at * artScale,
      size: held.srcSize * artScale,
      overridePaint: _flashing ? _hurtPaint : null,
    );
  }

  /// White for 3 ticks, normal for 3, twice, starting on the hit. A fusing
  /// enemy blinks the same way until it blows up.
  bool get _flashing {
    final f = fighter;
    if (f is EnemyFighter && f.fusing) {
      return (_clock / _fuseBlinkTime).floor().isEven;
    }
    // A Dinamite blinks faster as its fuse runs out, like the C4's light.
    if (f case Obstacle(kind: ObstacleKind.dynamite, :final ticksLeft)) {
      return (ticksLeft ~/ (ticksLeft ~/ 6).clamp(2, 10)).isOdd;
    }
    final ticks = f.hurtTicks;
    return ticks > 0 && ((hurtFlashTicks - ticks) ~/ 3).isEven;
  }

  static const _fuseBlinkTime = 0.1;

  static final _hurtPaint = Paint()
    ..colorFilter = const ColorFilter.mode(Pico.white, BlendMode.srcATop);

  /// A phased Etéreo is drawn see-through.
  static final _phasedPaint = Paint()..color = const Color(0x80FFFFFF);

  /// The Holograma: see-through and blue, crossed by scanlines.
  static final _hologramPaint = Paint()
    ..colorFilter = ColorFilter.mode(
      Pico.blue.withValues(alpha: 0.5),
      BlendMode.srcATop,
    )
    ..color = const Color(0xB0FFFFFF);

  /// The Sacerdotisa's illusions: see-through and lightly green.
  static final _illusionPaint = Paint()
    ..colorFilter = ColorFilter.mode(
      Pico.green.withValues(alpha: 0.35),
      BlendMode.srcATop,
    )
    ..color = const Color(0x99FFFFFF);
  static final _scanline = Paint()..color = Pico.blue.withValues(alpha: 0.35);

  bool get _isDecoy =>
      fighter is Obstacle && (fighter as Obstacle).kind == ObstacleKind.decoy;

  /// Every other art pixel row darker, rolling slowly down.
  void _scanlines(Canvas canvas) {
    final shift = (_clock * 8).floor() % 2 * 2.0;
    for (var y = shift; y < size.y; y += 4) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.x, 2), _scanline);
    }
  }

  /// Seconds each energy shield frame stays on screen.
  static const _shieldFrameTime = 0.1;

  /// The attack sign shows over an enemy this long before its attack lands.
  static const _signTicks = ticksPerSecond ~/ 2;
  static const _signFrameTime = 0.1;

  /// Time since mount, for looped effects.
  double _clock = 0;

  static const _turretFlashTicks = 4;

  /// Row of the muzzle flash's art on its burst's point (see
  /// `PlayerAttackArt`), set on the gun's tip.
  static const _muzzleRootY = 3;

  /// Seconds each frame of an animated obstacle (the Drone) shows.
  static const _obstacleFrameTime = 0.15;
  static final _lifeBack = Paint()..color = Pico.darkBlue;
  static final _lifeFill = Paint()..color = Pico.blue;
  static final _enemyLifeFill = Paint()..color = Pico.red;
  static final _enemyLifeBorder = Paint()..color = Pico.white;

  /// Visor de Combate: the bar beside an enemy filling up to its next
  /// attack, red once it is close.
  static final _readyFill = Paint()..color = Pico.orange;
  static final _readyNear = Paint()..color = Pico.red;

  /// A status icon in the faded half of its blink.
  static final _fadedIcon = Paint()..color = const Color(0x4DFFFFFF);

  static final _hpText = TextPaint(
    style: const TextStyle(
      fontFamily: pixelFont,
      fontSize: 8,
      color: Pico.white,
    ),
  );

  /// Multi-cell enemies stand on their lowest row, centered on its cells.
  /// One leaping ([Lob.self]) follows the lob's arc.
  Vector2 get _target {
    final f = fighter;
    if (f is! EnemyFighter) return parent.cellFeet(f.pos);
    if (_leap case final leap?) {
      return ProjectileLayer.lobAt(
        parent.cellFeet(f.pos),
        parent.cellFeet(leap.to),
        1 - leap.ticksLeft / leap.flightTicks,
      );
    }
    final cells = f.cells.toList();
    final bottom = cells.map((c) => c.y).reduce(max);
    final feet = [
      for (final c in cells)
        if (c.y == bottom) parent.cellFeet(c),
    ];
    return feet.reduce((a, b) => a + b) / feet.length.toDouble();
  }

  /// Drawn in row order, with each row's projectiles right after it.
  int get _rowPriority {
    final f = fighter;
    final row = f is EnemyFighter
        ? f.cells.map((c) => c.y).reduce(max)
        : f.pos.y;
    // Under whoever walks over it.
    final barricade = f is Obstacle && f.kind == ObstacleKind.barricade;
    return ProjectileLayer.priorityOf(row) - (barricade ? 1 : 0);
  }

  LobView? get _leap {
    for (final lob in parent.battle.lobs) {
      if (lob.lob == Lob.self && identical(lob.from, fighter)) return lob;
    }
    return null;
  }

  @override
  void onMount() {
    super.onMount();
    position = _target;
    priority = _rowPriority;
  }

  @override
  void update(double dt) {
    super.update(dt);
    _clock += dt;
    // Mid-leap the arc is followed exactly; otherwise glide over.
    _leap == null
        ? position.lerp(_target, min(1, dt * 20))
        : position.setFrom(_target);
    final rowPriority = _rowPriority;
    if (priority != rowPriority) priority = rowPriority;
  }

  @override
  void render(Canvas canvas) {
    if (fighter.hidden) return;
    final f = fighter;
    if (f is! Obstacle || f.spawnTicks <= 0) {
      _renderBody(canvas, SummonEntrance.none);
      return;
    }
    // A summon coming in: moved, scaled from its feet, sunk or half drawn,
    // with what goes with it around.
    final p = 1 - f.spawnTicks / summonTicks;
    final entrance = SummonEntrance.of(f.kind, p);
    canvas
      ..save()
      ..translate(
        entrance.dx * artScale + size.x / 2,
        entrance.dy * artScale + size.y,
      )
      ..scale(entrance.scaleX, entrance.scaleY)
      ..translate(-size.x / 2, -size.y);
    _renderBody(canvas, entrance);
    canvas.restore();
    SummonEntrance.drawFx(
      canvas,
      f.kind,
      p,
      size.x,
      size.y,
      Random((_clock * 16).floor()),
      element: f.element,
    );
  }

  void _renderBody(Canvas canvas, SummonEntrance entrance) {
    final sprite = switch (fighter) {
      EnemyFighter(:final def, :final stage, :final pose, attackFrame: true) =>
        sprites.enemy(def, attacking: true, stage: stage, pose: pose),
      EnemyFighter(:final def, :final stage, :final pose) => sprites.enemy(
        def,
        stage: stage,
        pose: pose,
      ),
      PlayerFighter(:final pose) when _attacking => sprites.playerPose(pose),
      _ => _idleSprite,
    };
    // Digging in or climbing out: the sprite slides below its feet line.
    final buried = switch (fighter) {
      EnemyFighter(:final buried) => buried,
      _ => entrance.sink,
    };
    canvas
      ..save()
      ..clipRect(
        Rect.fromLTRB(0, size.y * (1 - entrance.reveal), size.x, size.y),
      );
    sprite.render(
      canvas,
      position: Vector2(0, size.y * buried),
      size: size,
      overridePaint: _flashing || entrance.flash
          ? _hurtPaint
          : fighter is EnemyFighter && (fighter as EnemyFighter).phased
          ? _phasedPaint
          : _isDecoy
          ? _hologramPaint
          //: fighter is EnemyFighter &&
          //      (fighter as EnemyFighter).def == Enemies.illusion
          //? _illusionPaint
          : null,
    );
    if (_isDecoy) _scanlines(canvas);
    canvas.restore();
    _drawHeld(canvas);
    // Energy shield: the player's barrier, or an enemy nothing can hurt.
    final shielded = switch (fighter) {
      PlayerFighter(:final barrierTicks) => barrierTicks > 0,
      final EnemyFighter enemy =>
        enemy.invulnerable || parent.battle.prismGuarded(enemy),
      _ => false,
    };
    // Front shield: only straight shots from the front stop on it.
    final f = fighter;
    if (!shielded &&
        f is EnemyFighter &&
        f.def.frontShield &&
        f.shieldDown == 0) {
      final frames = sprites.frontShield;
      final frame = frames[(_clock / _shieldFrameTime).floor() % frames.length];
      frame.render(
        canvas,
        position: Vector2(0, size.y / 2),
        size: frame.srcSize * artScale,
        anchor: Anchor.centerLeft,
      );
    }
    if (shielded) {
      final frames = sprites.energyShield;
      final frame = frames[(_clock / _shieldFrameTime).floor() % frames.length];
      final shieldSize = frame.srcSize * artScale;
      frame.render(
        canvas,
        position: size / 2,
        size: shieldSize,
        anchor: Anchor.center,
      );
    }
    if (fighter case Obstacle(
      kind: ObstacleKind.turret,
      :final fireTimer,
      :final fireEvery,
      :final ticksLeft,
      :final lifetime,
    )) {
      // Flash at the barrel right after each shot.
      if (fireTimer > fireEvery - _turretFlashTicks) {
        final muzzle = sprites.muzzleFrame(
          fireEvery - fireTimer,
          _turretFlashTicks,
        );
        muzzle.render(
          canvas,
          position: Vector2(size.x, size.y * 0.25),
          size: muzzle.srcSize * artScale,
        );
      }
      // Time left, as a bar under the turret.
      final bar = Rect.fromLTWH(0, size.y + 1, size.x, 2);
      canvas
        ..drawRect(bar, _lifeBack)
        ..drawRect(
          Rect.fromLTWH(
            bar.left,
            bar.top,
            bar.width * ticksLeft / lifetime,
            bar.height,
          ),
          _lifeFill,
        );
    }
    // From the gun's tip, or in front of the bare hand without one.
    // Its frames play over the whole attack frame.
    if (_attackArt case PlayerAttackArt(:final muzzleAt?)) {
      final muzzle = sprites.muzzleFrame(
        playerAttackCooldown - (fighter as PlayerFighter).attackCooldown,
        playerAttackCooldown,
      );
      muzzle.render(
        canvas,
        position: muzzleAt * artScale,
        size: muzzle.srcSize * artScale,
      );
    }
    // An enemy's shot: the flash at its gun's tip, pointing left.
    if (fighter case EnemyFighter(
      :final def,
      :final muzzleTicks,
    ) when muzzleTicks > 0) {
      if (sprites.enemyGunTip(def) case final tip?) {
        final muzzle = sprites.muzzleFrame(
          enemyMuzzleTicks - muzzleTicks,
          enemyMuzzleTicks,
        );
        canvas
          ..save()
          ..translate(tip.x * artScale, (tip.y - _muzzleRootY) * artScale)
          ..scale(-1, 1);
        muzzle.render(canvas, size: muzzle.srcSize * artScale);
        canvas.restore();
      }
    }
    // Enemy life bar, under the feet. Parts (a boss's arms) have none of
    // their own.
    if (fighter case final EnemyFighter enemy when !enemy.def.part) {
      final bar = Rect.fromLTWH(8, size.y + 2, size.x - 16, 3);
      canvas
        ..drawRect(bar.inflate(1), _enemyLifeBorder)
        ..drawRect(bar, _lifeBack)
        ..drawRect(
          Rect.fromLTWH(
            bar.left,
            bar.top,
            bar.width * (enemy.hp / enemy.maxHp).clamp(0, 1),
            bar.height,
          ),
          _enemyLifeFill,
        );
    }
    // Obstacles show their life as a number; a Lança has none worth
    // showing.
    if (fighter case Obstacle(
      :final kind,
    ) when kind != ObstacleKind.spear && kind != ObstacleKind.dynamite) {
      _hpText.render(
        canvas,
        '${fighter.hp}',
        Vector2(size.x / 2, -2),
        anchor: Anchor.bottomCenter,
      );
    }
    // Visor de Combate: how close the next attack is, as a vertical bar
    // on the enemy's left (its right edge may sit under the HUD), filling
    // from the bottom.
    if (fighter case final EnemyFighter enemy
        when !enemy.def.part && parent.battle.hasRelic(Relics.combatVisor)) {
      final ready = enemy.def.behavior.readiness(enemy);
      if (ready != null) {
        final bar = Rect.fromLTWH(-3, 2, 2, size.y - 4);
        canvas
          ..drawRect(bar, _lifeBack)
          ..drawRect(
            Rect.fromLTRB(
              bar.left,
              bar.bottom - bar.height * ready,
              bar.right,
              bar.bottom,
            ),
            ready >= 0.8 ? _readyNear : _readyFill,
          );
      }
    }
    // Active statuses, in a row above the head.
    // Aparar and Leitura de Padrão show as one more icon while they last,
    // and an Etéreo held solid as an anchor.
    final guard = parent.battle.guardTicks;
    final icons = [
      for (final status in fighter.statuses.keys) sprites.status(status),
      if (fighter is PlayerFighter && parent.battle.parryTicks > 0)
        sprites.parryIcon,
      if (fighter is PlayerFighter && guard > 0) sprites.guardIcon,
      if (fighter case EnemyFighter(
        :final def,
        :final materialTicks,
      ) when def.kind == EnemyKind.ethereal && materialTicks > 0)
        sprites.anchorIcon,
    ];
    // Leitura de Padrão blinks its last second.
    final guardFading =
        guard > 0 && guard <= ticksPerSecond && (guard ~/ 4).isOdd;
    // An enemy's sit one art pixel over the top of its drawing (as drawn
    // now, sunk if digging in); the rest at a fixed height.
    var iconsY = 6.0;
    // Where the attack sign's bottom goes when there are no icons.
    var headY = 6.0;
    if (fighter is EnemyFighter) {
      if (sprites.opaqueTop(sprite) case final top?) {
        final drawnTop = min(top * artScale + size.y * buried, size.y);
        iconsY = drawnTop - artScale - 8;
        headY = drawnTop - artScale;
      }
    }
    // 8 px per icon, 1 px gap between them.
    final iconCount = icons.length;
    var x = (size.x - (iconCount * 9 - 1)) / 2;
    for (final icon in icons) {
      icon.render(
        canvas,
        position: Vector2(x, iconsY),
        size: Vector2.all(12),
        overridePaint: guardFading && icon == sprites.guardIcon
            ? _fadedIcon
            : null,
      );
      x += 9;
    }
    // Attack sign over the head, the last half second before an attack:
    // one art pixel over the status icons, if any.
    if (fighter case final EnemyFighter enemy) {
      final left = parent.battle.ticksToAttack(enemy);
      if (left != null && left <= _signTicks) {
        final frames = sprites.attackSign;
        final frame = frames[(_clock / _signFrameTime).floor() % frames.length];
        frame.render(
          canvas,
          position: Vector2(
            size.x / 2,
            iconCount == 0 ? headY : iconsY - artScale,
          ),
          size: frame.srcSize * artScale,
          anchor: Anchor.bottomCenter,
        );
      }
    }
    // Bala Oca, Adrenalina: the damage the next attack gains, over the
    // head (over the status icons, if any), until an attack spends it.
    if (fighter is PlayerFighter) {
      final bonus = parent.battle.attackBonus;
      if (bonus > 0) {
        DamageText.paintText(
          canvas,
          parent.battle.attackCharges > 0
              ? '+$bonus x${parent.battle.attackCharges}'
              : '+$bonus',
          Vector2(size.x / 2, iconCount == 0 ? 12 : 5),
          Pico.yellow,
          0,
          8,
        );
      }
    }
  }
}
