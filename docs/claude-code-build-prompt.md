# Claude Code Build Prompt — Burj (modern rebuild)

> Paste this into a fresh Claude Code session at the root of this project.

---

You are building **Burj**, a 2D one-button physics platformer, as a **macOS desktop app in Flutter**. This is a faithful modern rebuild of an original game; the hard requirement is that it **plays EXACTLY like the original** — identical coordinate system and layout, identical pointer/touch mapping, identical physics feel, and identical sound effects.

## Read first (in this order)

1. **`docs/spec.md`** — read it **carefully and completely**. It is the **source of truth** for all behavior: the coordinate system, controls, the cat's states and physics constants, the collision system, every element/hazard, the screens and navigation, the levels and worlds, the (deliberately simple, no-shader) visual style, and the audio event map. Confirm back to me that you understand exactly what to build before writing code.
2. **`designs/prototype/`** — the exported HTML prototype from Claude Design. Use it as the guide for **visuals and UI/UX** (layout, look, feel). Where the prototype and the spec disagree on *behavior*, the **spec wins**; the prototype guides *appearance*.
3. The original source is present for reference: **`VeloxEngine/`** (the original ObjC++/OpenGL engine + `VeloxEngine/Mandible/` Squirrel library) and **`burj/`** (the original game, in Squirrel, including `burj/levels/` and `burj/resources/` with the `.wav` files + `sfpixelate.ttf`). Use these to resolve any ambiguity and to port exact values and the 49 levels. **Do not depend on them at runtime** — reimplement natively in Dart/Flutter. **Render the way the game did *before* shaders were added — simple solid-colored shapes (spec §12).** The repo's `burj/resources/shaders/` and the shader-era classes (metaballs, lighting, fruit textures, sky/parallax, trees, grass) are a later, abandoned direction — **ignore them**. Use `git -C burj log` / early file revisions to see the original colored-rectangle rendering if you need to confirm exact look.

## Stack (verify latest versions on pub.dev before adding)

- **Flutter 3.44.1**, pinned via FVM (`.fvmrc` already set). Use `fvm flutter ...`.
- `flutter_riverpod` (state), `go_router` (scene navigation), `theme_tailor` + `theme_tailor_annotation` (UI theming), `flutter_soloud` (sound effects). `shared_preferences` is available but unused in v1 (no persistence — see spec §11.6, §15).
- Rendering: Flutter `CustomPainter`/`Canvas` with **solid-color fills only** (`drawRect`, `drawCircle`/`Path`) + per-object transforms. A `Ticker`-driven variable-timestep loop (spec §14.2). **No `FragmentProgram`, no GLSL shaders, no `drawVertices` meshes, no textures.**
- **No Squirrel runtime, no Box2D, no OpenGL, no shaders.** Reimplement gameplay in Dart and rendering as plain solid-color shapes on Flutter's canvas. **No default Material styling** — give the app its own theme (pixel font, flat color shapes, simple gradient menu backdrops); Material only for window scaffolding.

## What to build (per the spec)

- The exact **coordinate space** (bottom-left, Y-up, points, 320×480 logical) with a single transform to Flutter's canvas and its **exact inverse** for pointer input (the Y-flip is the highest-risk item — spec §2). Window ≈ 2× (640×960), fixed 2:3.
- The **cat** (states, all tuning constants, launch math), the **swept-AABB collision detector** (crush/push rules), **physics zones/water**, the **camera** (with the framerate-sensitive lag formula), and the full **element catalog** (every brick, cannon, gun, bullet, thwomp, jumper, skewer, moving/circling brick, wings power-up, markers, triggers) — spec §5–§9.
- The **screens and navigation** (Main Menu → Level Select → Level Scene → Pause overlay, loading screens) with no win/lose/score screens — spec §11.
- The **49 levels** across 3 worlds (INTRO/CONCEPTS/DECENT LEVELS), ported 1:1 from the original Squirrel level files using the **id-less authoring API** described in spec §7/§11.4, preserving every coordinate, size, angle, timing, name, and call order — spec §11.5.
- The **visuals** (spec §12): solid-colored shapes only — filled rectangles for the cat (10×10, green; cyan with wings; squash/stretch via vertical scale) and all bricks/hazards/water/bullets, filled circles for the start/goal markers, rotating colored indicator rectangles for cannons/guns, on a solid background color. Pixel-font (`sfpixelate.ttf`) text for UI; simple gradient backdrops for the menus. **No metaballs, lighting, textures, sky, parallax, trees, or grass.**
- **Audio**: reuse the original `.wav` files; trigger them on exactly the events in spec §13 with overlapping one-shot playback.

## Assets

- Reuse from the original: **`sfpixelate.ttf`** and all **`.wav`** files (in `burj/resources/`).
- **No image/texture assets are needed** — the pre-shader rendering uses only solid color fills. (Ignore `galaga@1x.png`; ignore the fruit-texture references in the shader-era code.)

## Process

1. Read `docs/spec.md` and `designs/prototype/`, skim the original `burj/` + `VeloxEngine/Mandible/` for the exact values, then **ask me clarifying questions** until you have a complete, exhaustive understanding. Do not start coding until the picture is unambiguous.
2. Propose a brief build plan (module structure per spec §14.5, and the order you'll implement: coordinate space + loop first, then engine/physics, then rendering, then levels, then UI/audio).
3. Build the whole game, verifying it runs on macOS (`fvm flutter run -d macos`) and plays faithfully.
4. Keep it web-build-feasible (don't use macOS-only APIs gratuitously), but macOS is the only required target.

Begin by confirming your understanding of the spec and asking your clarifying questions.
