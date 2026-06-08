import 'dart:math' as math;
import 'dart:ui' show Offset;

import '../core/game_space.dart';
import 'bricks.dart';
import 'camera.dart';
import 'collision_detector.dart';
import 'cursor.dart';
import 'element.dart';
import 'elements.dart';
import 'movement.dart';

/// The brick variants selectable through the authoring API's `brickClass` arg.
enum BrickKind { normal, deadly, sticky, bouncy, springy }

/// Base class every level extends. Subclasses call [Level] with their
/// dimensions + start/goal, then issue the imperative `add*` calls (the
/// original's id-less authoring API). The class also runs the per-frame
/// simulation and input dispatch.
abstract class Level {
  Level(this.width, this.height, this.startLocation, this.goalLocation) {
    cursor = Cursor((n) => sfx(n));
    startMarker = Marker(MarkerKind.start, startLocation.dx, startLocation.dy);
    goalMarker = Marker(MarkerKind.goal, goalLocation.dx, goalLocation.dy);
    nonSolid.add(startMarker);
    nonSolid.add(goalMarker);
    camera = Camera(width, height);
    collisionDetector = LevelCollisionDetector(
        cursor, bricks, zones, nonSolid, _dispatchNonSolid);
  }

  final double width;
  final double height;
  final Offset startLocation;
  final Offset goalLocation;

  /// Display name; overridden by each level.
  String get name;

  /// Injected by the runtime before play; defaults to a no-op (e.g. for tests).
  void Function(String name) sfx = (_) {};

  /// Invoked when the cat reaches the goal.
  void Function()? onLevelEnded;

  late final Cursor cursor;
  late final Camera camera;
  late final LevelCollisionDetector collisionDetector;
  late final Marker startMarker;
  late final Marker goalMarker;

  final List<Brick> bricks = [];
  final List<PhysicsZone> zones = [];
  final List<Element> nonSolid = [];
  final List<ElementMover> movers = [];
  final List<Cannon> cannons = [];
  final List<Gun> guns = [];
  final List<Bullet> bullets = [];
  final List<PowerupWings> powerups = [];
  final List<EventTrigger> triggers = [];

  bool paused = false;
  bool playing = false;

  // ---------------------------------------------------------------------------
  // Authoring API (id-less; matches the original level files)
  // ---------------------------------------------------------------------------

  Brick _makeBrick(BrickKind kind, double w, double h) {
    switch (kind) {
      case BrickKind.normal:
        return Brick(w, h);
      case BrickKind.deadly:
        return BrickDeadly(w, h);
      case BrickKind.sticky:
        return BrickSticky(w, h);
      case BrickKind.bouncy:
        return BrickBouncy(w, h);
      case BrickKind.springy:
        return BrickSpringy(w, h);
    }
  }

  Brick addBrick(double width, double height, double x, double y,
      [BrickKind kind = BrickKind.normal]) {
    final brick = _makeBrick(kind, width, height);
    brick.setLocation(x, y);
    bricks.add(brick);
    return brick;
  }

  Brick addBrickWithCorners(
      double leftX, double bottomY, double rightX, double topY,
      [BrickKind kind = BrickKind.normal]) {
    final w = rightX - leftX;
    final h = topY - bottomY;
    return addBrick(w, h, (rightX + leftX) * 0.5, (bottomY + topY) * 0.5, kind);
  }

  Brick addBouncyBrick(double width, double height, double x, double y,
      {double dampingFactor = 0.75, double stickVelocity = -80.0}) {
    final brick = BrickBouncy(width, height,
        dampingFactor: dampingFactor, stickVelocity: stickVelocity);
    brick.setLocation(x, y);
    bricks.add(brick);
    return brick;
  }

  Brick addSpringyBrick(double width, double height, double x, double y,
      {double springStrength = 350.0}) {
    final brick = BrickSpringy(width, height, springStrength: springStrength);
    brick.setLocation(x, y);
    bricks.add(brick);
    return brick;
  }

  Brick addMovingBrick(double width, double height, double x, double y,
      MovementDescriptor descriptor,
      [BrickKind kind = BrickKind.normal]) {
    final brick = _makeBrick(kind, width, height);
    brick.setLocation(x, y);
    bricks.add(brick);
    movers.add(SegmentMover.linear(brick, descriptor));
    return brick;
  }

  /// Attach a back-and-forth movement to an already-placed element (a brick or
  /// a cannon). Mirrors the original's `addMoveAction(element, descriptor)`.
  void addMoveAction(Element element, MovementDescriptor descriptor) {
    movers.add(SegmentMover.linear(element, descriptor));
  }

  Brick addCirclingBrick(double width, double height, double centerX,
      double centerY, CircularMovementDescriptor descriptor,
      [BrickKind kind = BrickKind.deadly]) {
    final startRad = degreesToRadians(descriptor.startAngleDegrees);
    final brick = _makeBrick(kind, width, height);
    brick.setLocation(centerX + descriptor.radius * math.cos(startRad),
        centerY + descriptor.radius * math.sin(startRad));
    bricks.add(brick);
    movers.add(CircularMover(brick, centerX, centerY, descriptor.radius,
        descriptor.revolutionDuration, startRad, descriptor.clockwise));
    return brick;
  }

  Cannon addCannon(double x, double y, double startAngle,
      [double? endAngle, double duration = 2.0]) {
    final cannon = Cannon(startAngle, endAngle, duration, (n) => sfx(n));
    cannon.setLocation(x, y);
    cannons.add(cannon);
    nonSolid.add(cannon);
    return cannon;
  }

  Gun addGun(double x, double y, double angle,
      [double bulletSpeed = 524.0,
      double startPause = 1.0,
      double endPause = 1.0]) {
    final gun = Gun(angle, bulletSpeed, startPause, endPause, shoot);
    gun.setLocation(x, y);
    guns.add(gun);
    bricks.add(gun);
    return gun;
  }

  void addThwomp(double x, double y, double startPause, double endPause,
      [double height = 120.0]) {
    final thwomp = Thwomp();
    thwomp.setLocation(x, y + height);
    bricks.add(thwomp);
    movers.add(SegmentMover.thwomp(thwomp, startPause, endPause, y, height));
  }

  void addVerticalJumper(double x, double y, double startPause, double endPause,
      [double height = 140.0, double legDuration = 0.35]) {
    final jumper = VerticalJumper();
    jumper.setLocation(x, y);
    bricks.add(jumper);
    movers.add(
        SegmentMover.jumper(jumper, startPause, endPause, height, legDuration));
  }

  void addSkewer(double width, double height, double x, double y,
      double xMotion, double yMotion,
      [double startPause = 1.0, double endPause = 1.0]) {
    const fudge = 5.0;
    final initialX = x - xMotion * (width + fudge);
    final initialY = y - yMotion * (height + fudge);
    final skewer = BrickDeadly(width, height);
    skewer.setLocation(initialX, initialY);
    bricks.add(skewer);
    movers.add(SegmentMover.skewer(skewer, x, y, startPause, endPause));
  }

  PowerupWings addWingsPowerup(double x, double y) {
    final p = PowerupWings(x, y, (n) => sfx(n));
    powerups.add(p);
    nonSolid.add(p);
    return p;
  }

  WaterZone addWater(double width, double height, double x, double y) {
    final w = WaterZone(width, height);
    w.setLocation(x, y);
    zones.add(w);
    return w;
  }

  EventTrigger addEventTrigger(double x, double y, void Function() callback) {
    final t = EventTrigger(x, y, callback);
    triggers.add(t);
    nonSolid.add(t);
    return t;
  }

  // ---------------------------------------------------------------------------
  // Runtime
  // ---------------------------------------------------------------------------

  void build() {
    respawnCursor();
    camera.snapTo(startMarker.x, startMarker.y);
    for (final gun in guns) {
      gun.reset();
    }
    playing = true;
  }

  void respawnCursor() {
    cursor.setLocation(startMarker.x, startMarker.y);
    cursor.resetVelocity();
  }

  void reset() {
    for (final m in movers) {
      m.reset();
    }
    for (final c in cannons) {
      c.reset();
    }
    for (final g in guns) {
      g.reset();
    }
    for (final t in triggers) {
      t.reset();
    }
    for (final p in powerups) {
      p.reset();
    }
    for (final b in bullets) {
      bricks.remove(b);
    }
    bullets.clear();
    respawnCursor();
  }

  void shoot(double x, double y, double xVelocity, double yVelocity) {
    sfx('cannon_shoot.wav');
    final bullet = Bullet(xVelocity, yVelocity);
    bullet.setLocation(x, y);
    bullets.add(bullet);
    bricks.add(bullet);
  }

  void _dispatchNonSolid(dynamic element, Cursor cursor) {
    if (element is Marker) {
      element.onNonSolidOverlap(cursor);
    } else if (element is Cannon) {
      element.onCursorOverlap(cursor);
    } else if (element is PowerupWings) {
      element.onNonSolidOverlap(cursor);
    } else if (element is EventTrigger) {
      element.onNonSolidOverlap(cursor, (n) => sfx(n));
    }
  }

  void _updateBullets(double deltaTime) {
    final destroyed = <Bullet>[];
    for (final bullet in bullets) {
      bullet.update(deltaTime);
      if (!_levelOverlaps(bullet.x, bullet.y, bullet.width, bullet.height)) {
        destroyed.add(bullet);
        continue;
      }
      if (_bulletCollidesWithBricks(bullet)) {
        destroyed.add(bullet);
      }
    }
    for (final bullet in destroyed) {
      bullets.remove(bullet);
      bricks.remove(bullet);
    }
  }

  bool _bulletCollidesWithBricks(Bullet bullet) {
    for (final brick in bricks) {
      if (brick is! Bullet && brick is! Gun && bullet.overlaps(brick)) {
        return true;
      }
    }
    return false;
  }

  void update(double deltaTime) {
    if (paused) return;

    for (final m in movers) {
      m.update(deltaTime);
    }
    for (final c in cannons) {
      c.update(deltaTime);
    }
    for (final g in guns) {
      g.update(deltaTime);
    }

    // A cat stuck to a moving platform rides along with it.
    final stuck = cursor.stuckToElement;
    if (stuck != null && stuck.hasMoveAction) {
      cursor.x += stuck.vx * deltaTime;
      cursor.y += stuck.vy * deltaTime;
    }

    _updateBullets(deltaTime);

    collisionDetector.update(deltaTime);
    if (cursor.isDead()) return;

    if (_isCursorOutOfBounds()) {
      cursor.die();
      return;
    }
    if (cursor.hasReachedGoal()) {
      playing = false;
      onLevelEnded?.call();
      return;
    }

    _updateCamera(deltaTime);
  }

  /// Run one simulation step if the frame is within the guard (the original
  /// drops frames over 0.25 s entirely), then respawn on death.
  void step(double rawDelta) {
    if (rawDelta <= 0.0 || rawDelta > GameSpace.maxFrameDelta) return;
    update(rawDelta);
    if (cursor.isDead()) {
      reset();
    }
  }

  void _updateCamera(double deltaTime) {
    camera.update(deltaTime, cursor.x, cursor.y);
  }

  bool _levelOverlaps(double cx, double cy, double w, double h) {
    return (cx + w * 0.5 > 0.0) &&
        (cx - w * 0.5 < width) &&
        (cy + h * 0.5 > 0.0) &&
        (cy - h * 0.5 < height);
  }

  bool _isCursorOutOfBounds() =>
      !_levelOverlaps(cursor.x, cursor.y, cursor.width, cursor.height);

  // ---------------------------------------------------------------------------
  // Input (game-space coordinates)
  // ---------------------------------------------------------------------------

  Offset _touchDownPoint = Offset.zero;

  void onTouchDown(double x, double y) {
    if (paused) return;
    _touchDownPoint = Offset(x, y);
    switch (cursor.getCursorState()) {
      case CursorState.stuck:
        cursor.beginWaitingToCharge();
        break;
      case CursorState.falling:
        cursor.beginWaitingToCharge();
        final zone = collisionDetector.getTopCollidingZone();
        if (cursor.areWingsEnabled()) {
          cursor.flap();
        } else if (zone != null && (zone as PhysicsZone).isSwimmingAllowed()) {
          cursor.swim();
        }
        break;
      case CursorState.engulfed:
        final cannon = cursor.engulfedByElement;
        if (cannon is Cannon) {
          cursor.fire(cannon.barrelAngleRadians, cannon.vx, cannon.vy,
              cannon.onFire);
        }
        break;
      case CursorState.dead:
      case CursorState.reachedGoal:
        break;
    }
  }

  void onTouchUp(double x, double y) {
    if (paused) return;
    final xDifference = x - _touchDownPoint.dx;
    if (cursor.canJump()) {
      if (cursor.isChargingJump()) {
        cursor.jump();
      } else if (xDifference > GameSpace.swipeDistance) {
        cursor.hopInDirection(1.0);
      } else if (xDifference < -GameSpace.swipeDistance) {
        cursor.hopInDirection(-1.0);
      } else {
        cursor.hop();
      }
    }
    cursor.endWaitingToCharge();
  }
}
