import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../core/game_space.dart';
import '../engine/level.dart';
import '../render/level_painter.dart';

/// Hosts a running [Level]: a Ticker-driven variable-timestep loop, the
/// CustomPaint render surface, and pointer→game-space input forwarding.
class GameView extends StatefulWidget {
  const GameView({super.key, required this.level});

  final Level level;

  @override
  State<GameView> createState() => _GameViewState();
}

class _GameViewState extends State<GameView>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final _repaint = _RepaintNotifier();
  Duration _last = Duration.zero;
  Size _size = Size.zero;

  @override
  void initState() {
    super.initState();
    widget.level.build();
    _ticker = createTicker(_onTick);
    _ticker.start();
  }

  void _onTick(Duration elapsed) {
    final dt = _last == Duration.zero
        ? 0.0
        : (elapsed - _last).inMicroseconds / 1000000.0;
    _last = elapsed;
    if (dt > 0) {
      widget.level.step(dt);
    }
    _repaint.tick();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _repaint.dispose();
    super.dispose();
  }

  // Tracks whether the spacebar is currently held so key auto-repeat doesn't
  // fire a stream of touch-downs; a held space is one press, like a held click.
  bool _spaceHeld = false;

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event.logicalKey != LogicalKeyboardKey.space) {
      return KeyEventResult.ignored;
    }
    // The spacebar mirrors a center click/release: down and up are reported at
    // the same point, so the level reads no horizontal swipe and performs a
    // straight hop/charge rather than a directional one.
    if (event is KeyDownEvent) {
      if (!_spaceHeld) {
        _spaceHeld = true;
        widget.level.onTouchDown(0, 0);
      }
    } else if (event is KeyUpEvent) {
      if (_spaceHeld) {
        _spaceHeld = false;
        widget.level.onTouchUp(0, 0);
      }
    }
    return KeyEventResult.handled;
  }

  Offset _toGame(Offset local) {
    final scale = GameSpace.scaleFor(_size);
    final viewW = GameSpace.width * scale;
    final viewH = GameSpace.height * scale;
    final lbX = (_size.width - viewW) * 0.5;
    final lbY = (_size.height - viewH) * 0.5;
    final gameX = (local.dx - lbX) / scale;
    final gameY = GameSpace.height - (local.dy - lbY) / scale;
    return Offset(gameX, gameY);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = constraints.biggest;
        return Focus(
          autofocus: true,
          onKeyEvent: _onKey,
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: (e) {
              final p = _toGame(e.localPosition);
              widget.level.onTouchDown(p.dx, p.dy);
            },
            onPointerUp: (e) {
              final p = _toGame(e.localPosition);
              widget.level.onTouchUp(p.dx, p.dy);
            },
            onPointerCancel: (e) {
              final p = _toGame(e.localPosition);
              widget.level.onTouchUp(p.dx, p.dy);
            },
            child: CustomPaint(
              painter: LevelPainter(widget.level, _repaint),
              size: Size.infinite,
            ),
          ),
        );
      },
    );
  }
}

class _RepaintNotifier extends ChangeNotifier {
  void tick() => notifyListeners();
}
