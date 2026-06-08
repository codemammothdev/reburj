import 'dart:math' as math;

import '../core/game_space.dart';
import 'bricks.dart';
import 'cursor.dart';
import 'element.dart';
import 'movement.dart';

typedef PlaySound = void Function(String name);

double _shortestAngleDeltaDegrees(double from, double to) {
  var diff = (to - from) % 360.0;
  if (diff > 180.0) diff -= 360.0;
  if (diff < -180.0) diff += 360.0;
  return diff;
}

/// A cannon. Non-solid; engulfs the cat on overlap and (if it has an end angle)
/// oscillates its barrel between start and end so the player can time the shot.
class Cannon extends Element {
  Cannon(this.startAngleDegrees, this.endAngleDegrees, this.rotationDuration,
      this.playSound)
      : super(20.0, 20.0) {
    barrelAngleDegrees = startAngleDegrees;
  }

  final double startAngleDegrees;
  final double? endAngleDegrees;
  final double rotationDuration;
  final PlaySound playSound;

  double barrelAngleDegrees = 0.0;
  bool justFired = false;

  // Controller state.
  bool _oscillating = false;
  double _oscElapsed = 0.0;
  bool _reverting = false;
  double _revertElapsed = 0.0;
  double _revertFrom = 0.0;

  double get barrelAngleRadians => degreesToRadians(barrelAngleDegrees);

  void onCursorOverlap(Cursor cursor) {
    if (justFired) return;
    if (identical(cursor.getInteractingElement(), this)) return;
    playSound('enter_cannon.wav');
    cursor.becomeEngulfedBy(this);
    if (endAngleDegrees != null) {
      _oscillating = true;
      _oscElapsed = 0.0;
    }
  }

  /// Called by the cursor's fire(); reverts the barrel and blocks re-entry.
  void onFire() {
    _oscillating = false;
    _reverting = true;
    _revertElapsed = 0.0;
    _revertFrom = barrelAngleDegrees;
    justFired = true;
  }

  void update(double deltaTime) {
    if (_reverting) {
      _revertElapsed += deltaTime;
      const dur = 0.15;
      final p = (_revertElapsed / dur).clamp(0.0, 1.0);
      final eased = easeSineInOut(p);
      final delta = _shortestAngleDeltaDegrees(_revertFrom, startAngleDegrees);
      barrelAngleDegrees = _revertFrom + delta * eased;
      if (p >= 1.0) {
        _reverting = false;
        justFired = false;
        barrelAngleDegrees = startAngleDegrees;
      }
      return;
    }
    if (_oscillating && endAngleDegrees != null) {
      _oscElapsed += deltaTime;
      final cycle = 2.0 * rotationDuration;
      final phase = rotationDuration > 0.0 ? (_oscElapsed % cycle) : 0.0;
      final delta =
          _shortestAngleDeltaDegrees(startAngleDegrees, endAngleDegrees!);
      if (phase < rotationDuration) {
        final p = (phase / rotationDuration).clamp(0.0, 1.0);
        barrelAngleDegrees = startAngleDegrees + delta * easeSineInOut(p);
      } else {
        final p =
            ((phase - rotationDuration) / rotationDuration).clamp(0.0, 1.0);
        final b = startAngleDegrees + delta;
        barrelAngleDegrees = b - delta * easeSineInOut(p);
      }
    }
  }

  void reset() {
    _oscillating = false;
    _reverting = false;
    _oscElapsed = 0.0;
    justFired = false;
    barrelAngleDegrees = startAngleDegrees;
  }
}

typedef ShootCallback = void Function(
    double x, double y, double xVelocity, double yVelocity);

/// A fixed-angle gun that auto-fires bullets on a loop. Deadly to touch.
class Gun extends BrickDeadly {
  Gun(this.angleDegrees, this.bulletSpeed, this.startPause, this.endPause,
      this.onShoot)
      : super(10.0, 10.0) {
    final r = degreesToRadians(angleDegrees);
    bulletXVelocity = bulletSpeed * math.cos(r);
    bulletYVelocity = bulletSpeed * math.sin(r);
  }

  final double angleDegrees;
  final double bulletSpeed;
  final double startPause;
  final double endPause;
  final ShootCallback onShoot;

  late final double bulletXVelocity;
  late final double bulletYVelocity;

  // Loop: delay(startPause) -> shoot -> delay(endPause).
  double _elapsed = 0.0;
  bool _firedThisCycle = false;

  void update(double deltaTime) {
    final cycle = startPause + endPause;
    if (cycle <= 0.0) return;
    _elapsed += deltaTime;
    while (_elapsed >= cycle) {
      _elapsed -= cycle;
      _firedThisCycle = false;
    }
    if (!_firedThisCycle && _elapsed >= startPause) {
      _firedThisCycle = true;
      onShoot(x, y, bulletXVelocity, bulletYVelocity);
    }
  }

  void reset() {
    _elapsed = 0.0;
    _firedThisCycle = false;
  }
}

/// A deadly projectile that travels by its velocity each frame.
class Bullet extends BrickDeadly {
  Bullet(double xVelocity, double yVelocity) : super(10.0, 10.0) {
    vx = xVelocity;
    vy = yVelocity;
  }

  void update(double deltaTime) {
    x += vx * deltaTime;
    y += vy * deltaTime;
  }

  @override
  bool get hasMoveAction => true;
}

/// 40x40 deadly hazard that slams down and rises (motion via SegmentMover).
class Thwomp extends BrickDeadly {
  Thwomp() : super(40.0, 40.0);
}

/// 15x15 deadly hazard that bobs up and down (motion via SegmentMover).
class VerticalJumper extends BrickDeadly {
  VerticalJumper() : super(15.0, 15.0);
}

enum MarkerKind { start, goal }

/// Start/goal markers — non-solid. The goal sends the cat to the goal state.
class Marker extends Element {
  Marker(this.kind, double x, double y) : super(16.0, 16.0) {
    setLocation(x, y);
  }

  final MarkerKind kind;

  void onNonSolidOverlap(Cursor cursor) {
    if (kind == MarkerKind.goal) {
      cursor.reachGoal();
    }
  }
}

/// The wings power-up. First overlap enables wings and removes the pickup.
class PowerupWings extends Element {
  PowerupWings(double x, double y, this.playSound) : super(10.0, 10.0) {
    setLocation(x, y);
  }

  final PlaySound playSound;
  bool available = true;

  void onNonSolidOverlap(Cursor cursor) {
    if (!available) return;
    available = false;
    playSound('grow_wings.wav');
    cursor.setWingsEnabled(true);
  }

  void reset() => available = true;
}

/// A one-shot event trigger that latches until level reset.
class EventTrigger extends Element {
  EventTrigger(double x, double y, this.callback, {this.soundEffect})
      : super(10.0, 10.0) {
    setLocation(x, y);
  }

  final void Function() callback;
  final String? soundEffect;
  bool triggered = false;

  void onNonSolidOverlap(Cursor cursor, PlaySound playSound) {
    if (triggered) return;
    triggered = true;
    if (soundEffect != null) playSound(soundEffect!);
    callback();
  }

  void reset() => triggered = false;
}

/// A region that overrides gravity (and may apply quadratic drag).
class PhysicsZone extends Element implements PhysicsLike {
  PhysicsZone(super.width, super.height,
      {this.gravity = GameSpace.gravity,
      this.airFriction = 0.0,
      this.canSwim = false});

  double gravity;
  double airFriction;
  bool canSwim;

  @override
  bool isSwimmingAllowed() => canSwim;

  @override
  void processVelocity(Cursor cursor, double deltaTime) {
    final currentXVelocity = cursor.getXVelocity();
    final currentYVelocity = cursor.getYVelocity();

    final frictionXDirection = -cursor.direction;
    final squaredXVelocity = currentXVelocity * currentXVelocity;
    final frictionXAmount = frictionXDirection * airFriction * squaredXVelocity;
    cursor.setXVelocity(currentXVelocity + deltaTime * frictionXAmount);

    final addedYFromGravity = -gravity * deltaTime;
    final frictionYDirection = currentYVelocity < 0.0 ? 1.0 : -1.0;
    final squaredYVelocity = currentYVelocity * currentYVelocity;
    final frictionYAmount = frictionYDirection * airFriction * squaredYVelocity;
    cursor.setYVelocity(
        currentYVelocity + addedYFromGravity + deltaTime * frictionYAmount);
  }
}

/// Water — a floaty, swimmable physics zone (gravity 150, drag 0.01).
class WaterZone extends PhysicsZone {
  WaterZone(super.width, super.height)
      : super(gravity: 150.0, airFriction: 0.01, canSwim: true);
}
