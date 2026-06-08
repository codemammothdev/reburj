import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'scenes/level_scene.dart';
import 'scenes/level_select.dart';
import 'scenes/main_menu.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const MainMenu()),
    GoRoute(path: '/select', builder: (context, state) => const LevelSelect()),
    GoRoute(path: '/play', builder: (context, state) => const LevelScene()),
  ],
);

/// The app shell. Boots straight to the Main Menu (no TitleScreen). Uses a
/// WidgetsApp (not MaterialApp) to avoid any default Material styling — the game
/// has its own theme.
class BurjApp extends StatelessWidget {
  const BurjApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp.router(
      routerConfig: _router,
      color: const Color(0xFF001A00),
      title: 'Burj',
      debugShowCheckedModeBanner: false,
    );
  }
}
