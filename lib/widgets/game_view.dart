import 'package:flutter/scheduler.dart';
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
        return Listener(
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
        );
      },
    );
  }
}

class _RepaintNotifier extends ChangeNotifier {
  void tick() => notifyListeners();
}
