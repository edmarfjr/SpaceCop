import 'dart:ui';

import 'package:flame/components.dart';

import '../../domain/battle/battle_state.dart';
import '../../domain/battle/combat_tutorial.dart';
import '../../domain/battle/panels.dart';
import '../../domain/grid.dart';
import '../../ui/theme.dart';
import '../sprites.dart';

/// Draws the 6x3 panels and converts grid coordinates to local pixels.
///
/// The player's cell lives in [BattleState] (the simulation); this component
/// is the single place that knows how a [GridPos] maps to the screen, so
/// fighters and projectiles are added as its children and use [cellCenter].
class GridComponent extends PositionComponent {
  GridComponent({
    required this.battle,
    required this.sprites,
    this.tutorial,
    this.act = 1,
    super.position,
  }) : super(
         size: Vector2(
           cellSize.x * gridColumns,
           cellSize.y * (gridRows - 1) + panelSize.y,
         ),
       );

  final BattleState battle;
  final GameSprites sprites;

  /// The combat tutorial, whose target panels get a blinking yellow frame:
  /// drawn with the panels, so the fighters stand over it.
  final CombatTutorial? tutorial;

  /// The run's act: acts 2 and 3 draw normal panels with their own
  /// sprite ([GameSprites.panel2], [GameSprites.panel3]).
  final int act;

  /// The tutorial's frame, inside the cell like a selection frame.
  static final _target = Paint()
    ..color = AppColors.highlight
    ..style = PaintingStyle.stroke
    ..strokeWidth = Stroke.focus;

  /// Top-left of the grid in the battle screen: centered horizontally
  /// ((384 - 240) / 2), between the status and the hand.
  static final Vector2 origin = Vector2(72, 48);

  /// Cart cells are 20x14 at 128px; doubled for a 256px-wide view.
  static final Vector2 cellSize = Vector2(40, 32);

  /// Panels are taller than a cell (cart: 20x20 over a 14px row step), so
  /// each row overlaps the one behind it for a pseudo-3D look.
  static final Vector2 panelSize = Vector2(40, 40);

  /// Where fighters stand, measured from the cell's top edge.
  static const double footOffset = 16;

  /// Mines are drawn faded: only the player knows where they are.
  static final _mine = Paint()..color = Pico.white.withValues(alpha: 0.6);

  /// A mine just laid: blinks red twice before it settles.
  static final _freshMine = Paint()
    ..colorFilter = const ColorFilter.mode(Pico.red, BlendMode.srcATop);

  /// Placa de Recarga: a green glow pulsing over its panel.
  static final _pad = Paint()..color = Pico.green;

  Vector2 cellTopLeft(GridPos pos) =>
      Vector2(pos.x * cellSize.x, pos.y * cellSize.y);

  Vector2 cellCenter(GridPos pos) => cellTopLeft(pos) + cellSize / 2;

  /// Point where a fighter on [pos] has its feet.
  Vector2 cellFeet(GridPos pos) =>
      cellTopLeft(pos) + Vector2(cellSize.x / 2, footOffset);

  Rect cellRect(GridPos pos) => Rect.fromLTWH(
    3 + (pos.x * cellSize.x),
    3 + (pos.y * cellSize.y),
    cellSize.x - 4,
    cellSize.y - 4,
  );

  @override
  void render(Canvas canvas) {
    final targets = switch (tutorial) {
      final tutorial? when !tutorial.finished && tutorialBlink(battle) =>
        tutorial.targets,
      _ => const <GridPos>{},
    };
    // Back row first so front panels overlap it, like the cart's draw order.
    for (var y = 0; y < gridRows; y++) {
      for (var x = 0; x < gridColumns; x++) {
        final pos = GridPos(x, y);
        final topLeft = cellTopLeft(pos);
        final panel = battle.panelAt(pos);
        // The panel's state, then the owner's frame over it.
        (panel.state == PanelState.normal
                ? switch (act) {
                    1 => sprites.panel(PanelState.normal),
                    2 => sprites.panel2,
                    _ => sprites.panel3,
                  }
                : sprites.panel(panel.state))
            .render(canvas, position: topLeft, size: panelSize);
        sprites
            .panelFrame(battle.ownerAt(pos))
            .render(canvas, position: topLeft, size: panelSize);
        if (panel.mine) {
          sprites
              .obstacle(ObstacleKind.mine)
              .render(
                canvas,
                position: cellCenter(pos),
                size: Vector2.all(32),
                anchor: Anchor.center,
                overridePaint: (panel.mineFreshTicks ~/ 3).isOdd
                    ? _freshMine
                    : _mine,
              );
        }
        if (battle.chargePad == pos) {
          // Placa de Recarga: a pulsing green ring on the panel.
          final center = Offset(
            topLeft.x + panelSize.x / 2,
            topLeft.y + panelSize.y / 2 - 6,
          );
          final pulse = _clock * 4 % 2 < 1;
          canvas
            ..drawOval(
              Rect.fromCenter(center: center, width: 30, height: 18),
              _pad
                ..style = PaintingStyle.fill
                ..color = Pico.green.withValues(alpha: pulse ? 0.35 : 0.2),
            )
            ..drawOval(
              Rect.fromCenter(center: center, width: 30, height: 18),
              _pad
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2
                ..color = Pico.green,
            );
          /*  ..drawCircle(
              center,
              10,
              _pad
                ..style = PaintingStyle.fill
                ..color = Pico.green.withValues(alpha: pulse ? 0.35 : 0.2),
            )
            ..drawCircle(
              center,
              10,
              _pad
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2
                ..color = Pico.green,
            );
            */
        }
        if (battle.runes.contains(pos)) {
          sprites.rune[_clock ~/ _runeFrameTime % sprites.rune.length].render(
            canvas,
            position: cellCenter(pos),
            size: Vector2.all(32),
            anchor: Anchor.center,
          );
        }
        if (targets.contains(pos)) {
          // 2 px in from the cell, the stroke kept inside that box.
          canvas.drawRect(cellRect(pos).deflate(2 + Stroke.focus / 2), _target);
        }
      }
    }
  }

  /// Seconds each rune frame stays on screen.
  static const _runeFrameTime = 0.25;

  /// Time since mount, for the rune blink.
  double _clock = 0;

  @override
  void update(double dt) {
    super.update(dt);
    _clock += dt;
  }
}
