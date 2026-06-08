import 'dart:math' as math;

import 'element.dart';

/// Easing remaps a normalized time t in [0,1] to an eased value in [0,1],
/// reproducing the engine's VXEaseDriver directions over a sine base
/// `f(t) = 1 - cos(t * pi/2)`.
typedef EaseFn = double Function(double t);

double easeLinear(double t) => t;

double _sineBase(double t) => 1.0 - math.cos(t * (math.pi / 2.0));

double easeSineIn(double t) => _sineBase(t);
double easeSineOut(double t) => 1.0 - _sineBase(1.0 - t);
double easeSineInOut(double t) {
  final doubleT = 2.0 * t;
  if (t < 0.5) {
    return 0.5 * _sineBase(doubleT);
  }
  return 1.0 - 0.5 * _sineBase(2.0 - doubleT);
}

/// The ease classes referenced by level authoring (`VXEaseSine*`).
enum Ease { none, sineIn, sineOut, sineInOut }

EaseFn easeFnFor(Ease e) {
  switch (e) {
    case Ease.none:
      return easeLinear;
    case Ease.sineIn:
      return easeSineIn;
    case Ease.sineOut:
      return easeSineOut;
    case Ease.sineInOut:
      return easeSineInOut;
  }
}

/// One leg of a back-and-forth linear movement (matches MovementDescriptor).
class MovementDescriptor {
  const MovementDescriptor(
    this.xDelta,
    this.yDelta, {
    this.legDuration = 2.0,
    this.ease = Ease.none,
  });

  final double xDelta;
  final double yDelta;
  final double legDuration;
  final Ease ease;
}

/// A circular orbit (matches CircularMovementDescriptor).
class CircularMovementDescriptor {
  const CircularMovementDescriptor(
    this.radius, {
    this.revolutionDuration = 2.0,
    this.startAngleDegrees = 0.0,
    this.clockwise = false,
  });

  final double radius;
  final double revolutionDuration;
  final double startAngleDegrees;
  final bool clockwise;
}

enum _AxisMode { hold, by, to }

class _Segment {
  _Segment(this.dur, this.ease, this.xMode, this.xVal, this.yMode, this.yVal);
  final double dur;
  final EaseFn ease;
  final _AxisMode xMode;
  final double xVal;
  final _AxisMode yMode;
  final double yVal;
}

/// Drives an [Element] along a looped, possibly-eased path. Each frame it
/// advances by the real delta, recomputes the position, and sets the element's
/// velocity from the position delta — exactly as ElementActionWrapper did, so a
/// riding cat inherits the platform's momentum.
abstract class ElementMover {
  ElementMover(this.target)
      : baseX = target.x,
        baseY = target.y {
    target.mover = this;
  }

  final Element target;
  final double baseX;
  final double baseY;
  double elapsed = 0.0;

  /// Compute the target position at [t] seconds of elapsed motion.
  void positionAt(double t, List<double> out);

  void update(double deltaTime) {
    elapsed += deltaTime;
    final out = <double>[0.0, 0.0];
    positionAt(elapsed, out);
    final nx = out[0];
    final ny = out[1];
    target.vx = (nx - target.x) / deltaTime;
    target.vy = (ny - target.y) / deltaTime;
    target.setLocation(nx, ny);
  }

  void reset() {
    elapsed = 0.0;
    target.setLocation(baseX, baseY);
    target.vx = 0.0;
    target.vy = 0.0;
  }
}

/// A looped sequence of segments (delays + eased by/to legs). Covers moving
/// bricks, thwomps, vertical jumpers, and skewers.
class SegmentMover extends ElementMover {
  SegmentMover(super.target, this._segments) {
    _startX = List<double>.filled(_segments.length, 0.0);
    _startY = List<double>.filled(_segments.length, 0.0);
    var vx = baseX;
    var vy = baseY;
    var total = 0.0;
    for (var i = 0; i < _segments.length; i++) {
      final s = _segments[i];
      _startX[i] = vx;
      _startY[i] = vy;
      vx = _axisEnd(vx, s.xMode, s.xVal);
      vy = _axisEnd(vy, s.yMode, s.yVal);
      total += s.dur;
    }
    _cycleDuration = total;
  }

  final List<_Segment> _segments;
  late final List<double> _startX;
  late final List<double> _startY;
  late final double _cycleDuration;

  static double _axisEnd(double start, _AxisMode mode, double val) {
    switch (mode) {
      case _AxisMode.hold:
        return start;
      case _AxisMode.by:
        return start + val;
      case _AxisMode.to:
        return val;
    }
  }

  static double _axisValue(
      double start, _AxisMode mode, double val, double eased) {
    switch (mode) {
      case _AxisMode.hold:
        return start;
      case _AxisMode.by:
        return start + val * eased;
      case _AxisMode.to:
        return start + (val - start) * eased;
    }
  }

  @override
  void positionAt(double t, List<double> out) {
    if (_cycleDuration <= 0.0) {
      out[0] = baseX;
      out[1] = baseY;
      return;
    }
    var local = t % _cycleDuration;
    var cum = 0.0;
    for (var i = 0; i < _segments.length; i++) {
      final s = _segments[i];
      if (local < cum + s.dur || i == _segments.length - 1) {
        final p = s.dur > 0.0 ? ((local - cum) / s.dur).clamp(0.0, 1.0) : 1.0;
        final eased = s.ease(p);
        out[0] = _axisValue(_startX[i], s.xMode, s.xVal, eased);
        out[1] = _axisValue(_startY[i], s.yMode, s.yVal, eased);
        return;
      }
      cum += s.dur;
    }
    out[0] = baseX;
    out[1] = baseY;
  }

  /// Back-and-forth linear platform.
  factory SegmentMover.linear(Element target, MovementDescriptor d) {
    final ease = easeFnFor(d.ease);
    return SegmentMover(target, [
      _Segment(d.legDuration, ease, _AxisMode.by, d.xDelta, _AxisMode.by,
          d.yDelta),
      _Segment(d.legDuration, ease, _AxisMode.by, -d.xDelta, _AxisMode.by,
          -d.yDelta),
    ]);
  }

  /// Vertical jumper: ease-out up by [height], ease-in down, with pauses.
  /// Base position is the placed (x, y).
  factory SegmentMover.jumper(Element target, double startPause,
      double endPause, double height, double legDuration) {
    return SegmentMover(target, [
      _Segment(startPause, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
      _Segment(legDuration, easeSineOut, _AxisMode.hold, 0, _AxisMode.by,
          height),
      _Segment(legDuration, easeSineIn, _AxisMode.hold, 0, _AxisMode.by,
          -height),
      _Segment(endPause, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
    ]);
  }

  /// Thwomp: a fast ease-in drop to [restY], a pause, then a slow rise back.
  /// Base position is the raised position (restY + height).
  factory SegmentMover.thwomp(
      Element target, double startPause, double endPause, double restY,
      double height) {
    final raisedY = restY + height;
    return SegmentMover(target, [
      _Segment(startPause, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
      _Segment(0.15, easeSineIn, _AxisMode.hold, 0, _AxisMode.to, restY),
      _Segment(0.25, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
      _Segment(1.1, easeLinear, _AxisMode.hold, 0, _AxisMode.to, raisedY),
      _Segment(endPause, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
    ]);
  }

  /// Skewer: ease-in lunge from base to (lungeX, lungeY), pause, slow retract.
  factory SegmentMover.skewer(Element target, double lungeX, double lungeY,
      double startPause, double endPause) {
    final baseX = target.x;
    final baseY = target.y;
    return SegmentMover(target, [
      _Segment(startPause, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
      _Segment(0.125, easeSineIn, _AxisMode.to, lungeX, _AxisMode.to, lungeY),
      _Segment(0.475, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
      _Segment(0.9, easeLinear, _AxisMode.to, baseX, _AxisMode.to, baseY),
      _Segment(endPause, easeLinear, _AxisMode.hold, 0, _AxisMode.hold, 0),
    ]);
  }
}

/// A circular orbit at constant angular speed (matches the VXPathCircular +
/// looped progress-by action).
class CircularMover extends ElementMover {
  CircularMover(super.target, this.centerX, this.centerY, this.radius,
      this.revolutionDuration, this.initialAngle, this.clockwise);

  final double centerX;
  final double centerY;
  final double radius;
  final double revolutionDuration;
  final double initialAngle;
  final bool clockwise;

  @override
  void positionAt(double t, List<double> out) {
    final progress =
        revolutionDuration > 0.0 ? (t / revolutionDuration) : 0.0;
    final sweep = (clockwise ? -1.0 : 1.0) * 2.0 * math.pi * progress;
    final angle = initialAngle + sweep;
    out[0] = centerX + radius * math.cos(angle);
    out[1] = centerY + radius * math.sin(angle);
  }
}

double degreesToRadians(double d) => d * math.pi / 180.0;
double radiansToDegrees(double r) => r * 180.0 / math.pi;
