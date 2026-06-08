import '../core/game_space.dart';

/// Follows the cat with framerate-sensitive lag (LAG_FACTOR = 358.2). The focus
/// point is clamped so the view never leaves the level bounds. Reproduced
/// as-is, including the framerate dependence, to match the original feel.
class Camera {
  Camera(double levelWidth, double levelHeight) {
    if (levelWidth <= GameSpace.width) {
      minimumX = levelWidth * 0.5;
      maximumX = levelWidth * 0.5;
    } else {
      minimumX = GameSpace.width * 0.5;
      maximumX = levelWidth - GameSpace.width * 0.5;
    }
    if (levelHeight <= GameSpace.height) {
      minimumY = levelHeight * 0.5;
      maximumY = levelHeight * 0.5;
    } else {
      minimumY = GameSpace.height * 0.5;
      maximumY = levelHeight - GameSpace.height * 0.5;
    }
  }

  static const double lagFactor = 358.2;

  late double minimumX;
  late double maximumX;
  late double minimumY;
  late double maximumY;

  double x = 0.0;
  double y = 0.0;

  void setX(double nx) {
    x = nx.clamp(minimumX, maximumX);
  }

  void setY(double ny) {
    y = ny.clamp(minimumY, maximumY);
  }

  void snapTo(double tx, double ty) {
    setX(tx);
    setY(ty);
  }

  void update(double deltaTime, double destinationX, double destinationY) {
    final timeFactor = lagFactor * deltaTime;
    if (timeFactor == 0.0) return;
    setX(x + (destinationX - x) / timeFactor);
    setY(y + (destinationY - y) / timeFactor);
  }
}
