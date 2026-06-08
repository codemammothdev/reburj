# Claude Design Prompt — Burj (modern rebuild)

> Paste this into Claude Design. Drop `docs/spec.md` into the project first — it is the source of truth.

---

I've attached **`spec.md`**, the full product specification for **Burj**, a 2D one-button physics platformer being rebuilt as a macOS desktop app in Flutter. **Treat `spec.md` as the source of truth** for screens, elements, states, layout, colors, fonts, and tone. Read it fully before designing.

**What I want from you:** an **HTML prototype** of the game's most important screens, proving out layout, flows, visual style, and tone. **It does not need to be functional** — no real game loop, no physics, no working buttons beyond simple click-through navigation if convenient. The goal is to see and feel the design before implementation.

**Screens to prototype (all are described in the spec):**
1. **Main Menu** — full-screen vertical teal→green→blue gradient backdrop; a 50×50 dark-green PLAY button centered with its "PLAY" label below; a "MORE LEVELS" text button near the bottom; the selected level's name near the top. (Spec §11.2)
2. **Level Select** — a grid of 50×50 numbered level buttons (labels `001`, `002`, …), filling bottom-up/left-to-right; a world title near the top; NEXT/PREVIOUS buttons top-right/top-left; the brown→sand→blue→navy gradient backdrop. (Spec §11.2)
3. **Level Scene (gameplay)** — the in-game view: the blobby "made of fruit" terrain, the iridescent jelly **cat** blob, a start and goal marker, and a small semi-transparent "❚❚" **pause button at the bottom-left**; plus the level **title label** that animates in at the top. Show a representative level composition (a tower of blobby bricks, maybe a cannon and a deadly red brick). (Spec §11.2, §12)
4. **Pause Menu overlay** — a semi-transparent grey overlay over the level with the level title, a RESUME button, and a QUIT button. (Spec §11.2)
5. **Loading screen (level)** — orange background with a light-blue horizontal progress bar at ~80% height. (Spec §11.2)

**Visual style to capture (spec §12):**
- **Organic, blobby, "made of fruit"** terrain — soft rounded metaball lumps skinned with cut-fruit/skin textures and gentle top-front lighting, **not** hard rectangles. Convey the soft, lumpy, lit look even if approximated with CSS/SVG gradients and blur.
- The **cat** is a soft, round, **iridescent jelly blob** (bottom-left blue/purple → top warm cream, with a subtle radial shine), slightly wobbly.
- **Pixel font** for ALL text, **uppercase only** (emulate "SF Pixelate"); retro/arcade feel against the organic world.
- Use the exact colors and gradients from the spec's palette (§12.7) and per-screen descriptions (§11.2).
- Portrait **2:3** aspect framing (the game is a 320×480 logical portrait area, like an iPhone screen).

**Please:**
- Produce a few **genuinely distinct design directions** for the menus/UI treatment (e.g. different ways to render the blobby terrain and the pixel-UI chrome), not minor variations of one idea — while staying faithful to the spec's described style.
- **Flag anything in the spec that's visually ambiguous** or where you had to make a judgment call, so I can clarify.
- Keep the gameplay screen's composition representative of real play (terrain tower + cat + markers + pause button), since that's the heart of the game.

When you're done, I'll export the result as a zip and drop it into `designs/prototype/`.
