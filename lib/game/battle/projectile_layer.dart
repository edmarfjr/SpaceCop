import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:starcop/game/battle/fighter_component.dart';
import 'package:starcop/game/player_attack_art.dart';

import '../../domain/battle/battle_state.dart';
import '../../domain/chips/battle_chip.dart' show ChipFx, ChipDef;
import '../../domain/element.dart';
import '../../domain/grid.dart';
import '../../ui/theme.dart';
import '../sprites.dart';
import 'grid_component.dart';

/// Draws every projectile, lobbed attack and explosion straight from
/// [BattleState].
///
/// Projectiles are short-lived and numerous, so a layer that reads the
/// simulation is simpler than syncing a component per shot.
///
/// There is one layer per grid row, drawn right after the fighters of that
/// row ([priorityOf]), so a shot on an upper row goes behind a fighter
/// standing on a lower one. The [ground] layer, under every fighter, draws
/// the warnings on the panels.
class ProjectileLayer extends Component with ParentIsA<GridComponent> {
  ProjectileLayer.ground(this.battle, this.sprites, this.viewOf)
    : row = null,
      super(priority: 0);

  ProjectileLayer.row(this.battle, this.sprites, this.viewOf, int this.row)
    : super(priority: priorityOf(row) + 1);

  /// Priority of the fighters standing on [row]; deeper rows draw later.
  static int priorityOf(int row) => 10 * (row + 1);

  final BattleState battle;
  final GameSprites sprites;

  final FighterComponent? Function(Fighter fighter) viewOf;

  /// Row this layer draws; null for the ground layer.
  final int? row;

  /// Art is drawn at 2x, like the fighters.
  static final Vector2 _size = Vector2.all(32);

  /// Peak height of a lob, in px above the straight line.
  static const double lobHeight = 28;

  /// Where [lob] leaves from: the point of its thrower's art set in
  /// [SpriteFiles.enemyLobOrigins], else the center of its panel.
  static Vector2 lobFrom(
    LobView lob,
    GridComponent grid,
    GameSprites sprites,
    FighterComponent? Function(Fighter fighter) viewOf,
  ) {
    if (lob.from case final EnemyFighter enemy) {
      final origin = sprites.enemyLobOrigin(enemy.def);
      final view = viewOf(enemy);
      if (origin != null && view != null) {
        final topLeft = view.position - Vector2(view.size.x / 2, view.size.y);
        return topLeft + origin * FighterComponent.artScale;
      }
    }
    return grid.cellCenter(lob.from.pos);
  }

  /// Where a lob is at [t] (0 to 1) of its flight from [from] to [to].
  static Vector2 lobAt(Vector2 from, Vector2 to, double t) =>
      from + (to - from) * t - Vector2(0, lobHeight * 4 * t * (1 - t));

  /// How a lobbed sprite is turned at [t] of its flight from [from] to
  /// [to]: a [Lob.rocket] points along the arc (its art points right), a
  /// tumbling one turns once forward, the rest stays upright. [height] is
  /// the arc's peak, for the direction.
  static double lobTurn(
    Lob lob,
    Vector2 from,
    Vector2 to,
    double t, {
    required bool tumbles,
    double height = lobHeight,
  }) {
    if (lob == Lob.rocket) {
      final along = to - from - Vector2(0, height * 4 * (1 - 2 * t));
      return atan2(along.y, along.x);
    }
    if (!tumbles) return 0;
    return (to.x >= from.x ? 1 : -1) * t * 2 * pi;
  }

  static final _dangerWhite = Paint()
    ..color = Pico.yellow
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;
  static final _dangerRed = Paint()
    ..color = Pico.red
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;
  static final _terrain = Paint()
    ..color = Pico.lightGray
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;

  int _frame = 0;

  Paint get _dangerPaint => (_frame ~/ 3).isEven ? _dangerWhite : _dangerRed;

  PlayerAttackArt? _art;

  PlayerAttackArt _artOf(ChipDef def) {
    if (_art?.def != def) _art = PlayerAttackArt(sprites, def);
    return _art!;
  }

  /// Height of a flash on a body (a blow, a charge), in px above the
  /// panel's center.
  static const double _bodyLift = 32;

  /// How far above its panel's center each shot flies, fixed when it is
  /// first drawn: level with the gun that fired it.
  final _lifts = Expando<double>();

  double _liftOf(Projectile shot) =>
      _lifts[shot] ??= _shooterLift(shot.shooter, shot.pos.y);

  /// Height of [shooter]'s gun above the center of the panels of [row]:
  /// the barrel of the player's card (or the bare hand), the tip of an
  /// enemy's gun read from its art, or a turret's barrel.
  double _shooterLift(Fighter? shooter, int row) {
    final center = parent.cellCenter(GridPos(0, row)).y;
    switch (shooter) {
      case EnemyFighter(:final def):
        final view = viewOf(shooter);
        final tip = sprites.enemyGunTip(def);
        if (view == null || tip == null) break;
        final y =
            view.position.y - view.size.y + tip.y * FighterComponent.artScale;
        return center - y;
      case Obstacle():
        // The barrel is a quarter down the art, like its muzzle flash.
        final view = viewOf(shooter);
        if (view == null) break;
        return center - (view.position.y - view.size.y * 0.75);
      default:
        break;
    }
    // The player's, and shots fired from nowhere: from the player's gun.
    final player = battle.player;
    final def = player.lastChip;
    final art = def == null ? null : _artOf(def);
    final body = art?.body ?? sprites.playerIdle;
    final emitter = art?.emitter ?? PlayerAttackArt.hand;
    final feet = parent.cellFeet(GridPos(0, row)).y;
    final y = feet - (body.srcSize.y - emitter.y) * FighterComponent.artScale;
    return center - y;
  }

  /// Where [flash] is drawn above its panel's center.
  double _flashLift(HitFlash flash) => switch (flash.height) {
    FlashHeight.ground => 0,
    FlashHeight.body => _bodyLift,
    FlashHeight.shot => switch (flash.shot) {
      final shot? => _liftOf(shot),
      null => _bodyLift,
    },
  };

  /// Enemy shots' frames: act 2 has its own.
  List<Sprite> get _enemyShot => parent.act == 2 ? sprites.shot2 : sprites.shot;

  @override
  void update(double dt) => _frame++;

  @override
  void render(Canvas canvas) {
    final row = this.row;
    if (row == null) {
      _renderGround(canvas);
      return;
    }
    for (final shot in battle.projectiles) {
      // The beam covers its own shots.
      // The beam covers its own shots; the Gancho's hook is its chain.
      if (shot.pos.y != row || shot.fx == ChipFx.beam || shot.hooked) continue;
      final at = parent.cellCenter(shot.pos) - Vector2(0, _liftOf(shot));
      // Torre Incendiária: a fireball out of its nozzle.
      if (shot.element == Element.fire && shot.shooter is Obstacle) {
        drawFireball(canvas, Offset(at.x, at.y), _frame ~/ 3);
        continue;
      }
      // Míssil: its own rocket, pointing ahead (2x like the lobs).
      if (shot.fx == ChipFx.smoke) {
        final missile = sprites.missile;
        canvas
          ..save()
          ..translate(at.x, at.y);
        if (shot.dir < 0) canvas.scale(-1, 1);
        missile.render(
          canvas,
          size: missile.srcSize * 2,
          anchor: Anchor.center,
        );
        canvas.restore();
        continue;
      }
      final frames = shot.team == Team.enemy ? _enemyShot : sprites.shot;
      (shot.fx == ChipFx.spear ? sprites.spear : frames[_frame ~/ 6 % 2])
          .render(canvas, position: at, size: _size, anchor: Anchor.center);
    }
    for (final lob in battle.lobs) {
      if (lob.to.y != row || lob.lob == Lob.self) continue;
      final from = lobFrom(lob, parent, sprites, viewOf);
      final to = parent.cellCenter(lob.to);
      final t = 1 - lob.ticksLeft / lob.flightTicks;
      final at = lobAt(from, to, t);
      final enemy = switch (lob.from) {
        EnemyFighter(:final def) => def,
        _ => null,
      };
      if (SpriteFiles.shotLobs.contains(enemy)) {
        _enemyShot[_frame ~/ 6 % 2].render(
          canvas,
          position: at,
          size: _size,
          anchor: Anchor.center,
        );
        continue;
      }
      final sprite = sprites.lobbed(lob.lob, chip: lob.chip, enemy: enemy);
      canvas
        ..save()
        ..translate(at.x, at.y)
        ..rotate(
          lobTurn(
            lob.lob,
            from,
            to,
            t,
            tumbles: sprites.tumbles(lob.lob, chip: lob.chip, enemy: enemy),
          ),
        );
      // 2x like the fighters: the grenades are smaller than a ball.
      sprite.render(canvas, size: sprite.srcSize * 2, anchor: Anchor.center);
      canvas.restore();
    }
    // Smoke clouds, over whoever stands in them.
    for (var x = 0; x < gridColumns; x++) {
      final pos = GridPos(x, row);
      if (!battle.panelAt(pos).smoky) continue;
      sprites.smoke[_frame ~/ 10 % 2].render(
        canvas,
        position: parent.cellCenter(pos),
        size: _size,
        anchor: Anchor.center,
      );
    }
    for (final flash in battle.flashes) {
      if (flash.pos.y != row) continue;
      final tint = _tint(flash);
      if (flash.kind == FlashKind.slash) {
        final frame =
            (HitFlash.lifetime - flash.ticksLeft) *
            sprites.slash.length ~/
            HitFlash.lifetime;
        // Swung leftward (an enemy's), it is laid out on the other side.
        final side = flash.mirrored ? -1 : 1;
        _drawSlash(
          canvas,
          sprites.slash[frame.clamp(0, sprites.explosion.length - 1)],
          parent.cellCenter(flash.pos + GridPos(side, 0)),
          tint,
          mirrored: flash.mirrored,
        );
        continue;
      }
      if (flash.kind == FlashKind.slashH) {
        // Across its panel and the next one, centered between them.
        final frame =
            (HitFlash.lifetime - flash.ticksLeft) *
            sprites.slashH.length ~/
            HitFlash.lifetime;
        // Swung leftward (an enemy's): its panel and the one left of it.
        final side = flash.mirrored ? -1 : 1;
        final from = parent.cellCenter(flash.pos);
        final to =
            parent.cellCenter(flash.pos + GridPos(side, 0)) + Vector2(0, -40);
        _drawSlash(
          canvas,
          sprites.slashH[frame.clamp(0, sprites.explosion.length - 1)],
          (from + to) / 2,
          tint,
          mirrored: flash.mirrored,
        );
        continue;
      }
      if (flash.kind == FlashKind.cut) {
        // Half the slash, leaning toward the panel it hits.
        final cut = sprites.cut;
        final frame =
            (HitFlash.lifetime - flash.ticksLeft) *
            sprites.cut.length ~/
            HitFlash.lifetime;
        final at = parent.cellCenter(flash.pos) + Vector2(0, -24);
        canvas
          ..save()
          ..translate(
            at.x,
            flash.pos.y < battle.player.pos.y ||
                    flash.pos.y > battle.player.pos.y
                ? at.y + 24
                : at.y,
          )
          ..rotate(
            flash.pos.y < battle.player.pos.y
                ? -_cutAngle
                : flash.pos.y > battle.player.pos.y
                ? _cutAngle
                : 0,
          );
        cut[frame.clamp(0, sprites.explosion.length - 1)].render(
          canvas,
          size: cut[frame.clamp(0, sprites.explosion.length - 1)].srcSize * 2,
          anchor: Anchor.center,
          overridePaint: tint,
        );
        canvas.restore();
        continue;
      }
      final frame =
          (HitFlash.lifetime - flash.ticksLeft) *
          sprites.explosion.length ~/
          HitFlash.lifetime;
      sprites.explosion[frame.clamp(0, sprites.explosion.length - 1)].render(
        canvas,
        position: parent.cellCenter(flash.pos) - Vector2(0, _flashLift(flash)),
        size: _size,
        anchor: Anchor.center,
        overridePaint: tint,
      );
    }
  }

  static final _fire = Paint()..isAntiAlias = false;

  /// A flickering fireball flying right, centered on [at], in battle px
  /// (2 per art pixel): a yellow heart in orange flames, a red tail
  /// behind. [flicker] picks its shape.
  static void drawFireball(Canvas canvas, Offset at, int flicker) {
    // Art pixels of each layer, from the ball's heart: (x, y, w, h).
    final tail = flicker.isEven ? 4.0 : 5.0;
    final layers = [
      (Pico.red, [(-2 - tail, -1.0, tail + 2, 2.0), (-3.0, -3.0, 4.0, 6.0)]),
      (
        Pico.orange,
        [
          (-3.0, -2.0, 6.0, 4.0),
          (-2.0, -3.0, 4.0, 6.0),
          (-tail, flicker.isEven ? -2.0 : 0.0, tail - 2, 2.0),
        ],
      ),
      (Pico.yellow, [(-1.0, -1.0, 3.0, 2.0)]),
      (Pico.white, [(1.0, -1.0, 1.0, 1.0)]),
    ];
    for (final (color, rects) in layers) {
      _fire.color = color;
      for (final (x, y, w, h) in rects) {
        canvas.drawRect(
          Rect.fromLTWH(at.dx + x * 2, at.dy + y * 2, w * 2, h * 2),
          _fire,
        );
      }
    }
  }

  /// [sprite] at 2x centered on [at], flipped left-right if [mirrored].
  static void _drawSlash(
    Canvas canvas,
    Sprite sprite,
    Vector2 at,
    Paint? tint, {
    required bool mirrored,
  }) {
    final size = sprite.srcSize * 2;
    if (!mirrored) {
      sprite.render(
        canvas,
        position: at,
        size: size,
        anchor: Anchor.center,
        overridePaint: tint,
      );
      return;
    }
    canvas
      ..save()
      ..translate(at.x, at.y)
      ..scale(-1, 1);
    sprite.render(
      canvas,
      size: size,
      anchor: Anchor.center,
      overridePaint: tint,
    );
    canvas.restore();
  }

  /// Slant of a Foice cut, in radians.
  static const _cutAngle = 0.6;

  /// Recolors a flash: the element's color for tinted ones, blue for the
  /// Pulso EMP's. Fire keeps the art's own orange.
  static Paint? _tint(HitFlash flash) => tintOf(flash.kind, flash.element);

  /// The paint that recolors a flash of [kind] and [element]; null keeps
  /// the art's own colors.
  static Paint? tintOf(FlashKind kind, Element? element) {
    final color = kind == FlashKind.pulse
        ? Pico.blue
        : switch (element) {
            Element.aqua => Pico.blue,
            Element.elec => Pico.yellow,
            Element.wood => Pico.green,
            Element.fire =>
              kind == FlashKind.slash || kind == FlashKind.slashH
                  ? Pico.orange
                  : null,
            _ => null,
          };
    if (color == null) return null;
    return _tints.putIfAbsent(
      color,
      () => Paint()
        ..colorFilter = ColorFilter.mode(
          color.withValues(alpha: 0.7),
          BlendMode.srcATop,
        ),
    );
  }

  static final _tints = <Color, Paint>{};

  /// Outlines of the warned panels and of the panels enemy shots are on
  /// (the cart's warning), under the fighters.
  void _renderGround(Canvas canvas) {
    final dangerPaint = _dangerPaint;
    for (final telegraph in battle.telegraphs) {
      canvas.drawRect(
        parent.cellRect(telegraph.pos).deflate(2),
        telegraph.kind == TelegraphKind.damage ? dangerPaint : _terrain,
      );
    }
    for (final shot in battle.projectiles) {
      if (shot.team != Team.player) {
        canvas.drawRect(parent.cellRect(shot.pos).deflate(2), dangerPaint);
      }
    }
  }
}
