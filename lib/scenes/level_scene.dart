import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../audio/sfx.dart';
import '../core/game_space.dart';
import '../engine/level.dart';
import '../levels/levels.dart';
import '../render/palette.dart';
import '../render/pixel_text.dart';
import '../state/game_state.dart';
import '../widgets/game_view.dart';
import 'logical_screen.dart';

/// The gameplay scene. Builds the current level, drives it via [GameView], and
/// hosts the pause button, animated title label, pause overlay, and the brief
/// entry loading screen. Advances through levels on goal; respawns on death
/// (handled inside the level itself).
class LevelScene extends ConsumerStatefulWidget {
  const LevelScene({super.key});

  @override
  ConsumerState<LevelScene> createState() => _LevelSceneState();
}

class _LevelSceneState extends ConsumerState<LevelScene> {
  late int _index;
  late Level _level;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _index = ref.read(selectedLevelProvider);
    _buildLevel();
  }

  void _buildLevel() {
    _level = allLevels[_index]();
    _level.sfx = SoundFx.instance.play;
    _level.onLevelEnded = _onGoalReached;
    _paused = false;
    // Hold the simulation until the loading veil clears, so the cat doesn't
    // fall during the transition.
    _level.paused = true;
  }

  void _onGoalReached() {
    // Called from inside the tick; defer the scene change to a safe point.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final next = _index + 1;
      if (next >= allLevels.length) {
        context.go('/');
      } else {
        setState(() {
          _index = next;
          _buildLevel();
        });
      }
    });
  }

  void _pause() {
    setState(() {
      _paused = true;
      _level.paused = true;
    });
  }

  void _resume() {
    setState(() {
      _paused = false;
      _level.paused = false;
    });
  }

  void _quit() {
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return LogicalScreen(
      background: Palette.levelBackground,
      child: SizedBox(
        width: GameSpace.width,
        height: GameSpace.height,
        child: Stack(
          children: [
            Positioned.fill(
              child: GameView(key: ValueKey(_index), level: _level),
            ),
            // Animated title label (slides in from the top, then fades).
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _TitleLabel(key: ValueKey('title$_index'), text: _level.name),
            ),
            // Pause button: 80x80 touch area at the top-left (matches the
            // original LevelScene, which centers the button at Y = HEIGHT - 40).
            if (!_paused)
              Positioned(
                left: 0,
                top: 0,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _pause,
                  child: const SizedBox(
                    width: 80,
                    height: 80,
                    child: _PauseIcon(),
                  ),
                ),
              ),
            if (_paused)
              Positioned.fill(
                child: _PauseOverlay(
                  title: _level.name,
                  onResume: _resume,
                  onQuit: _quit,
                ),
              ),
            // Brief entry loading screen (orange + progress bar).
            Positioned.fill(
              child: _LoadingOverlay(
                key: ValueKey('loading$_index'),
                onStart: () {
                  if (!_paused) _level.paused = false;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PauseIcon extends StatelessWidget {
  const _PauseIcon();

  @override
  Widget build(BuildContext context) {
    final bar = Container(
      width: 8,
      height: 26,
      color: const Color(0x88FFFFFF),
    );
    // Nestle the icon into the top-left corner of the 80x80 touch area, the way
    // the original's visible icon sits near the corner of its 80x80 layer.
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Align(
        alignment: Alignment.topLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [bar, const SizedBox(width: 6), bar],
        ),
      ),
    );
  }
}

class _TitleLabel extends StatefulWidget {
  const _TitleLabel({super.key, required this.text});
  final String text;

  @override
  State<_TitleLabel> createState() => _TitleLabelState();
}

class _TitleLabelState extends State<_TitleLabel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // ~0.5s slide-in, hold, then ~2.5s fade-out.
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        // Slide down over the first ~14% (0.5s of 3.5s).
        final slide = (t / 0.143).clamp(0.0, 1.0);
        final offsetY = -20.0 + 50.0 * Curves.easeOut.transform(slide);
        // Fade over the last ~71% (2.5s of 3.5s), after a hold.
        double opacity = 1.0;
        if (t > 0.285) {
          opacity = (1.0 - (t - 0.285) / 0.715).clamp(0.0, 1.0);
        }
        if (opacity <= 0.0) return const SizedBox.shrink();
        return Transform.translate(
          offset: Offset(0, offsetY),
          child: Opacity(
            opacity: opacity,
            child: PixelText(widget.text, size: 18, color: const Color(0xFFFFFFFF)),
          ),
        );
      },
    );
  }
}

class _PauseOverlay extends StatelessWidget {
  const _PauseOverlay(
      {required this.title, required this.onResume, required this.onQuit});
  final String title;
  final VoidCallback onResume;
  final VoidCallback onQuit;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Palette.pauseOverlay,
      child: Stack(
        children: [
          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: PixelText(title, size: 18, color: const Color(0xFFFFFFFF)),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onResume,
                  child: Container(
                    width: 140,
                    height: 44,
                    color: Palette.pauseButton,
                    alignment: Alignment.center,
                    child: const PixelText('RESUME',
                        size: 16, color: Color(0xFFFFFFFF)),
                  ),
                ),
                const SizedBox(height: 18),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onQuit,
                  child: Container(
                    width: 140,
                    height: 44,
                    color: Palette.pauseButton,
                    alignment: Alignment.center,
                    child: const PixelText('QUIT',
                        size: 16, color: Color(0xFFFFFFFF)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Orange entry loading screen with a light-blue progress bar that fills
/// quickly, then fades out. Pauses the level until it clears so the cat doesn't
/// fall during the transition.
class _LoadingOverlay extends StatefulWidget {
  const _LoadingOverlay({super.key, required this.onStart});

  /// Fired once the progress bar has filled (the level should begin running).
  final VoidCallback onStart;

  @override
  State<_LoadingOverlay> createState() => _LoadingOverlayState();
}

class _LoadingOverlayState extends State<_LoadingOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )
      ..addListener(() {
        if (!_started && _controller.value >= 0.33) {
          _started = true;
          widget.onStart();
        }
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        // Progress fills over the first third; the screen fades over the rest.
        final progress = (t / 0.33).clamp(0.0, 1.0);
        final opacity = t < 0.33 ? 1.0 : (1.0 - (t - 0.33) / 0.67).clamp(0.0, 1.0);
        if (opacity <= 0.0) return const SizedBox.shrink();
        return IgnorePointer(
          ignoring: opacity < 0.5,
          child: Opacity(
            opacity: opacity,
            child: ColoredBox(
              color: rgb(1.0, 0.75, 0.2),
              child: Stack(
                children: [
                  Positioned(
                    // Original LoadingScreenProgressBar: left-center anchored at
                    // game (WIDTH*0.1, HEIGHT*0.8) in Y-up space — i.e. near the
                    // top of the canvas — growing rightward from the left edge.
                    left: GameSpace.width * 0.1,
                    top: GameSpace.height * 0.2 - 30,
                    child: SizedBox(
                      width: GameSpace.width * 0.8 * progress,
                      height: 60,
                      child: ColoredBox(color: rgb(0.5, 0.75, 1.0)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
