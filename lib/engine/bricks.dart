import 'cursor.dart';
import 'element.dart';

/// Base solid brick. Sticky on top only; bounces off other faces. Holds the
/// per-side collision handlers the detector dispatches to.
class Brick extends Element {
  Brick(super.width, super.height);

  bool shouldPushFromSide(Cursor cursor, CollisionSide side) {
    return !cursor.isInteractingWithElement(this) &&
        cursor.getInteractingElement() != null &&
        cursor.interactionSide != side;
  }

  void pushUp(Cursor cursor, double x, double y) {
    cursor.setY(this.y + ((height + Cursor.size) * 0.5));
    cursor.updateInteractingElement(this, CollisionSide.top);
  }

  void pushDown(Cursor cursor, double x, double y) {
    cursor.setY(this.y - ((height + Cursor.size) * 0.5));
    cursor.updateInteractingElement(this, CollisionSide.bottom);
  }

  void pushLeft(Cursor cursor, double x, double y) {
    cursor.setX(this.x - ((width + Cursor.size) * 0.5));
    cursor.updateInteractingElement(this, CollisionSide.left);
  }

  void pushRight(Cursor cursor, double x, double y) {
    cursor.setX(this.x + ((width + Cursor.size) * 0.5));
    cursor.updateInteractingElement(this, CollisionSide.right);
  }

  void stickOnSide(Cursor cursor, double x, double y, CollisionSide side,
      double? collisionTime) {
    var stickLocationX = x;
    var stickLocationY = y;
    final interacting = cursor.getInteractingElement();
    if (interacting == null) {
      final parity = side.parity;
      if (side.isVertical) {
        stickLocationY = this.y + 0.5 * parity * (height + Cursor.size);
        if (collisionTime != null) {
          stickLocationX = cursor.getX() + cursor.getXVelocity() * collisionTime;
        }
      } else {
        stickLocationX = this.x + 0.5 * parity * (width + Cursor.size);
        cursor.setDirection(parity);
        if (collisionTime != null) {
          stickLocationY = cursor.getY() + cursor.getYVelocity() * collisionTime;
        }
      }
    }
    cursor.setX(stickLocationX);
    cursor.setY(stickLocationY);
    cursor.stickTo(this, side);
  }

  void onLeftCollision(Cursor cursor, double x, double y, double? collisionTime) {
    if (shouldPushFromSide(cursor, CollisionSide.left)) {
      pushLeft(cursor, x, y);
      return;
    }
    cursor.setX(2.0 * this.x - width - x - Cursor.size);
    cursor.setY(y);
    cursor.bounceHorizontally(this);
  }

  void onRightCollision(
      Cursor cursor, double x, double y, double? collisionTime) {
    if (shouldPushFromSide(cursor, CollisionSide.right)) {
      pushRight(cursor, x, y);
      return;
    }
    cursor.setX(2.0 * this.x + width - x + Cursor.size);
    cursor.setY(y);
    cursor.bounceHorizontally(this);
  }

  void onTopCollision(Cursor cursor, double x, double y, double? collisionTime) {
    if (shouldPushFromSide(cursor, CollisionSide.top)) {
      pushUp(cursor, x, y);
      return;
    }
    var stickLocationY = this.y + 0.5 * (height + Cursor.size);
    if (cursor.getInteractingElement() != null) {
      stickLocationY = y;
    }
    var stickLocationX = x;
    if (collisionTime != null) {
      stickLocationX = cursor.getX() + cursor.getXVelocity() * collisionTime;
    }
    cursor.setY(stickLocationY);
    cursor.setX(stickLocationX);
    cursor.stickTo(this, CollisionSide.top);
  }

  void onBottomCollision(
      Cursor cursor, double x, double y, double? collisionTime) {
    if (shouldPushFromSide(cursor, CollisionSide.bottom)) {
      pushDown(cursor, x, y);
      return;
    }
    cursor.setY(2.0 * this.y - height - y - Cursor.size);
    cursor.setX(x);
    cursor.bounceVertically(this);
  }

  bool isDeadlyOnSide(CollisionSide side) => false;
  bool isStickyOnSide(CollisionSide side) => side == CollisionSide.top;
}

/// Deadly on every side (base for Bullet, Gun, Thwomp, VerticalJumper, Skewer).
class BrickDeadly extends Brick {
  BrickDeadly(super.width, super.height);

  @override
  void onLeftCollision(
          Cursor cursor, double x, double y, double? collisionTime) =>
      cursor.die();
  @override
  void onRightCollision(
          Cursor cursor, double x, double y, double? collisionTime) =>
      cursor.die();
  @override
  void onTopCollision(
          Cursor cursor, double x, double y, double? collisionTime) =>
      cursor.die();
  @override
  void onBottomCollision(
          Cursor cursor, double x, double y, double? collisionTime) =>
      cursor.die();

  @override
  bool isDeadlyOnSide(CollisionSide side) => true;
  @override
  bool isStickyOnSide(CollisionSide side) => false;
}

/// Sticky on all sides — enables wall-climbing and ceiling-crawling.
class BrickSticky extends Brick {
  BrickSticky(super.width, super.height);

  @override
  void onLeftCollision(
      Cursor cursor, double x, double y, double? collisionTime) {
    if (!cursor.isInteractingWithElement(this) &&
        cursor.getInteractingElement() != null) {
      pushLeft(cursor, x, y);
      return;
    }
    cursor.setX(this.x - 0.5 * (width + Cursor.size));
    cursor.stickTo(this, CollisionSide.left);
    cursor.flipDirection();
  }

  @override
  void onRightCollision(
      Cursor cursor, double x, double y, double? collisionTime) {
    if (!cursor.isInteractingWithElement(this) &&
        cursor.getInteractingElement() != null) {
      pushRight(cursor, x, y);
      return;
    }
    cursor.setX(this.x + 0.5 * (width + Cursor.size));
    cursor.stickTo(this, CollisionSide.right);
    cursor.flipDirection();
  }

  @override
  void onBottomCollision(
      Cursor cursor, double x, double y, double? collisionTime) {
    if (!cursor.isInteractingWithElement(this) &&
        cursor.getInteractingElement() != null) {
      pushDown(cursor, x, y);
      return;
    }
    cursor.setY(this.y - 0.5 * (height + Cursor.size));
    cursor.stickTo(this, CollisionSide.bottom);
    cursor.setUpsideDown(true);
  }

  @override
  bool isStickyOnSide(CollisionSide side) => true;
}

/// Soft landings stick, fast landings bounce (75% damping).
class BrickBouncy extends Brick {
  BrickBouncy(super.width, super.height,
      {this.dampingFactor = 0.75, this.stickVelocity = -80.0});

  double dampingFactor;
  double stickVelocity;

  @override
  void onTopCollision(Cursor cursor, double x, double y, double? collisionTime) {
    if (shouldPushFromSide(cursor, CollisionSide.top)) {
      pushUp(cursor, x, y);
      return;
    }
    final relativeYVelocity = cursor.getYVelocityRelativeTo(this);
    if (relativeYVelocity >= stickVelocity) {
      stickOnSide(cursor, x, y, CollisionSide.top, collisionTime);
    } else {
      cursor.setY(2.0 * this.y + height - y + Cursor.size);
      cursor.bounceVertically(this, dampingFactor);
    }
  }
}

/// Always springs upward on a top landing; never sticks.
class BrickSpringy extends Brick {
  BrickSpringy(super.width, super.height, {this.springStrength = 350.0});

  double springStrength;

  @override
  void onTopCollision(Cursor cursor, double x, double y, double? collisionTime) {
    if (shouldPushFromSide(cursor, CollisionSide.top)) {
      pushUp(cursor, x, y);
      return;
    }
    cursor.setY(2.0 * this.y + height - y + Cursor.size);
    cursor.springVertically(this, springStrength);
  }

  @override
  bool isStickyOnSide(CollisionSide side) => false;
}
