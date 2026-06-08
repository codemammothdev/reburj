import 'dart:ui';

/// The logical "game space" Burj is authored in.
///
/// Origin is bottom-left, +X right, +Y **up**, units are logical points. The
/// default play area is 320 x 480 (portrait, 2:3). Everything — gameplay math,
/// level coordinates, camera, hit-testing — is expressed in this space. A single
/// transform maps it onto Flutter's top-left / Y-down canvas, and the exact
/// inverse maps pointer events back (see [GameSpace.toGamePoint]).
class GameSpace {
  GameSpace._();

  /// Logical play-area size. The game reads its width/height from this; it must
  /// stay 320 x 480 to match the original layouts exactly.
  static const double width = 320.0;
  static const double height = 480.0;

  /// Default presentation scale (window is 640 x 960).
  static const double defaultScale = 2.0;

  /// Default downward acceleration, points/s^2.
  static const double gravity = 929.81;

  /// Swipe threshold between press and release, in points.
  static const double swipeDistance = 40.0;

  /// Frames whose real delta exceeds this are dropped entirely (the original's
  /// `VXActionManager.setMaximumDeltaTime(0.25)` guard).
  static const double maxFrameDelta = 0.25;

  /// Convert a game-space point (bottom-left, Y-up) to canvas space
  /// (top-left, Y-down) for a viewport of [viewSize] showing the play area.
  /// Rendering uses a [Canvas] transform built from [scaleFor]; this helper is
  /// the scalar form used where a full matrix is unnecessary.
  static Offset toCanvas(double gameX, double gameY, double scale) {
    return Offset(gameX * scale, (height - gameY) * scale);
  }

  /// Inverse of [toCanvas]: convert a canvas/pointer point to game space. This
  /// is the single highest-risk mapping; it must be the exact inverse of the
  /// transform used to render, including the Y-flip.
  static Offset toGame(double canvasX, double canvasY, double scale) {
    return Offset(canvasX / scale, height - canvasY / scale);
  }

  /// The uniform scale to present the play area within [viewSize], preserving
  /// the 2:3 aspect (letterbox if the host ever allows a mismatched size).
  static double scaleFor(Size viewSize) {
    final sx = viewSize.width / width;
    final sy = viewSize.height / height;
    return sx < sy ? sx : sy;
  }
}
