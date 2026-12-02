import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart' show Vector2;

import '../../domain/battle/battle_state.dart' show ObstacleKind;
import '../../domain/element.dart';
import '../../ui/theme.dart';
import 'shield_link_layer.dart';

/// How a summoned obstacle comes into the battle, [p] (0 to 1) into its
/// entrance: the Barricada falls in and lands heavy, the Drones fly down
/// and switch on, the Bobina Tesla rises out of its panel, the Holograma
/// is drawn in line by line, the Escudo Refletor opens sideways.
///
/// Shared by the battle's fighters and the card showcase. Distances are
/// in art pixels; the body is drawn in battle pixels (2 per art pixel).
class SummonEntrance {
  const SummonEntrance({
    this.dx = 0,
    this.dy = 0,
    this.scaleX = 1,
    this.scaleY = 1,
    this.sink = 0,
    this.reveal = 1,
    this.flash = false,
  });

  /// Offset of the whole body, in art pixels.
  final double dx;
  final double dy;

  /// Scale of the body around the middle of its feet.
  final double scaleX;
  final double scaleY;

  /// Share of the body still under its feet line (hidden).
  final double sink;

  /// Share of the body shown, from its feet up.
  final double reveal;

  /// Drawn all white: switching on.
  final bool flash;

  static const none = SummonEntrance();

  /// Share of the entrance spent falling or flying in, before the landing.
  static const _arrive = 0.6;

  static SummonEntrance of(ObstacleKind kind, double p) {
    final f = min(1.0, p / _arrive);
    final landing = p >= _arrive && p < _arrive + 0.15;
    return switch (kind) {
      // Falls faster and faster, then squashes on the panel.
      ObstacleKind.barricade || ObstacleKind.rock => SummonEntrance(
        dy: -(1 - f) * (1 - f) * 30,
        scaleX: landing ? 1.15 : 1,
        scaleY: landing ? 0.85 : 1,
      ),
      // Flies down, then lights up.
      ObstacleKind.turret => SummonEntrance(dy: -(1 - f) * 24, flash: landing),
      // Floats down, swaying.
      ObstacleKind.medic => SummonEntrance(
        dy: -(1 - f) * 24,
        dx: sin(p * 14) * 3 * (1 - f),
      ),
      ObstacleKind.tesla => SummonEntrance(sink: 1 - f),
      // Built line by line from the feet up, with a glitch before it holds.
      ObstacleKind.decoy => SummonEntrance(
        reveal: f,
        dx: p > 0.75 && p < 0.88 ? 2 : 0,
      ),
      ObstacleKind.reflector => SummonEntrance(scaleX: max(0.05, f)),
      _ => none,
    };
  }

  static final _puff = Paint();
  static final _streak = Paint()
    ..color = Pico.white
    ..strokeWidth = 2;

  /// What goes with the entrance around a body of [width] x [height]
  /// battle pixels, its top-left on the origin: dust on landing, smoke
  /// over a flying drone, sparks on switching on, the coil's first
  /// bolts, the drone's green cross, the reflector's glint.
  static void drawFx(
    Canvas canvas,
    ObstacleKind kind,
    double p,
    double width,
    double height,
    Random shape, {
    Element element = Element.elec,
  }) {
    final after = (p - _arrive) / (1 - _arrive);
    void square(double x, double y, double size, Color color, double alpha) {
      if (alpha <= 0) return;
      _puff.color = color.withValues(alpha: alpha.clamp(0, 1));
      final s = (size / 2).roundToDouble() * 2;
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset(
            (x / 2).roundToDouble() * 2,
            (y / 2).roundToDouble() * 2,
          ),
          width: s,
          height: s,
        ),
        _puff,
      );
    }

    switch (kind) {
      case ObstacleKind.barricade || ObstacleKind.rock:
        // Dust out of both sides of the landing.
        if (after < 0) return;
        for (final side in const [-1, 1]) {
          for (var i = 0; i < 2; i++) {
            square(
              width / 2 + side * (width * 0.35 + 18 * after + i * 6),
              height - 4 - 8 * after - i * 4,
              6 + 4 * after,
              Pico.lightGray,
              1 - after,
            );
          }
        }
      case ObstacleKind.turret || ObstacleKind.medic:
        if (after < 0) {
          // Thrust under it on the way down.
          for (var i = 0; i < 3; i++) {
            square(
              width / 2 + shape.nextInt(5) * 2 - 4,
              height + 2 + i * 4,
              6 - i * 1.5,
              Pico.lightGray,
              0.7 - i * 0.2,
            );
          }
          return;
        }
        if (kind == ObstacleKind.medic) {
          // A green cross over it, rising and fading.
          final y = -4 - 10 * after;
          final alpha = 1 - after;
          square(width / 2, y, 4, Pico.green, alpha);
          for (final d in const [-4.0, 4.0]) {
            square(width / 2 + d, y, 4, Pico.green, alpha);
            square(width / 2, y + d, 4, Pico.green, alpha);
          }
        } else if (after < 0.5) {
          // Sparks as it switches on, in the color of its shots.
          final color = element == Element.fire ? Pico.orange : Pico.yellow;
          for (var i = 0; i < 4; i++) {
            square(
              width / 2 + (shape.nextDouble() - 0.5) * width,
              height * 0.4 + (shape.nextDouble() - 0.5) * height * 0.6,
              4,
              color,
              1 - after * 2,
            );
          }
        }
      case ObstacleKind.tesla:
        // Its first bolts between the tips once it is up.
        if (p < 0.5) return;
        ShieldLinkLayer.drawBolt(
          canvas,
          Vector2(width * 0.2, height * 0.2),
          Vector2(width * 0.8, height * 0.2),
          shape,
        );
        if (p > 0.75) {
          ShieldLinkLayer.drawBolt(
            canvas,
            Vector2(width / 2, height * 0.1),
            Vector2(width / 2 + (shape.nextBool() ? 10 : -10), -6),
            shape,
          );
        }
      case ObstacleKind.reflector:
        // A glint sweeping across once it is open.
        if (after < 0 || after >= 1) return;
        _streak.color = Pico.white.withValues(alpha: 1 - after);
        final x = width * after;
        canvas.drawLine(Offset(x, 4), Offset(x - 6, height - 4), _streak);
      default:
    }
  }
}
