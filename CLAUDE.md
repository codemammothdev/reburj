# CLAUDE.md — Burj (modern rebuild)

Context and conventions for Claude Code sessions on this project.

## What this project is

A faithful modern rebuild of **Burj**, a 2D one-button physics platformer, as a **macOS desktop app in Flutter**. The original was written in **Squirrel** on a custom ObjC++/OpenGL engine (**VeloxEngine**). Those original repos (`VeloxEngine/`, `burj/`) are present **as reference only** — the rebuild reimplements everything natively in Dart/Flutter and does not depend on them at runtime.

## Source of truth & workflow

- **`docs/spec.md` is the source of truth** for all behavior (coordinates, controls, physics, elements, screens, levels, visuals, audio). Read it fully before changing behavior.
- **`designs/prototype/`** (exported from Claude Design) guides **visuals/UI/UX**. If it conflicts with the spec on *behavior*, the **spec wins**; the prototype guides *appearance*.
- The kickoff workflow that produced these docs is the `/auto_app` pipeline (voice dump → spec → design prompt → build prompt → scaffold).

## The non-negotiable: play EXACTLY like the original

- **Coordinate space:** bottom-left origin, **Y-up**, units = logical points, default play area **320×480** (portrait, 2:3), default object anchor = center, rotation in degrees CCW. Everything lays out and hit-tests in this space.
- **Pointer mapping:** convert macOS pointer events to game space with the **same** transform used for rendering, inverted — including the **Y-flip** (`gameY = HEIGHT − pointerY`) and scale/letterbox removal. Rendering and input must never disagree. This is the single highest-risk area.
- **Physics feel:** reproduce all tuning constants/formulas exactly (gravity 929.81, hop/charge/jump/swim/flap values, the hop combo curve, swept-AABB collision with crush/push rules, the framerate-sensitive camera lag). See spec §5–§9.
- **Sound:** reuse the original `.wav` files; trigger on exactly the events in spec §13; overlapping one-shot playback.

## Stack conventions

- **Flutter 3.44.1**, pinned via **FVM** (`.fvmrc`). Always use `fvm flutter ...` / `fvm dart ...`. Re-verify package versions on pub.dev before adding.
- Packages: `flutter_riverpod` (state), `go_router` (scene navigation), `theme_tailor`/`theme_tailor_annotation` (theming), `flutter_soloud` (SFX). `shared_preferences` is available but **unused in v1** (the original has no persistence).
- Rendering: `CustomPainter`/`Canvas` with **solid-color fills only** (`drawRect` for the cat/bricks/hazards/water/bullets, `drawCircle`/`Path` for markers) + per-object transforms (rotate cannon/gun barrels, vertical-scale the cat). This matches the game's **original pre-shader rendering**. **No `FragmentProgram`, no GLSL shaders, no `drawVertices` meshes, no textures, no metaballs, no lighting, no scenery.**
- **No default Material styling.** The app has its own theme: the `sfpixelate.ttf` pixel font (uppercase), flat solid-color shapes, and simple gradient menu backdrops. Use Material only for window scaffolding.
- **No Squirrel runtime, no Box2D, no OpenGL, no shaders.**

## Scope guardrails (from the spec)

- Ship the **49 levels** in 3 worlds (INTRO/CONCEPTS/DECENT LEVELS), ported 1:1 from the original using the **id-less authoring API** (spec §7/§11.4). The ~200 dormant level files are out of scope.
- **No** win/lose/score/level-complete/game-over screens; **no** persistence; **no** level locking; **no** level editor (dev-only in the original); **no** TitleScreen on the boot path (boot straight to Main Menu).
- Reuse original assets that exist (`sfpixelate.ttf`, `.wav`s). **No image/texture assets are needed** — the pre-shader rendering is solid color fills only. Ignore the shader-era fruit-texture references and `galaga@1x.png`.
- **No shaders / no shader-era art.** Do not port the original's later GLSL rendering (metaballs, lighting, fruit textures, sky/parallax, trees, grass). Graphics must match the pre-shader colored-shapes look (spec §12).

## Assets & secrets

- Never commit `.env` or any secrets (this project has none yet; the `.gitignore` already covers them).
- Generated files (`*.g.dart`, `*.freezed.dart`, `*.tailor.dart`) are git-ignored; run codegen with `fvm dart run build_runner build`.
