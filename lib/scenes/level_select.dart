import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../levels/levels.dart';
import '../render/palette.dart';
import '../render/pixel_text.dart';
import '../state/game_state.dart';
import 'logical_screen.dart';

/// Shows one world at a time as a grid of numbered level buttons. Tapping a
/// button selects that level and returns to the Main Menu.
class LevelSelect extends ConsumerWidget {
  const LevelSelect({super.key});

  static final _gradient = [
    rgb(0.72, 0.46, 0.24),
    rgb(0.99, 0.80, 0.51),
    rgb(0.60, 0.72, 0.84),
    rgb(0.26, 0.47, 0.62),
    rgb(0.09, 0.15, 0.25),
  ];

  static const double _buttonSize = 50.0;
  static const double _spacing = 6.0;
  static const int _columns = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final worldIndex = ref.watch(displayedWorldProvider);
    final world = worlds[worldIndex];
    final hasNext = worldIndex < worlds.length - 1;
    final hasPrevious = worldIndex > 0;

    final gridWidth = _columns * _buttonSize + (_columns - 1) * _spacing;
    final leftX = (320 - gridWidth) / 2;
    // The grid fills top-down, left-to-right: level 001 sits top-left and the
    // last level ends bottom-right (matching the original LevelSelectMenu, which
    // anchors index 0 near the top of the 80%-height area in its Y-up space).
    const topBaseline = 70.0;

    final buttons = <Widget>[];
    for (var i = 0; i < world.levels.length; i++) {
      final col = i % _columns;
      final row = i ~/ _columns;
      final x = leftX + col * (_buttonSize + _spacing);
      final top = topBaseline + row * (_buttonSize + _spacing);
      final label = (i + 1).toString().padLeft(3, '0');
      buttons.add(Positioned(
        left: x,
        top: top,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            ref.read(selectedLevelProvider.notifier).state =
                globalIndexForWorldStart(worldIndex) + i;
            context.go('/');
          },
          child: Container(
            width: _buttonSize,
            height: _buttonSize,
            color: rgb(0.0, 0.4, 0.0),
            alignment: Alignment.center,
            child: PixelText(label, size: 14, color: const Color(0xFFFFFFFF)),
          ),
        ),
      ));
    }

    return LogicalScreen(
      child: GradientBackdrop(
        colors: _gradient,
        child: Stack(
          children: [
            Positioned(
              top: 30,
              left: 0,
              right: 0,
              child: PixelText(world.name, size: 18),
            ),
            if (hasPrevious)
              Positioned(
                top: 30,
                left: 14,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => ref
                      .read(displayedWorldProvider.notifier)
                      .state = worldIndex - 1,
                  child: const PixelText('PREV', size: 14),
                ),
              ),
            if (hasNext)
              Positioned(
                top: 30,
                right: 14,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => ref
                      .read(displayedWorldProvider.notifier)
                      .state = worldIndex + 1,
                  child: const PixelText('NEXT', size: 14),
                ),
              ),
            ...buttons,
          ],
        ),
      ),
    );
  }
}
