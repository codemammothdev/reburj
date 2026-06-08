import 'package:flutter/widgets.dart';

import '../core/game_space.dart';

/// Presents its [child] inside the 320x480 logical play area, scaled uniformly
/// to fill the window (the menus are authored in the same coordinate space as
/// gameplay, so layout and font sizes match the original).
class LogicalScreen extends StatelessWidget {
  const LogicalScreen({super.key, required this.child, this.background});

  final Widget child;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background ?? const Color(0xFF000000),
      child: Center(
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: GameSpace.width,
            height: GameSpace.height,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// A vertical (top→bottom) multi-stop gradient backdrop filling the logical
/// screen.
class GradientBackdrop extends StatelessWidget {
  const GradientBackdrop({super.key, required this.colors, this.child});

  final List<Color> colors;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: child,
    );
  }
}
