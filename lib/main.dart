import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'audio/sfx.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Preload sound effects in the background; gameplay shows immediately.
  SoundFx.instance.init();
  runApp(const ProviderScope(child: BurjApp()));
}
