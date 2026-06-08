import 'dart:math' as math;

import '../core/game_space.dart';
import 'element.dart';

typedef PlaySound = void Function(String name);

enum CursorState { falling, stuck, engulfed, dead, reachedGoal }

/// The player character (the "cursor" / cat). A 10x10 collision box whose
/// behavior is driven entirely by its [state]. All tuning constants and the
/// launch math are ported 1:1 from the original Cursor.nut.
class Cursor {
  Cursor(this.playSound);

  final PlaySound playSound;

  // --- Tuning constants (Cursor.nut) ---
  static const double size = 10.0;
  static const double maxSwimForwardVelocity = 135.0;
  static const double maxSwimUpwardVelocity = 450.0;
  static const double forwardSwimStrength = 40.0;
  static const double upwardSwimStrength = 200.0;
  static const double hopYVelocity = 30.0;
  static const double hopXVelocity = 60.0;
  static const double chargePower = 360.0;
  static const double jumpXVelocity = 135.0;
  static const double delayBeforeCharge = 0.2;
  static const double maxTimeBetweenHopsInRow = 0.3;
  static const int maxConsecutiveHopNumber = 10;

  // --- State ---
  double x = 0.0;
  double y = 0.0;
  final double width = size;
  final double height = size;

  double xVelocity = 0.0;
  double yVelocity = 0.0;

  CursorState state = CursorState.falling;
  double direction = 1.0; // +1 right, -1 left
  double upsideDownFactor = 1.0; // -1 when stuck to a ceiling

  double jumpCharge = 0.0;
  bool chargingJump = false;
  bool waitingToCharge = false;
  double chargeWaitTime = 0.0;
  int consecutiveHopNumber = 1;
  double timeSinceLandingHop = 0.0;
  double mostRecentDeltaTime = 0.0;

  Element? stuckToElement;
  Element? engulfedByElement;
  CollisionSide? interactionSide;
  bool wingsEnabled = false;

  // --- Cosmetic squash/stretch (faithful approximation, no effect on physics) ---
  double renderScaleY = 1.0;
  double _scaleVel = 0.0;
  double opacity = 1.0;

  // ----- helpers -----
  double getX() => x;
  double getY() => y;
  void setX(double v) => x = v;
  void setY(double v) => y = v;
  void setLocation(double nx, double ny) {
    x = nx;
    y = ny;
  }

  double getXVelocity() => xVelocity;
  double getYVelocity() => yVelocity;
  void setXVelocity(double v) => xVelocity = v;
  void setYVelocity(double v) => yVelocity = v;

  double getXVelocityInLevel() {
    if (stuckToElement != null) return stuckToElement!.vx;
    if (engulfedByElement != null) return engulfedByElement!.vx;
    return xVelocity;
  }

  double getYVelocityInLevel() {
    if (stuckToElement != null) return stuckToElement!.vy;
    if (engulfedByElement != null) return engulfedByElement!.vy;
    return yVelocity;
  }

  double getXVelocityRelativeTo(Element e) => getXVelocityInLevel() - e.vx;
  double getYVelocityRelativeTo(Element e) => getYVelocityInLevel() - e.vy;

  /// Cursor center in level space (always level coordinates in this port).
  void getLocationRelativeToLevel(List<double> out) {
    out[0] = x;
    out[1] = y;
  }

  void getUpdatedLevelLocation(double deltaTime, List<double> out) {
    out[0] = x + deltaTime * getXVelocityInLevel();
    out[1] = y + deltaTime * getYVelocityInLevel();
  }

  Element? getInteractingElement() => engulfedByElement ?? stuckToElement;

  bool isInteractingWithElement(Element e) =>
      identical(e, stuckToElement) || identical(e, engulfedByElement);

  bool isInContactWithInteractingElement() {
    final e = getInteractingElement();
    if (e == null) return false;
    return e.overlapsRect(x, y, width, height);
  }

  bool isMovingWithInteractingElement() {
    final e = getInteractingElement();
    return e != null && e.hasMoveAction;
  }

  bool canChangeDirection() => interactionSide?.isVertical ?? false;
  bool canJump() => state == CursorState.stuck;
  bool isChargingJump() => chargingJump;
  bool isDead() => state == CursorState.dead;
  bool hasReachedGoal() => state == CursorState.reachedGoal;
  bool areWingsEnabled() => wingsEnabled;
  CursorState getCursorState() => state;

  void flipDirection() => direction = -direction;
  void setDirection(double d) => direction = d;

  void setUpsideDown(bool upsideDown) {
    upsideDownFactor = upsideDown ? -1.0 : 1.0;
  }

  void setWingsEnabled(bool enabled) => wingsEnabled = enabled;

  void beginWaitingToCharge() {
    waitingToCharge = true;
    chargeWaitTime = 0.0;
  }

  void endWaitingToCharge() {
    waitingToCharge = false;
    chargeWaitTime = 0.0;
  }

  void setInteractionSide(CollisionSide? side) => interactionSide = side;
  CollisionSide? getInteractionSide() => interactionSide;

  // ----- lifecycle -----
  void resetVelocity() {
    direction = 1.0;
    upsideDownFactor = 1.0;
    xVelocity = 0.0;
    yVelocity = 0.0;
    state = CursorState.falling;
    setJumpCharge(0.0);
    chargingJump = false;
    waitingToCharge = false;
    chargeWaitTime = 0.0;
    consecutiveHopNumber = 1;
    timeSinceLandingHop = 0.0;
    stuckToElement = null;
    engulfedByElement = null;
    opacity = 1.0;
    renderScaleY = 1.0;
    _scaleVel = 0.0;
    setWingsEnabled(false);
    interactionSide = null;
  }

  void die() {
    playSound('burn.wav');
    state = CursorState.dead;
  }

  void reachGoal() {
    playSound('goal.wav');
    state = CursorState.reachedGoal;
  }

  // ----- per-frame -----
  void applyGravity(double deltaTime, PhysicsLike? physicsZone) {
    mostRecentDeltaTime = deltaTime;
    if (waitingToCharge) {
      chargeWaitTime += deltaTime;
    }
    _updateSquash(deltaTime);

    switch (state) {
      case CursorState.falling:
        if (physicsZone != null) {
          physicsZone.processVelocity(this, deltaTime);
        } else {
          yVelocity = yVelocity - deltaTime * GameSpace.gravity;
        }
        break;
      case CursorState.stuck:
        yVelocity = 0.0;
        if (chargeWaitTime >= delayBeforeCharge) {
          startCharging();
        }
        if (consecutiveHopNumber > 1) {
          timeSinceLandingHop += deltaTime;
          if (timeSinceLandingHop > maxTimeBetweenHopsInRow) {
            consecutiveHopNumber = 1;
          }
        }
        if (chargingJump) {
          final updated = jumpCharge + 2.4 * deltaTime;
          setJumpCharge(math.min(updated, 1.0));
        }
        break;
      case CursorState.engulfed:
        xVelocity = 0.0;
        yVelocity = 0.0;
        x = engulfedByElement!.x;
        y = engulfedByElement!.y;
        break;
      case CursorState.dead:
      case CursorState.reachedGoal:
        break;
    }
  }

  // ----- charging -----
  void startCharging() {
    playSound('charge.wav');
    setJumpCharge(0.0);
    chargingJump = true;
    endWaitingToCharge();
  }

  void setJumpCharge(double charge) {
    // Cosmetic: squashes vertically as charge builds (0.75..1.0).
    const minScaleY = 0.75;
    renderScaleY = (1.0 - charge) * (1.0 - minScaleY) + minScaleY;
    _scaleVel = 0.0;
    jumpCharge = charge;
  }

  // ----- launch -----
  void _propelSelf(Element? platform) {
    final pvx = platform?.vx ?? 0.0;
    final pvy = platform?.vy ?? 0.0;

    timeSinceLandingHop = 0.0;

    final hopMultiplier = (consecutiveHopNumber.toDouble() * 0.3) + 0.7;
    final hopYMultiplier = (hopMultiplier + 3.0) * 0.25;
    final jumpVelocityY = hopYVelocity * hopYMultiplier + jumpCharge * chargePower;
    yVelocity = upsideDownFactor * jumpVelocityY + pvy;

    double jumpVelocityX = hopXVelocity * direction * hopMultiplier;
    if (jumpCharge > 0.0) {
      jumpVelocityX = jumpXVelocity * direction;
    }
    xVelocity = jumpVelocityX + pvx;

    state = CursorState.falling;
    setJumpCharge(0.0);
    chargingJump = false;
    stuckToElement = null;
    interactionSide = null;
    setUpsideDown(false);

    // Cosmetic stretch on jump.
    renderScaleY = 1.35;
    _scaleVel = 0.0;
  }

  void jump() {
    playSound('jump.wav');
    _propelSelf(stuckToElement);
  }

  void hopInDirection(double dir) {
    if (canChangeDirection()) {
      playSound('thtyww.wav');
      setDirection(dir);
    } else {
      hop();
    }
  }

  void hop() {
    playSound('open_level.wav');
    _propelSelf(stuckToElement);
    if (consecutiveHopNumber < maxConsecutiveHopNumber) {
      consecutiveHopNumber++;
    }
  }

  // ----- cannon -----
  void becomeEngulfedBy(Element cannon) {
    xVelocity = 0.0;
    yVelocity = 0.0;
    x = cannon.x;
    y = cannon.y;
    opacity = 0.5;
    engulfedByElement = cannon;
    state = CursorState.engulfed;
    interactionSide = null;
  }

  /// Fire from the engulfing cannon. [barrelAngleRadians] is the live barrel
  /// angle; [onFired] reverts the cannon. Returns nothing.
  void fire(double barrelAngleRadians, double cannonVx, double cannonVy,
      void Function() onFired) {
    playSound('cannon_shoot.wav');
    const cannonPower = 600.0;
    xVelocity = math.cos(barrelAngleRadians) * cannonPower + cannonVx;
    yVelocity = math.sin(barrelAngleRadians) * cannonPower + cannonVy;

    final standardized = barrelAngleRadians % (math.pi * 2.0);
    final shotRight =
        standardized < math.pi * 0.5 && standardized > -math.pi * 0.5;
    final shotLeft =
        standardized > math.pi * 0.5 || standardized < -math.pi * 0.5;
    if (shotRight) {
      direction = 1.0;
    } else if (shotLeft) {
      direction = -1.0;
    } else {
      if (cannonVx > 0.0) {
        direction = 1.0;
      } else if (cannonVx < 0.0) {
        direction = -1.0;
      }
    }

    onFired();
    engulfedByElement = null;
    opacity = 1.0;
    state = CursorState.falling;
  }

  // ----- air actions -----
  void flap() {
    playSound('flap.wav');
    yVelocity = yVelocity + 180.0;
    renderScaleY = 1.25;
    _scaleVel = 0.0;
  }

  void swim() {
    final yAmount =
        math.min(yVelocity + upwardSwimStrength, maxSwimUpwardVelocity);
    yVelocity = yAmount;
    final xAmount = math.min(
        xVelocity.abs() + forwardSwimStrength, maxSwimForwardVelocity);
    xVelocity = direction * xAmount;
  }

  // ----- bounce / spring -----
  void bounceHorizontally(Element element) {
    playSound('bump.wav');
    xVelocity = -xVelocity + element.vx;
    yVelocity = yVelocity + element.vy;
    flipDirection();
    renderScaleY = 0.7;
    _scaleVel = 0.0;
  }

  void bounceVertically(Element element, [double dampingFactor = 1.0]) {
    playSound('bump.wav');
    yVelocity = -(yVelocity * dampingFactor) + element.vy;
    xVelocity = xVelocity + element.vx;
    renderScaleY = 0.7;
    _scaleVel = 0.0;
  }

  void springVertically(Element element, double addedVelocity) {
    playSound('bump.wav');
    yVelocity = -yVelocity + element.vy + addedVelocity;
    xVelocity = xVelocity + element.vx;
    renderScaleY = 1.4;
    _scaleVel = 0.0;
  }

  // ----- sticking -----
  void stickTo(Element element, CollisionSide side) {
    playSound('land.wav');
    final impact =
        side.isHorizontal ? xVelocity.abs() : yVelocity.abs();
    xVelocity = 0.0;
    yVelocity = 0.0;
    state = CursorState.stuck;
    stuckToElement = element;
    setInteractionSide(side);
    // Cosmetic squash on landing, proportional to impact.
    renderScaleY = (1.0 - (impact * 0.0015)).clamp(0.45, 1.0);
    _scaleVel = 0.0;
  }

  /// Re-resolve the interacting element after a push (matches
  /// Cursor.updateInteractingElement).
  void updateInteractingElement(Element newElement, CollisionSide side) {
    if (side != interactionSide && !isInContactWithInteractingElement()) {
      xVelocity = getXVelocityInLevel();
      yVelocity = getYVelocityInLevel();
      stuckToElement = null;
      engulfedByElement = null;
      state = CursorState.falling;
      setInteractionSide(null);
    }
    if (side == CollisionSide.left) {
      direction = -1.0;
    } else if (side == CollisionSide.right) {
      direction = 1.0;
    }
  }

  // ----- cosmetic -----
  void _updateSquash(double dt) {
    if (state == CursorState.stuck && chargingJump) {
      return; // charge drives the scale directly
    }
    // Damped spring back toward neutral 1.0.
    const stiffness = 220.0;
    const damping = 18.0;
    final force = (1.0 - renderScaleY) * stiffness - _scaleVel * damping;
    _scaleVel += force * dt;
    renderScaleY += _scaleVel * dt;
  }
}

/// Minimal interface a physics/water zone exposes to the cursor.
abstract class PhysicsLike {
  void processVelocity(Cursor cursor, double deltaTime);
  bool isSwimmingAllowed();
}
