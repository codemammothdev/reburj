# Burj (modern rebuild)

A faithful modern rebuild of **Burj**, a 2D one-button physics platformer — you launch a little **cat** (a small green square) up a tower of solid-colored blocks, from a start marker to a goal, by sticking to surfaces and hopping, charging jumps, riding cannons, and using wings and water.

Originally written in the **Squirrel** scripting language on a custom Objective-C++/OpenGL engine (**VeloxEngine**). This rebuild reimplements it natively as a **macOS desktop app in Flutter**, reproducing the original's coordinate system, layout, physics feel, and sound effects exactly. The graphics use the game's **original pre-shader rendering — simple solid-colored shapes** (a later GLSL-shader art experiment is intentionally not part of this rebuild).

## Status

Kickoff phase. The product/developer spec is written; implementation has not started.

- **`docs/spec.md`** — the exhaustive product & developer specification (source of truth).
- **`docs/claude-code-build-prompt.md`** — ready-to-paste prompt to build the app in a fresh Claude Code session.
- **`designs/claude-design-prompt.md`** — ready-to-paste prompt for Claude Design (HTML UI prototype).
- **`designs/prototype/`** — drop the exported design prototype zip contents here.
- **`VeloxEngine/`, `burj/`** — the original source, kept as reference (not a runtime dependency).

## Stack

- **Flutter 3.44.1** (pinned via FVM — see `.fvmrc`), macOS desktop target.
- `flutter_riverpod` (state), `go_router` (navigation), `theme_tailor` (theming), `flutter_soloud` (sound effects).
- Rendering via Flutter `Canvas` with solid-color fills (`drawRect`/`drawCircle`), driven by a `Ticker` game loop. No shaders, no textures.
- No Squirrel runtime, no Box2D, no OpenGL, no shaders — all gameplay and rendering are reimplemented in Dart/Flutter as simple solid-color shapes.

## Running (once implemented)

```sh
fvm install          # install the pinned Flutter SDK
fvm flutter pub get
fvm flutter run -d macos
```

The window presents the game's 320×480 logical portrait play area at ~2× (≈640×960), fixed 2:3 aspect.
