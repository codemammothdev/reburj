# Claude Code Build Prompt — Burj (modern rebuild)

> Paste this into a fresh Claude Code session at the root of this project.

---

You are building **Burj**, a 2D one-button physics platformer, as a **macOS desktop app in Flutter**. This is a faithful modern rebuild of an original game; the hard requirement is that it **plays EXACTLY like the original** — identical coordinate system and layout, identical pointer/touch mapping, identical physics feel, and identical sound effects.

## Read first (in this order)

1. **`docs/spec.md`** — read it **carefully and completely**. It is the **source of truth** for all behavior: the coordinate system, controls, the cat's states and physics constants, the collision system, every element/hazard, the screens and navigation, the levels and worlds, the visual style/shaders, and the audio event map. Confirm back to me that you understand exactly what to build before writing code.
2. **`designs/prototype/`** — the exported HTML prototype from Claude Design. Use it as the guide for **visuals and UI/UX** (layout, look, feel). Where the prototype and the spec disagree on *behavior*, the **spec wins**; the prototype guides *appearance*.
3. The original source is present for reference: **`VeloxEngine/`** (the original ObjC++/OpenGL engine + `VeloxEngine/Mandible/` Squirrel library) and **`burj/`** (the original game, in Squirrel, including `burj/levels/`, `burj/resources/` with the `.wav` files + `sfpixelate.ttf`, and `burj/resources/shaders/`). Use these to resolve any ambiguity and to port exact values, the GLSL shaders, and the 49 levels. **Do not depend on them at runtime** — reimplement natively in Dart/Flutter.

## Stack (verify latest versions on pub.dev before adding)

- **Flutter 3.44.1**, pinned via FVM (`.fvmrc` already set). Use `fvm flutter ...`.
- `flutter_riverpod` (state), `go_router` (scene navigation), `theme_tailor` + `theme_tailor_annotation` (UI theming), `flutter_soloud` (sound effects). `shared_preferences` is available but unused in v1 (no persistence — see spec §11.6, §15).
- Rendering: Flutter `CustomPainter`/`Canvas` with `drawVertices` for meshes + `FragmentProgram` for the GLSL fragment shaders. A `Ticker`-driven variable-timestep loop (spec §14.2).
- **No Squirrel runtime, no Box2D, no OpenGL.** Reimplement gameplay in Dart and rendering with Flutter's canvas + fragment shaders. **No default Material styling** — give the app its own theme (pixel font, custom gradients, blobby art); Material only for window scaffolding.

## What to build (per the spec)

- The exact **coordinate space** (bottom-left, Y-up, points, 320×480 logical) with a single transform to Flutter's canvas and its **exact inverse** for pointer input (the Y-flip is the highest-risk item — spec §2). Window ≈ 2× (640×960), fixed 2:3.
- The **cat** (states, all tuning constants, launch math), the **swept-AABB collision detector** (crush/push rules), **physics zones/water**, the **camera** (with the framerate-sensitive lag formula), and the full **element catalog** (every brick, cannon, gun, bullet, thwomp, jumper, skewer, moving/circling brick, wings power-up, markers, triggers) — spec §5–§9.
- The **screens and navigation** (Main Menu → Level Select → Level Scene → Pause overlay, loading screens) with no win/lose/score screens — spec §11.
- The **49 levels** across 3 worlds (INTRO/CONCEPTS/DECENT LEVELS), ported 1:1 from the original Squirrel level files using the **id-less authoring API** described in spec §7/§11.4, preserving every coordinate, size, angle, timing, name, and call order — spec §11.5.
- The **visual pipeline**: the two-pass metaball terrain (elevation → lighting), the cat's jelly fragment shader, scenery/sky/parallax/trees/grass, and the pixel font — porting the GLSL fragment shaders from `burj/resources/shaders/` to Flutter `FragmentProgram`, computing any vertex animation CPU-side via `drawVertices` (spec §12, §14.3).
- **Audio**: reuse the original `.wav` files; trigger them on exactly the events in spec §13 with overlapping one-shot playback.

## Assets

- Reuse from the original: **`sfpixelate.ttf`** and all **`.wav`** files (in `burj/resources/`).
- The **fruit skin textures are missing** and must be **sourced/recreated** (cut-fruit flesh / skin photos, seamless-tileable): apple, orange-flesh, tomato-flesh, kiwi-skin, grape-leaf, coconut-skin, durian-skin, tomato-leaf — mapped to surface types per spec §12.2/§12.8. Ask me about these before finalizing the look.

## Process

1. Read `docs/spec.md` and `designs/prototype/`, skim the original `burj/` + `VeloxEngine/Mandible/` for the exact values, then **ask me clarifying questions** until you have a complete, exhaustive understanding. Do not start coding until the picture is unambiguous.
2. Propose a brief build plan (module structure per spec §14.5, and the order you'll implement: coordinate space + loop first, then engine/physics, then rendering, then levels, then UI/audio).
3. Build the whole game, verifying it runs on macOS (`fvm flutter run -d macos`) and plays faithfully.
4. Keep it web-build-feasible (don't use macOS-only APIs gratuitously), but macOS is the only required target.

Begin by confirming your understanding of the spec and asking your clarifying questions.
