import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// Low-latency one-shot sound effects with overlapping playback, over
/// flutter_soloud. Reuses the original `.wav` files; triggered on exactly the
/// events in spec §13.
class SoundFx {
  SoundFx._();
  static final SoundFx instance = SoundFx._();

  final SoLoud _soloud = SoLoud.instance;
  final Map<String, AudioSource> _sources = {};
  bool _ready = false;

  /// The 12 effects the original preloads / actually plays.
  static const List<String> _effects = [
    'land.wav',
    'jump.wav',
    'open_level.wav',
    'thtyww.wav',
    'charge.wav',
    'bump.wav',
    'burn.wav',
    'goal.wav',
    'enter_cannon.wav',
    'cannon_shoot.wav',
    'grow_wings.wav',
    'flap.wav',
  ];

  Future<void> init() async {
    if (_ready) return;
    try {
      if (!_soloud.isInitialized) {
        await _soloud.init();
      }
      for (final name in _effects) {
        _sources[name] = await _soloud.loadAsset('assets/audio/$name');
      }
      _ready = true;
    } catch (e) {
      // Audio is non-essential to gameplay fidelity verification; degrade
      // gracefully if the backend can't start.
      debugPrint('SoundFx init failed: $e');
    }
  }

  /// Fire-and-forget; overlapping playback is allowed.
  void play(String name) {
    if (!_ready) return;
    final source = _sources[name];
    if (source == null) return;
    try {
      _soloud.play(source);
    } catch (_) {
      // Ignore transient playback errors.
    }
  }
}
