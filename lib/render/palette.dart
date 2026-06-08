import 'dart:ui';

/// Build an opaque [Color] from 0..1 RGB components (the spec's color format).
Color rgb(double r, double g, double b) => Color.fromARGB(
    255, (r * 255).round(), (g * 255).round(), (b * 255).round());

/// Build a [Color] from 0..1 RGBA components.
Color rgba(double r, double g, double b, double a) => Color.fromARGB(
    (a * 255).round(),
    (r * 255).round(),
    (g * 255).round(),
    (b * 255).round());

/// Centralized palette (spec §12.4).
class Palette {
  Palette._();

  static final levelBackground = rgb(0.0, 0.1, 0.0);

  static final catNormal = rgb(0.3, 1.0, 0.3);
  static final catWings = rgb(0.0, 0.8, 1.0);

  static final brick = rgb(0.25, 0.45, 0.25);
  static final brickDeadly = rgb(0.8, 0.0, 0.0);
  static final brickSticky = rgb(0.2, 0.2, 0.2);
  static final brickBouncy = rgb(0.35, 0.25, 0.45);
  static final brickSpringy = rgb(0.85, 0.45, 0.25);

  static final wings = rgb(0.0, 0.5, 1.0);
  static final water = rgba(0.5, 0.8, 1.0, 0.4);

  static final markerBody = rgb(0.1, 0.1, 0.1);
  static final goalCircle = rgb(0.9, 1.0, 0.9);
  static final startCircle = rgb(0.0, 0.3, 0.0);

  static final cannonBody = rgb(0.1, 0.3, 0.1);
  static final cannonBarrel = rgb(1.0, 1.0, 0.0);
  static final cannonTip = rgb(1.0, 0.5, 0.0);

  static final gunBody = rgb(1.0, 1.0, 0.0);
  static final gunAim = rgb(1.0, 0.2, 0.0);

  static final pauseOverlay = rgba(0.4, 0.4, 0.4, 0.6);
  static final pauseButton = rgb(0.25, 0.25, 0.25);
}
