import 'movement.dart';

/// The four contact sides used by the collision detector.
enum CollisionSide { top, bottom, left, right }

extension CollisionSideHelpers on CollisionSide {
  bool get isVertical =>
      this == CollisionSide.top || this == CollisionSide.bottom;
  bool get isHorizontal =>
      this == CollisionSide.left || this == CollisionSide.right;

  /// -1 for LEFT/BOTTOM, +1 otherwise (matches Element.getParityOfSide).
  double get parity =>
      (this == CollisionSide.left || this == CollisionSide.bottom)
          ? -1.0
          : 1.0;

  CollisionSide get opposite {
    switch (this) {
      case CollisionSide.top:
        return CollisionSide.bottom;
      case CollisionSide.bottom:
        return CollisionSide.top;
      case CollisionSide.left:
        return CollisionSide.right;
      case CollisionSide.right:
        return CollisionSide.left;
    }
  }
}

bool sidesOppose(CollisionSide? a, CollisionSide? b) {
  if (a == null || b == null) return false;
  return a.opposite == b;
}

bool sidesAreOrthogonal(CollisionSide? a, CollisionSide? b) {
  if (a == null || b == null) return false;
  if (a.isVertical) return b.isHorizontal;
  if (a.isHorizontal) return b.isVertical;
  return false;
}

/// A predicted axis-aligned position after some delta — the moral equivalent of
/// the engine's `getUpdatedTransform(dt)`, which linearly extrapolates an
/// element by its current velocity.
class PredictedTransform {
  PredictedTransform(this.x, this.y);
  final double x;
  final double y;
}

/// Base class for every placed game object. Positions are **centers** in game
/// space (bottom-left origin, Y-up). The cursor is a separate type.
abstract class Element {
  Element(this.width, this.height);

  /// Center coordinates in level/game space.
  double x = 0.0;
  double y = 0.0;
  double width;
  double height;

  /// Per-frame velocity. For moving elements this is set by an [ElementMover]
  /// from the frame-to-frame position delta (so platforms impart momentum).
  double vx = 0.0;
  double vy = 0.0;

  /// Set when this element follows an [ElementMover] (a moving/circling brick or
  /// a thwomp/jumper/skewer). Static geometry leaves this null.
  ElementMover? mover;
  bool get hasMoveAction => mover != null;

  void setLocation(double nx, double ny) {
    x = nx;
    y = ny;
  }

  /// Where this element will be after [deltaTime], extrapolated by velocity.
  PredictedTransform getUpdatedTransform(double deltaTime) =>
      PredictedTransform(x + vx * deltaTime, y + vy * deltaTime);

  bool overlaps(Element other) {
    return (other.x + other.width * 0.5 > x - width * 0.5) &&
        (other.x - other.width * 0.5 < x + width * 0.5) &&
        (other.y + other.height * 0.5 > y - height * 0.5) &&
        (other.y - other.height * 0.5 < y + height * 0.5);
  }

  bool overlapsRect(double cx, double cy, double w, double h) {
    return (cx + w * 0.5 > x - width * 0.5) &&
        (cx - w * 0.5 < x + width * 0.5) &&
        (cy + h * 0.5 > y - height * 0.5) &&
        (cy - h * 0.5 < y + height * 0.5);
  }
}
