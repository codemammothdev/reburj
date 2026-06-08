import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../levels/levels.dart';
import '../render/palette.dart';
import '../render/pixel_text.dart';
import '../state/game_state.dart';
import 'logical_screen.dart';

/// First screen. PLAY starts the selected level; MORE LEVELS opens Level Select.
class MainMenu extends ConsumerWidget {
  const MainMenu({super.key});

  static final _gradient = [
    rgb(0.69, 0.81, 0.81),
    rgb(0.60, 0.71, 0.63),
    rgb(0.23, 0.54, 0.47),
    rgb(0.18, 0.46, 0.58),
    rgb(0.06, 0.24, 0.27),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedLevelProvider);
    final name = allLevels[selected]().name;

    return LogicalScreen(
      child: GradientBackdrop(
        colors: _gradient,
        child: Stack(
          children: [
            // Selected-level name near the top.
            Positioned(
              top: 36,
              left: 0,
              right: 0,
              child: PixelText(name, size: 16, color: const Color(0xFF000000)),
            ),
            // PLAY button: 50x50 dark-green square centered, label just below.
            Positioned(
              left: 160 - 25,
              top: 240 - 25,
              child: _ReleaseButton(
                onTap: () => context.go('/play'),
                child: Container(width: 50, height: 50, color: rgb(0.0, 0.4, 0.0)),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              top: 240 + 30,
              child: PixelText('PLAY', size: 18),
            ),
            // MORE LEVELS text button near the bottom.
            Positioned(
              left: 0,
              right: 0,
              bottom: 40,
              child: _ReleaseButton(
                onTap: () => context.go('/select'),
                child: const PixelText('MORE LEVELS', size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A button that fires on pointer release (matching the original's "on release"
/// menu interactions).
class _ReleaseButton extends StatelessWidget {
  const _ReleaseButton({required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: child,
    );
  }
}
