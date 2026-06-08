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
    // Fill the whole window with black, then scale the 320x480 play area as
    // large as fits while preserving its 2:3 aspect, centered. SizedBox.expand
    // gives the FittedBox tight (window-sized) constraints so it actually grows
    // to fill — under loose constraints a FittedBox collapses to its child's
    // natural size and never scales up. BoxFit.contain + center alignment yields
    // black bars on the short axis. The FittedBox transform also drives
    // hit-testing, so pointer events arrive in the child's 320x480 space and the
    // existing input mapping stays exact.
    return ColoredBox(
      color: background ?? const Color(0xFF000000),
      child: SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.contain,
          alignment: Alignment.center,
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
