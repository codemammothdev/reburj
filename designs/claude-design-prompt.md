# Claude Design Prompt — Burj (modern rebuild)

> Paste this into Claude Design. Drop `docs/spec.md` into the project first — it is the source of truth.

---

I've attached **`spec.md`**, the full product specification for **Burj**, a 2D one-button physics platformer being rebuilt as a macOS desktop app in Flutter. **Treat `spec.md` as the source of truth** for screens, elements, states, layout, colors, fonts, and tone. Read it fully before designing.

**What I want from you:** an **HTML prototype** of the game's most important screens, proving out layout, flows, visual style, and tone. **It does not need to be functional** — no real game loop, no physics, no working buttons beyond simple click-through navigation if convenient. The goal is to see and feel the design before implementation.

**Screens to prototype (all are described in the spec):**
1. **Main Menu** — full-screen vertical teal→green→blue gradient backdrop; a 50×50 dark-green PLAY button centered with its "PLAY" label below; a "MORE LEVELS" text button near the bottom; the selected level's name near the top. (Spec §11.2)
2. **Level Select** — a grid of 50×50 numbered level buttons (labels `001`, `002`, …), filling bottom-up/left-to-right; a world title near the top; NEXT/PREVIOUS buttons top-right/top-left; the brown→sand→blue→navy gradient backdrop. (Spec §11.2)
3. **Level Scene (gameplay)** — the in-game view: a solid background color with **flat, solid-colored rectangular blocks** for the terrain/hazards, the **cat** drawn as a small **green square**, a start and goal marker (small filled circles), and a small semi-transparent "❚❚" **pause button at the bottom-left**; plus the level **title label** that animates in at the top. Show a representative level composition (a tower of green blocks, a red deadly block, maybe a cannon with a yellow barrel). (Spec §11.2, §12)
4. **Pause Menu overlay** — a semi-transparent grey overlay over the level with the level title, a RESUME button, and a QUIT button. (Spec §11.2)
5. **Loading screen (level)** — orange background with a light-blue horizontal progress bar at ~80% height. (Spec §11.2)

**Visual style to capture (spec §12) — IMPORTANT, this is a deliberately simple, no-shader look:**
- **Flat, solid-colored shapes only.** Everything is a filled rectangle (cat, all bricks/hazards/water) or a small filled circle (start/goal markers) on a solid background color. **No textures, no gradients on the gameplay shapes, no lighting, no metaballs/blobs, no "fruit," no scenery (no sky, trees, grass, or parallax).** Think clean, blocky, arcade-minimal.
- The **cat** is a plain **green square** (`(0.3,1.0,0.3)`; cyan `(0.0,0.8,1.0)` when it has wings). No gradient, no shine, no roundness.
- Terrain/hazard block colors: brick green `(0.25,0.45,0.25)`, deadly red `(0.8,0,0)`, sticky grey `(0.2,0.2,0.2)`, bouncy purple `(0.35,0.25,0.45)`, springy orange `(0.85,0.45,0.25)`; wings pickup blue `(0,0.5,1)`; water translucent light-blue `(0.5,0.8,1.0,0.4)`.
- **Pixel font** for ALL text, **uppercase only** (emulate "SF Pixelate"); retro/arcade feel.
- The **menu backdrops** (Main Menu, Level Select) DO use the multi-stop gradient fills described in the spec — those are fine. Gradients are only for the menu backdrops, not for gameplay shapes.
- Use the exact colors from the spec's palette (§12.4) and per-screen descriptions (§11.2).
- Portrait **2:3** aspect framing (the game is a 320×480 logical portrait area, like an iPhone screen).

**Please:**
- Produce a few **genuinely distinct design directions** for the menus/UI chrome (button styling, pixel-UI treatment, layout) — not minor variations of one idea — while keeping the gameplay rendering the simple flat-shapes look above.
- **Flag anything in the spec that's visually ambiguous** or where you had to make a judgment call, so I can clarify.
- Keep the gameplay screen's composition representative of real play (a tower of solid-color blocks + the green-square cat + markers + pause button), since that's the heart of the game.

When you're done, I'll export the result as a zip and drop it into `designs/prototype/`.
