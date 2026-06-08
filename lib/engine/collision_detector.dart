import 'bricks.dart';
import 'cursor.dart';
import 'element.dart';

/// Continuous swept-AABB collision resolver. A faithful port of
/// LevelCollisionDetector.nut: per-frame collision times against every brick,
/// side detection from swept motion, single / multi-brick resolution with the
/// crush (opposing pair) and push rules, plus non-solid overlap dispatch.
class LevelCollisionDetector {
  LevelCollisionDetector(this.cursor, this.bricks, this.zones, this.nonSolid,
      this.dispatchNonSolid);

  Cursor cursor;
  final List<Brick> bricks;
  final List<dynamic> zones; // PhysicsZone (also PhysicsLike + Element)
  final List<dynamic> nonSolid; // non-solid elements
  final void Function(dynamic element, Cursor cursor) dispatchNonSolid;

  static const double width = Cursor.size;

  void update(double deltaTime) {
    final physicsZone = getTopCollidingZone();
    cursor.applyGravity(deltaTime, physicsZone);

    final collisionTimes = _brickCollisionTimes(deltaTime);
    final collidingBricks = <Brick>[];
    final nonNullCollisionTimes = <double>[];
    for (var i = 0; i < bricks.length; i++) {
      if (collisionTimes[i] != null) {
        collidingBricks.add(bricks[i]);
        nonNullCollisionTimes.add(collisionTimes[i]!);
      }
    }

    final count = collidingBricks.length;
    final updatedX = cursor.getX() + cursor.getXVelocity() * deltaTime;
    final updatedY = cursor.getY() + cursor.getYVelocity() * deltaTime;

    if (count == 0) {
      cursor.setLocation(updatedX, updatedY);
    } else if (count == 1) {
      final first = collidingBricks[0];
      final collisionTime = nonNullCollisionTimes[0];
      if (!cursor.isInteractingWithElement(first)) {
        _processCollision(first, updatedX, updatedY, deltaTime,
            side: null, collisionTime: collisionTime);
      }
    } else {
      _processMultiple(
          collidingBricks, updatedX, updatedY, deltaTime, nonNullCollisionTimes);
    }

    _processNonSolid();
  }

  dynamic getTopCollidingZone() {
    for (final zone in zones) {
      final z = zone as Element;
      if (z.overlapsRect(cursor.x, cursor.y, cursor.width, cursor.height)) {
        return zone;
      }
    }
    return null;
  }

  List<double?> _brickCollisionTimes(double deltaTime) {
    final times = <double?>[];
    final cursorIsMoving = cursor.state == CursorState.falling ||
        cursor.isMovingWithInteractingElement();
    for (final brick in bricks) {
      double? time;
      if (cursorIsMoving || brick.hasMoveAction) {
        time = _collisionTime(brick, deltaTime);
      }
      times.add(time);
    }
    return times;
  }

  void _processCollision(Brick brick, double updatedX, double updatedY,
      double deltaTime,
      {CollisionSide? side, double? collisionTime}) {
    side ??= _collisionSide(brick, deltaTime);
    switch (side) {
      case CollisionSide.top:
        brick.onTopCollision(cursor, updatedX, updatedY, collisionTime);
        break;
      case CollisionSide.bottom:
        brick.onBottomCollision(cursor, updatedX, updatedY, collisionTime);
        break;
      case CollisionSide.left:
        brick.onLeftCollision(cursor, updatedX, updatedY, collisionTime);
        break;
      case CollisionSide.right:
        brick.onRightCollision(cursor, updatedX, updatedY, collisionTime);
        break;
      case null:
        cursor.setLocation(updatedX, updatedY);
        break;
    }
  }

  bool _opposingPairExists(List<CollisionSide?> sides) {
    for (var i = 0; i < sides.length - 1; i++) {
      for (var j = i + 1; j < sides.length; j++) {
        if (sidesOppose(sides[i], sides[j])) return true;
      }
    }
    return false;
  }

  Brick? _orthogonalBrickNearestInteracting(List<Brick> bricks,
      List<CollisionSide?> sides, Element interacting, double deltaTime) {
    final interactingIndex = bricks.indexOf(interacting as Brick);
    final interactionSide =
        interactingIndex >= 0 ? sides[interactingIndex] : null;
    final orthoBricks = <Brick>[];
    final orthoSides = <CollisionSide?>[];
    for (var i = 0; i < bricks.length; i++) {
      final brick = bricks[i];
      if (!identical(brick, interacting)) {
        final side = sides[i];
        if (interactionSide == null) {
          orthoBricks.add(brick);
          orthoSides.add(side);
        } else if (sidesAreOrthogonal(side, interactionSide)) {
          orthoBricks.add(brick);
          orthoSides.add(side);
        }
      }
    }
    if (orthoBricks.isEmpty) return null;

    var minDistance =
        _collisionDistance(orthoBricks[0], deltaTime, orthoSides[0]!);
    var minIndex = 0;
    for (var i = 1; i < orthoBricks.length; i++) {
      final distance =
          _collisionDistance(orthoBricks[i], deltaTime, orthoSides[i]!);
      if (distance < minDistance) {
        minDistance = distance;
        minIndex = i;
      }
    }
    return orthoBricks[minIndex];
  }

  CollisionSide? _commonSideOfBricks(
      List<Brick> bricks, List<CollisionSide?> sides, double deltaTime) {
    for (final side in sides) {
      if (side == null) continue;
      var distancesAreEqual = bricks.length > 1;
      double? sideDistance;
      for (final brick in bricks) {
        final d = _collisionDistance(brick, deltaTime, side);
        if (sideDistance == null) {
          sideDistance = d;
        } else {
          distancesAreEqual = distancesAreEqual && (d == sideDistance);
        }
      }
      if (distancesAreEqual) return side;
    }
    return null;
  }

  void _fallbackForMultiple(List<Brick> bricks, List<CollisionSide?> sides,
      double updatedX, double updatedY, double deltaTime, List<double> times) {
    var cursorX = updatedX;
    var cursorY = updatedY;

    final horizontalIndices = <int>[];
    final verticalIndices = <int>[];
    final filteredBricks = <Brick>[];
    final filteredSides = <CollisionSide?>[];
    final interacting = cursor.getInteractingElement();
    for (var i = 0; i < sides.length; i++) {
      final side = sides[i];
      final brick = bricks[i];
      if (identical(brick, interacting)) continue;
      if (side != null && side.isHorizontal) {
        horizontalIndices.add(i);
        filteredBricks.add(brick);
        filteredSides.add(side);
      } else if (side != null && side.isVertical) {
        verticalIndices.add(i);
        filteredBricks.add(brick);
        filteredSides.add(side);
      }
    }

    final commonSide =
        _commonSideOfBricks(filteredBricks, filteredSides, deltaTime);
    if (commonSide != null) {
      _processCommonSide(bricks, updatedX, updatedY, deltaTime, times, commonSide);
      return;
    }

    for (final i in verticalIndices) {
      if (cursor.isDead()) break;
      _processCollision(bricks[i], cursorX, cursorY, deltaTime, side: sides[i]);
      cursorX = cursor.getX();
      cursorY = cursor.getY();
    }
    for (final i in horizontalIndices) {
      if (cursor.isDead()) break;
      _processCollision(bricks[i], cursorX, cursorY, deltaTime, side: sides[i]);
      cursorX = cursor.getX();
      cursorY = cursor.getY();
    }

    if (horizontalIndices.isEmpty && verticalIndices.isEmpty) {
      cursor.setLocation(updatedX, updatedY);
    }
  }

  void _processCommonSide(List<Brick> bricks, double updatedX, double updatedY,
      double deltaTime, List<double> times, CollisionSide side) {
    var minDistance = _collisionDistance(bricks[0], deltaTime, side);
    var minIndex = 0;
    var allSameDistance = true;
    for (var i = 1; i < bricks.length; i++) {
      final distance = _collisionDistance(bricks[i], deltaTime, side);
      if (distance < minDistance) {
        minDistance = distance;
        minIndex = i;
      }
      allSameDistance = allSameDistance && (distance == minDistance);
    }
    if (allSameDistance) {
      // Deadly bricks take priority on a shared side, then sticky bricks.
      int? processedIndex;
      for (var i = 0; i < bricks.length; i++) {
        if (bricks[i].isDeadlyOnSide(side)) {
          processedIndex = i;
          break;
        }
      }
      if (processedIndex == null) {
        for (var i = 0; i < bricks.length; i++) {
          if (bricks[i].isStickyOnSide(side)) {
            processedIndex = i;
            break;
          }
        }
      }
      if (processedIndex != null) minIndex = processedIndex;
    }
    _processCollision(bricks[minIndex], updatedX, updatedY, deltaTime,
        side: side, collisionTime: times[minIndex]);
  }

  void _processMultiple(List<Brick> bricks, double updatedX, double updatedY,
      double deltaTime, List<double> times) {
    if (bricks.length == 1) {
      _processCollision(bricks[0], updatedX, updatedY, deltaTime);
      return;
    }
    final sides = [for (final b in bricks) _collisionSide(b, deltaTime)];
    final firstSide = sides[0];
    var allOnSameSide = firstSide != null;
    for (var i = 1; i < bricks.length; i++) {
      if (sides[i] != firstSide) allOnSameSide = false;
    }
    if (allOnSameSide) {
      _processCommonSide(bricks, updatedX, updatedY, deltaTime, times, firstSide!);
    } else {
      final interacting = cursor.getInteractingElement();
      if (_opposingPairExists(sides)) {
        cursor.die();
      } else if (interacting != null) {
        final nearest = _orthogonalBrickNearestInteracting(
            bricks, sides, interacting, deltaTime);
        if (nearest != null) {
          _processCollision(nearest, updatedX, updatedY, deltaTime);
        } else {
          _fallbackForMultiple(
              bricks, sides, updatedX, updatedY, deltaTime, times);
        }
      } else {
        _fallbackForMultiple(
            bricks, sides, updatedX, updatedY, deltaTime, times);
      }
    }
  }

  void _processNonSolid() {
    for (final element in nonSolid) {
      final e = element as Element;
      if (e.overlapsRect(cursor.x, cursor.y, cursor.width, cursor.height)) {
        dispatchNonSolid(element, cursor);
      }
    }
  }

  double? _minNormalizedTimeInRange(double? a, double? b) {
    final aN = a != null && a >= 0.0 && a <= 1.0;
    final bN = b != null && b >= 0.0 && b <= 1.0;
    if (aN) {
      if (bN) return a <= b ? a : b;
      return a;
    } else if (bN) {
      return b;
    }
    return null;
  }

  double? _edgeCrossingTime(Element element, double deltaTime,
      double normalizedCrossingTime, double collisionDistance, bool useX) {
    final crossingTime = deltaTime * normalizedCrossingTime;
    final cur = <double>[0, 0];
    cursor.getUpdatedLevelLocation(crossingTime, cur);
    final t = element.getUpdatedTransform(crossingTime);
    final crossingPoint =
        (useX ? cur[0] : cur[1]) - (useX ? t.x : t.y);
    if (crossingPoint <= collisionDistance &&
        crossingPoint >= -collisionDistance) {
      return crossingTime;
    }
    return null;
  }

  double? _collisionTime(Element element, double deltaTime) {
    if (!_collisionIsPossible(element, deltaTime)) return null;

    final cur = <double>[0, 0];
    cursor.getLocationRelativeToLevel(cur);
    final startDistanceX = element.x - cur[0];
    final startDistanceY = element.y - cur[1];

    final collisionDistanceX = (Cursor.size + element.width) * 0.5;
    final collisionDistanceY = (Cursor.size + element.height) * 0.5;

    final left =
        _normalizedEdgeCrossingTime(element, deltaTime, CollisionSide.left);
    final right =
        _normalizedEdgeCrossingTime(element, deltaTime, CollisionSide.right);
    final top =
        _normalizedEdgeCrossingTime(element, deltaTime, CollisionSide.top);
    final bottom =
        _normalizedEdgeCrossingTime(element, deltaTime, CollisionSide.bottom);

    final minVertical = _minNormalizedTimeInRange(top, bottom);

    if (startDistanceX <= collisionDistanceX &&
        startDistanceX >= -collisionDistanceX) {
      if (minVertical != null) {
        return _edgeCrossingTime(
            element, deltaTime, minVertical, collisionDistanceX, true);
      } else if (startDistanceY <= collisionDistanceY &&
          startDistanceY >= -collisionDistanceY) {
        return 0.0;
      }
    } else {
      final minHorizontal = _minNormalizedTimeInRange(left, right);
      if (minHorizontal != null) {
        final horizontalCrossing = _edgeCrossingTime(
            element, deltaTime, minHorizontal, collisionDistanceY, false);
        if (horizontalCrossing != null) {
          return horizontalCrossing;
        } else if (minVertical != null) {
          return _edgeCrossingTime(
              element, deltaTime, minVertical, collisionDistanceX, true);
        }
      }
    }
    return null;
  }

  CollisionSide? _collisionSide(Element element, double deltaTime) {
    final prev = <double>[0, 0];
    cursor.getLocationRelativeToLevel(prev);
    final previousX = prev[0];
    final previousY = prev[1];

    final prevCursorLeft = previousX - 0.5 * Cursor.size;
    final prevCursorRight = previousX + 0.5 * Cursor.size;
    final prevCursorTop = previousY + 0.5 * Cursor.size;
    final prevCursorBottom = previousY - 0.5 * Cursor.size;

    final upd = <double>[0, 0];
    cursor.getUpdatedLevelLocation(deltaTime, upd);
    final updatedX = upd[0];
    final updatedY = upd[1];

    final updCursorLeft = updatedX - 0.5 * Cursor.size;
    final updCursorRight = updatedX + 0.5 * Cursor.size;
    final updCursorTop = updatedY + 0.5 * Cursor.size;
    final updCursorBottom = updatedY - 0.5 * Cursor.size;

    final elementWidth = element.width;
    final elementHeight = element.height;
    final elementX = element.x;
    final elementY = element.y;

    final prevElementLeft = elementX - elementWidth * 0.5;
    final prevElementRight = elementX + elementWidth * 0.5;
    final prevElementTop = elementY + elementHeight * 0.5;
    final prevElementBottom = elementY - elementHeight * 0.5;

    final ut = element.getUpdatedTransform(deltaTime);
    final elementLeft = ut.x - elementWidth * 0.5;
    final elementRight = ut.x + elementWidth * 0.5;
    final elementBottom = ut.y - elementHeight * 0.5;
    final elementTop = ut.y + elementHeight * 0.5;

    final prevLeftDistance = prevElementLeft - prevCursorRight;
    final prevRightDistance = -(prevElementRight - prevCursorLeft);
    final prevBottomDistance = prevElementBottom - prevCursorTop;
    final prevTopDistance = -(prevElementTop - prevCursorBottom);

    final updLeftDistance = elementLeft - updCursorRight;
    final updRightDistance = -(elementRight - updCursorLeft);
    final updBottomDistance = elementBottom - updCursorTop;
    final updTopDistance = -(elementTop - updCursorBottom);

    final xVelocity = cursor.getXVelocityInLevel();
    final yVelocity = cursor.getYVelocityInLevel();
    final relativeXVelocity = xVelocity - element.vx;
    final relativeYVelocity = yVelocity - element.vy;

    final goingDown = relativeYVelocity < 0.0;
    final goingUp = relativeYVelocity > 0.0;
    final goingLeft = relativeXVelocity < 0.0;
    final goingRight = relativeXVelocity > 0.0;

    final embeddedInLeft = updLeftDistance < 0.0 && prevLeftDistance > 0.0;
    final embeddedInRight = updRightDistance < 0.0 && prevRightDistance > 0.0;
    final embeddedInTop = updTopDistance < 0.0 && prevTopDistance > 0.0;
    final embeddedInBottom = updBottomDistance < 0.0 && prevBottomDistance > 0.0;

    if (identical(element, cursor.getInteractingElement())) {
      return cursor.getInteractionSide();
    } else if (embeddedInTop) {
      if (embeddedInLeft) {
        final edge = _xDistanceAtYZeroCrossing(
            updLeftDistance, updTopDistance, prevLeftDistance, prevTopDistance);
        return edge >= 0.0 ? CollisionSide.left : CollisionSide.top;
      } else if (embeddedInRight) {
        final edge = _xDistanceAtYZeroCrossing(updRightDistance, updTopDistance,
            prevRightDistance, prevTopDistance);
        return edge >= 0.0 ? CollisionSide.right : CollisionSide.top;
      } else {
        return CollisionSide.top;
      }
    } else if (embeddedInBottom) {
      if (embeddedInLeft) {
        final edge = _xDistanceAtYZeroCrossing(updLeftDistance,
            updBottomDistance, prevLeftDistance, prevBottomDistance);
        return edge >= 0.0 ? CollisionSide.left : CollisionSide.bottom;
      } else if (embeddedInRight) {
        final edge = _xDistanceAtYZeroCrossing(updRightDistance,
            updBottomDistance, prevRightDistance, prevBottomDistance);
        return edge >= 0.0 ? CollisionSide.right : CollisionSide.bottom;
      } else {
        return CollisionSide.bottom;
      }
    } else if (embeddedInLeft) {
      return CollisionSide.left;
    } else if (embeddedInRight) {
      return CollisionSide.right;
    } else {
      for (final d in [
        updLeftDistance,
        updRightDistance,
        updTopDistance,
        updBottomDistance
      ]) {
        if (d > 0.0) return null;
      }
      final beganInTopHalf = prevTopDistance > prevBottomDistance;
      final beganIntersectingOnXAxis =
          prevLeftDistance < 0.0 && prevRightDistance < 0.0;
      final beganEmbeddedInTop = beganIntersectingOnXAxis &&
          prevTopDistance < 0.0 &&
          beganInTopHalf;
      final beganEmbeddedInBottom = beganIntersectingOnXAxis &&
          prevBottomDistance < 0.0 &&
          !beganInTopHalf;
      if (beganEmbeddedInTop) return CollisionSide.top;
      if (beganEmbeddedInBottom) return CollisionSide.bottom;

      if (goingUp && !beganInTopHalf) return CollisionSide.bottom;
      if (goingDown && beganInTopHalf) return CollisionSide.top;
      if (goingRight && !beganIntersectingOnXAxis) return CollisionSide.left;
      if (goingLeft && !beganIntersectingOnXAxis) return CollisionSide.right;
      return null;
    }
  }

  double _xDistanceAtYZeroCrossing(
      double updatedX, double updatedY, double previousX, double previousY) {
    final yTravel = updatedY - previousY;
    final xTravel = updatedX - previousX;
    final zeroYTime = -previousY / yTravel;
    return previousX + (zeroYTime * xTravel);
  }

  double _distanceToTopEdge(Element element, double deltaTime) {
    final upd = <double>[0, 0];
    cursor.getUpdatedLevelLocation(deltaTime, upd);
    final cursorBottom = upd[1] - 0.5 * Cursor.size;
    final t = element.getUpdatedTransform(deltaTime);
    final elementTop = t.y + element.height * 0.5;
    return cursorBottom - elementTop;
  }

  double _distanceToBottomEdge(Element element, double deltaTime) {
    final upd = <double>[0, 0];
    cursor.getUpdatedLevelLocation(deltaTime, upd);
    final cursorTop = upd[1] + 0.5 * Cursor.size;
    final t = element.getUpdatedTransform(deltaTime);
    final elementBottom = t.y - element.height * 0.5;
    return cursorTop - elementBottom;
  }

  double _distanceToLeftEdge(Element element, double deltaTime) {
    final upd = <double>[0, 0];
    cursor.getUpdatedLevelLocation(deltaTime, upd);
    final cursorRight = upd[0] + 0.5 * Cursor.size;
    final t = element.getUpdatedTransform(deltaTime);
    final elementLeft = t.x - element.width * 0.5;
    return cursorRight - elementLeft;
  }

  double _distanceToRightEdge(Element element, double deltaTime) {
    final upd = <double>[0, 0];
    cursor.getUpdatedLevelLocation(deltaTime, upd);
    final cursorLeft = upd[0] - 0.5 * Cursor.size;
    final t = element.getUpdatedTransform(deltaTime);
    final elementRight = t.x + element.width * 0.5;
    return cursorLeft - elementRight;
  }

  double _collisionDistance(Element element, double deltaTime, CollisionSide side) {
    switch (side) {
      case CollisionSide.top:
        return _distanceToTopEdge(element, deltaTime);
      case CollisionSide.bottom:
        return _distanceToBottomEdge(element, deltaTime);
      case CollisionSide.left:
        return _distanceToLeftEdge(element, deltaTime);
      case CollisionSide.right:
        return _distanceToRightEdge(element, deltaTime);
    }
  }

  double _normalizedEdgeCrossingTime(
      Element element, double deltaTime, CollisionSide side) {
    final endingEdgeDistance = _collisionDistance(element, deltaTime, side);
    final cur = <double>[0, 0];
    cursor.getLocationRelativeToLevel(cur);
    final parity = side.parity;
    double startingCursorEdge;
    double startingElementEdge;
    if (side.isVertical) {
      startingCursorEdge = cur[1] - (parity * Cursor.size * 0.5);
      startingElementEdge = element.y + (parity * element.height * 0.5);
    } else {
      startingCursorEdge = cur[0] - (parity * Cursor.size * 0.5);
      startingElementEdge = element.x + (parity * element.width * 0.5);
    }
    final startingEdgeDistance = startingCursorEdge - startingElementEdge;
    final delta = endingEdgeDistance - startingEdgeDistance;
    return -startingEdgeDistance / delta;
  }

  /// Conservative broad phase: do the cursor's and element's swept bounds (over
  /// the frame) overlap, inflated by the cursor's half-extents? Replaces the
  /// engine's native collisionIsPossible.
  bool _collisionIsPossible(Element element, double deltaTime) {
    final cvx = cursor.getXVelocityInLevel();
    final cvy = cursor.getYVelocityInLevel();
    final cx1 = cursor.x + cvx * deltaTime;
    final cy1 = cursor.y + cvy * deltaTime;
    final cMinX = _min(cursor.x, cx1) - Cursor.size * 0.5;
    final cMaxX = _max(cursor.x, cx1) + Cursor.size * 0.5;
    final cMinY = _min(cursor.y, cy1) - Cursor.size * 0.5;
    final cMaxY = _max(cursor.y, cy1) + Cursor.size * 0.5;

    final ex1 = element.x + element.vx * deltaTime;
    final ey1 = element.y + element.vy * deltaTime;
    final eMinX = _min(element.x, ex1) - element.width * 0.5;
    final eMaxX = _max(element.x, ex1) + element.width * 0.5;
    final eMinY = _min(element.y, ey1) - element.height * 0.5;
    final eMaxY = _max(element.y, ey1) + element.height * 0.5;

    return cMinX <= eMaxX &&
        cMaxX >= eMinX &&
        cMinY <= eMaxY &&
        cMaxY >= eMinY;
  }

  static double _min(double a, double b) => a < b ? a : b;
  static double _max(double a, double b) => a > b ? a : b;
}
