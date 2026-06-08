import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

import '../core/game_space.dart';
import '../engine/bricks.dart';
import '../engine/cursor.dart';
import '../engine/elements.dart';
import '../engine/level.dart';
import 'palette.dart';

/// Draws a level entirely with solid-color shapes (the original's pre-shader
/// rendering). All drawing happens in game space (bottom-left origin, Y-up); a
/// single transform maps it to the canvas, and the camera offsets the world.
class LevelPainter extends CustomPainter {
  LevelPainter(this.level, this.repaintTick) : super(repaint: repaintTick);

  final Level level;
  final Listenable repaintTick;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = GameSpace.scaleFor(size);
    final viewW = GameSpace.width * scale;
    final viewH = GameSpace.height * scale;
    final letterboxX = (size.width - viewW) * 0.5;
    final letterboxY = (size.height - viewH) * 0.5;

    canvas.save();

    // Clip + fill the play area, then set up the game-space transform.
    final viewRect = Rect.fromLTWH(letterboxX, letterboxY, viewW, viewH);
    canvas.clipRect(viewRect);
    canvas.translate(letterboxX, letterboxY);
    canvas.scale(scale);
    // Flip to Y-up.
    canvas.translate(0, GameSpace.height);
    canvas.scale(1, -1);
    // Camera: place the focus point at the center of the play area.
    canvas.translate(GameSpace.width * 0.5 - level.camera.x,
        GameSpace.height * 0.5 - level.camera.y);

    // Background fills the whole level rectangle.
    final bg = Paint()..color = Palette.levelBackground;
    canvas.drawRect(
        Rect.fromLTWH(0, 0, level.width, level.height), bg);

    _drawBricks(canvas);
    _drawZones(canvas);
    _drawCannons(canvas);
    _drawPowerups(canvas);
    _drawMarkers(canvas);
    _drawCursor(canvas);

    canvas.restore();
  }

  Rect _centered(double x, double y, double w, double h) =>
      Rect.fromLTRB(x - w * 0.5, y - h * 0.5, x + w * 0.5, y + h * 0.5);

  void _drawBricks(Canvas canvas) {
    final paint = Paint();
    for (final brick in level.bricks) {
      if (brick is Gun) {
        paint.color = Palette.gunBody;
        canvas.drawRect(_centered(brick.x, brick.y, brick.width, brick.height),
            paint);
        _drawGunAim(canvas, brick);
        continue;
      }
      paint.color = _brickColor(brick);
      canvas.drawRect(
          _centered(brick.x, brick.y, brick.width, brick.height), paint);
    }
  }

  Color _brickColor(Brick brick) {
    if (brick is Bullet) return Palette.brickDeadly;
    if (brick is BrickDeadly) return Palette.brickDeadly;
    if (brick is BrickSticky) return Palette.brickSticky;
    if (brick is BrickBouncy) return Palette.brickBouncy;
    if (brick is BrickSpringy) return Palette.brickSpringy;
    return Palette.brick;
  }

  void _drawGunAim(Canvas canvas, Gun gun) {
    canvas.save();
    canvas.translate(gun.x, gun.y);
    canvas.rotate(_radians(gun.angleDegrees));
    final paint = Paint()..color = Palette.gunAim;
    // Anchored at the gun center (left-center of the indicator), 10 long x 3.
    canvas.drawRect(const Rect.fromLTRB(0, -1.5, 10, 1.5), paint);
    canvas.restore();
  }

  void _drawZones(Canvas canvas) {
    final paint = Paint()..color = Palette.water;
    for (final zone in level.zones) {
      if (zone is WaterZone) {
        canvas.drawRect(
            _centered(zone.x, zone.y, zone.width, zone.height), paint);
      }
    }
  }

  void _drawCannons(Canvas canvas) {
    final bodyPaint = Paint()..color = Palette.cannonBody;
    final barrelPaint = Paint()..color = Palette.cannonBarrel;
    final tipPaint = Paint()..color = Palette.cannonTip;
    for (final cannon in level.cannons) {
      canvas.drawRect(
          _centered(cannon.x, cannon.y, cannon.width, cannon.height),
          bodyPaint);
      canvas.save();
      canvas.translate(cannon.x, cannon.y);
      canvas.rotate(cannon.barrelAngleRadians);
      // Barrel 20 x 10 centered; tip 3 x 10 at the aiming (+X) end.
      canvas.drawRect(const Rect.fromLTRB(-10, -5, 10, 5), barrelPaint);
      canvas.drawRect(const Rect.fromLTRB(7, -5, 10, 5), tipPaint);
      canvas.restore();
    }
  }

  void _drawPowerups(Canvas canvas) {
    final paint = Paint()..color = Palette.wings;
    for (final p in level.powerups) {
      if (!p.available) continue;
      canvas.drawRect(_centered(p.x, p.y, p.width, p.height), paint);
    }
  }

  void _drawMarkers(Canvas canvas) {
    final bodyPaint = Paint()..color = Palette.markerBody;
    for (final marker in [level.startMarker, level.goalMarker]) {
      canvas.drawRect(
          _centered(marker.x, marker.y, marker.width, marker.height),
          bodyPaint);
      final circlePaint = Paint()
        ..color = marker.kind == MarkerKind.goal
            ? Palette.goalCircle
            : Palette.startCircle;
      canvas.drawCircle(Offset(marker.x, marker.y), 8.0, circlePaint);
    }
  }

  void _drawCursor(Canvas canvas) {
    final cursor = level.cursor;
    if (cursor.state == CursorState.dead) return;
    final color =
        cursor.wingsEnabled ? Palette.catWings : Palette.catNormal;
    final paint = Paint()
      ..color = color.withValues(alpha: cursor.opacity);

    const w = Cursor.size;
    final h = Cursor.size * cursor.renderScaleY;
    final Rect rect;
    if (cursor.upsideDownFactor > 0) {
      // Anchored bottom-center; grows up.
      final bottom = cursor.y - Cursor.size * 0.5;
      rect = Rect.fromLTRB(cursor.x - w * 0.5, bottom, cursor.x + w * 0.5,
          bottom + h);
    } else {
      // Anchored top-center; grows down.
      final top = cursor.y + Cursor.size * 0.5;
      rect = Rect.fromLTRB(cursor.x - w * 0.5, top - h, cursor.x + w * 0.5, top);
    }
    canvas.drawRect(rect, paint);
  }

  static double _radians(double degrees) => degrees * math.pi / 180.0;

  @override
  bool shouldRepaint(covariant LevelPainter oldDelegate) => false;
}
