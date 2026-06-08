import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The currently selected global level index (0-based across all worlds).
/// Defaults to level #1. No persistence — resets every launch (spec §11.6).
final selectedLevelProvider = StateProvider<int>((ref) => 0);

/// The world currently shown in the Level Select menu (0-based).
final displayedWorldProvider = StateProvider<int>((ref) => 0);
