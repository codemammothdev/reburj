import 'package:burj/engine/cursor.dart';
import 'package:burj/engine/element.dart';
import 'package:burj/engine/level.dart';
import 'package:burj/levels/levels.dart';
import 'package:flutter_test/flutter_test.dart';

/// A minimal level: a floor, a left wall, with start above the floor and goal
/// to the right. Used to exercise the simulation deterministically.
class _TestLevel extends Level {
  _TestLevel() : super(320, 200, const Offset(50, 100), const Offset(280, 30)) {
    addBrickWithCorners(0, 0, 320, 20); // floor, top at y=20
    addBrickWithCorners(0, 20, 20, 200); // left wall
  }

  @override
  String get name => 'TEST';
}

void main() {
  test('cat falls under gravity and sticks to a floor top', () {
    final level = _TestLevel()..build();
    expect(level.cursor.state, CursorState.falling);

    // Step ~1.5s at 60fps; the cat should land on the floor (top at y=20).
    for (var i = 0; i < 120; i++) {
      level.step(1 / 60);
      if (level.cursor.state == CursorState.stuck) break;
    }
    expect(level.cursor.state, CursorState.stuck);
    // Cat center rests at floor-top + half its height.
    expect(level.cursor.y, closeTo(25.0, 0.001));
    expect(level.cursor.interactionSide, CollisionSide.top);
  });

  test('a tap hop launches with the exact base velocities', () {
    final level = _TestLevel()..build();
    for (var i = 0; i < 120 && level.cursor.state != CursorState.stuck; i++) {
      level.step(1 / 60);
    }
    expect(level.cursor.state, CursorState.stuck);

    // Tap: press then release with no horizontal swipe and no charge hold.
    level.onTouchDown(50, 100);
    level.onTouchUp(50, 100);

    // Hop #1: hopMultiplier = 1.0 -> yVel = 30, xVel = 60 * direction(+1).
    expect(level.cursor.state, CursorState.falling);
    expect(level.cursor.yVelocity, closeTo(30.0, 0.001));
    expect(level.cursor.xVelocity, closeTo(60.0, 0.001));
  });

  test('reaching the goal marker ends the level', () {
    final level = _TestLevel()..build();
    var ended = false;
    level.onLevelEnded = () => ended = true;
    // Teleport the cat onto the goal and step once.
    level.cursor.setLocation(280, 30);
    level.cursor.state = CursorState.falling;
    level.step(1 / 60);
    expect(ended, isTrue);
    expect(level.cursor.hasReachedGoal(), isTrue);
  });

  test('all 49 shipping levels build without error and have names', () {
    expect(allLevels.length, 49);
    for (final factory in allLevels) {
      final level = factory()..build();
      expect(level.name.isNotEmpty, isTrue);
      expect(level.name, level.name.toUpperCase());
      expect(level.bricks.isNotEmpty, isTrue);
      // Cat spawns at the start marker.
      expect(level.cursor.x, level.startMarker.x);
      expect(level.cursor.y, level.startMarker.y);
    }
  });

  test('worlds partition all 49 levels (16/15/18)', () {
    expect(worlds.map((w) => w.levels.length).toList(), [16, 15, 18]);
  });
}
