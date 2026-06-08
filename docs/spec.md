# Burj (Modern Rebuild) — Product & Developer Specification

**Author:** Aaron Barrett
**Status:** Kickoff spec for the modern rebuild
**Source of truth for original behavior:** the original `VeloxEngine/` (Objective-C++/OpenGL engine + `Mandible/` Squirrel library) and `burj/` (the game, written in Squirrel) repositories, both present in this project directory.

---

## 1. Overview

### 1.1 What this is

**Burj** is a 2D, one-button physics platformer. The player controls a soft, wobbly, jelly-like **blob cat** that cannot walk. The cat falls under gravity and **sticks** to surfaces it lands on; from a stuck position the player taps, swipes, or holds-and-releases to launch the cat off the surface. The objective of every level is to travel from a **start marker** to a **goal marker** — usually by climbing a vertical tower of blobby terrain — while using cannons, springs, jumpers, water, and a wings power-up, and avoiding deadly terrain, projectiles, and crushing hazards.

The word *burj* means "tower." The game's signature feel is the **momentum-based hopping combo** (rapid consecutive hops get progressively faster and higher) layered on top of an organic, "everything is made of fruit" art style achieved with metaball blob rendering.

This document specifies a **faithful modern rebuild** of burj as a **macOS desktop application built in Flutter**. The explicit, non-negotiable goal stated by Aaron is that the rebuild must **run and play EXACTLY as the original did** — identical coordinate system and on-screen layout, identical touch/pointer mapping, identical physics feel, and identical sound effects. Everything in this spec is oriented toward that fidelity.

### 1.2 Target user

The original players. This is a casual-but-precise action platformer. The rebuild has no accounts, no onboarding, and no monetization — it launches straight into the game.

### 1.3 Platform & framework

- **Platform:** macOS desktop app.
- **Framework:** Flutter (latest stable, pinned via FVM — see §14).
- **Window:** sized to roughly a portrait iPhone screen (see §2).
- The app builds and runs cleanly on macOS. It should be structured so a Flutter **web** build is also feasible later (so it could be embedded on aaronbarrett.com), but **macOS is the only required target** for this version.

### 1.4 The single most important fidelity requirement

The original renders in a **bottom-left-origin, Y-up coordinate space measured in logical "points,"** with a default logical play area of **320 × 480 (portrait, 2:3 aspect)**. All gameplay, layout, and touch handling are authored in that space. **The rebuild must reproduce this coordinate space exactly** so that (a) everything appears in the same place and (b) every pointer/touch event maps to the same game-space location as the original. This is detailed in §2 and called out again in the constraints (§15).

---

## 2. Platform, Window & Coordinate System (critical)

### 2.1 Logical coordinate space ("game space")

- **Origin:** bottom-left of the screen.
- **X axis:** points right (left edge `x = 0`, right edge `x = WIDTH`).
- **Y axis:** points **up** (bottom edge `y = 0`, top edge `y = HEIGHT`).
- **Units:** logical "points" (resolution-independent; the original divides physical pixels by the display's content scale to get points).
- **Default logical size:** **WIDTH = 320, HEIGHT = 480** (portrait, 2:3). This is the classic non-retina iPhone portrait size the game was authored against.
- **Rotation:** measured in **degrees, counter-clockwise**.
- **Default anchor of a positioned object:** its **center** (0.5, 0.5). I.e. placing an object at `(x, y)` centers it on that point unless its anchor says otherwise.
- **Z / depth:** the original uses an orthographic projection with a depth range of −1024..1024, but all geometry is at z = 0; draw order is determined on the CPU (see §12.1), not by a depth buffer.

The entire game (gameplay math, level coordinates, UI layout, camera, hit-testing) is expressed in this space. **Author the rebuild in the same space.** Internally the renderer will map this Y-up, bottom-left space onto Flutter's Y-down, top-left canvas space; that mapping is an implementation detail that must be applied consistently to both rendering and pointer input so the two never disagree.

### 2.2 Window & scaling

- The macOS window presents the **320 × 480 logical play area** at an integer-friendly scale for desktop visibility. **Default: 2× → a 640 × 960 window**, fixed **2:3** aspect.
- The logical play area is always **320 × 480** regardless of window size; scaling only changes how large each logical point is on screen. The game reads its width/height from this logical size (the original reads `VXScreen.WIDTH`/`HEIGHT` dynamically), so the play area must stay 320 × 480 to match original layouts exactly.
- If the window is allowed to resize, maintain the 2:3 aspect (letterbox if necessary) and keep the logical space at 320 × 480. Do not stretch non-uniformly.

### 2.3 Pointer/touch mapping

The original receives touches already converted into game space (bottom-left, Y-up, points); the (now-absent) native host performed the conversion. The rebuild must perform the equivalent conversion from a macOS mouse/trackpad pointer event to game space:

- `gameX = pointerX_in_logical_points` (after removing any window scale/letterbox offset).
- `gameY = HEIGHT − pointerY_in_logical_points` (flip Y).

A single primary pointer is sufficient (the game only ever uses one touch at a time). Pointer phases map to the original's touch phases: **press → DOWN, release → UP, drag → MOVED, cancel → CANCELLED**. The Y-flip and the scale/letterbox removal are the highest-risk parts of the whole rebuild — get them identical to rendering or hit-testing will be subtly wrong.

### 2.4 Touch dispatch model

The original dispatches a touch to a **priority-ordered set of "touch zones"** (axis-aligned rects, or layer-bounds tests) and lets a handler either **consume** the touch (stop propagation) or **pass** it to the next-lower-priority zone. The rebuild should reproduce this priority + consume/pass model for UI (buttons, pause button) layered over gameplay. In practice burj uses: full-screen gameplay touch on the level, a higher-priority pause button, and per-button zones in menus.

---

## 3. Game Concept & Core Loop

### 3.1 The fantasy

You are a blob cat fired up a tower. You can't run or walk — you can only **stick, aim, and launch.** Mastery is about reading surfaces, chaining hops for speed, charging big jumps, aiming cannons, and using wings/water to reach the goal.

### 3.2 Core gameplay loop (per frame)

The level runs an update loop each frame with a **variable timestep** (real elapsed seconds), with the per-frame delta **capped at 0.25 s** (large frames are subdivided, up to a division factor of 10, so physics stays stable). Each frame:

1. If paused, skip the update.
2. Update active projectiles (bullets) and animated scenery.
3. Run the **collision detector**: apply gravity to the cat, integrate its motion, and resolve collisions against terrain and interactive elements.
4. If the cat is **dead**, the loop triggers a respawn (reset to the start marker).
5. If the cat has fallen **out of the level bounds**, it dies.
6. If the cat has **reached the goal**, the level ends and the next level loads.
7. Update the camera (follow the cat with lag) and parallax/scenery offsets.

### 3.3 Win / lose / progression

- **Win:** touch the goal marker → the level ends immediately and the **next level** in the global order loads (crossing world boundaries). After the final level, return to the Main Menu. **There is no win screen, score screen, star rating, or "level complete" dialog** — winning is instantaneous transition.
- **Lose:** touch any deadly element, get crushed between two opposing surfaces, or fall out of bounds → the cat dies (plays `burn.wav`) and the **same level restarts immediately** by respawning the cat at the start marker. **There is no game-over screen and no lives system.**
- **No persistence, no unlocking, no scoring** (see §11.6 and §15).

---

## 4. Controls / Input Mapping

The cat's behavior on input depends entirely on its current **state** (see §5). All gameplay input is a single pointer. A "swipe" is determined by the horizontal distance between the press point and the release point; the **swipe threshold is 40 points**.

### 4.1 On press (pointer down)

- Record the press point.
- **If the cat is STUCK:** begin a "waiting to charge" timer. If the pointer stays held for **0.2 s**, the cat automatically begins **charging a jump**.
- **If the cat is FALLING:**
  - If **wings are enabled** → **flap** (an instantaneous upward boost). 
  - Else if the cat is inside a water/swim zone → **swim** (an upward + forward stroke).
  - Otherwise nothing (you cannot act mid-air without wings or water).
- **If the cat is ENGULFED (inside a cannon)** → **fire** out of the cannon.

### 4.2 On release (pointer up), only meaningful if the cat is STUCK

- If the jump was **charging** (held ≥ 0.2 s) → perform a **charged jump**.
- Else if the release point is **> 40 points to the right** of the press point → **hop in the +X direction**.
- Else if **> 40 points to the left** → **hop in the −X direction**.
- Else (a tap) → **hop** in the current facing direction.

### 4.3 Directional hop nuance

A left/right "directional hop" while the cat is stuck to a **floor or ceiling** (i.e. it can change facing) simply **turns the cat to face that direction** (plays a small turn sound) without leaving the surface. If the cat is stuck to a **wall** (cannot change facing that way), the directional hop instead performs a normal **hop**. So: swipe to turn while standing; tap to hop.

### 4.4 Summary table

| Cat state | Tap | Swipe L/R | Hold ≥ 0.2 s then release | While wings | While in water | While in cannon |
|---|---|---|---|---|---|---|
| STUCK | Hop | Turn to face (or hop if on a wall) | Charged jump | — | — | — |
| FALLING | — | — | — | Flap (each press) | Swim (each press) | — |
| ENGULFED | — | — | — | — | — | Fire |

(There is no in-gameplay drag-steering. Drag only matters as the swipe gesture measured between down and up.)

---

## 5. The Player Character (the Cursor / CatBody)

The player entity is internally a small **10 × 10 collision box** (the "cursor") carrying a **20 × 20 visual blob** (the "cat body"). The cat body is purely cosmetic (wobble, squash, stretch) and has no effect on collision. The cat tracks a **facing direction** (+1 right / −1 left) and an **upside-down factor** (+1 normal / −1 when stuck to a ceiling, which flips the direction of its launches).

### 5.1 States

`FALLING`, `STUCK`, `ENGULFED` (inside a cannon), `DEAD`, `REACHED_GOAL`.

Every frame, gravity/motion is applied based on state:
- **FALLING:** integrate gravity. With no physics zone, `yVelocity −= deltaTime × 929.81`. Inside a physics zone, the zone supplies its own gravity and optional drag.
- **STUCK:** vertical velocity is held at 0. If the "waiting to charge" timer reaches 0.2 s, charging begins. While charging, `jumpCharge += 2.4 × deltaTime`, clamped to 1.0 (so a full charge takes ≈ 0.417 s of holding). The hop combo counter decays: if more than **0.3 s** passed since the last hop, the consecutive-hop count resets to 1.
- **ENGULFED:** velocity zeroed; the cat is pinned to the cannon's position each frame, drawn at half opacity.
- **DEAD / REACHED_GOAL:** handled by the level loop (respawn / advance).

### 5.2 Exact tuning constants (reproduce these values)

- Gravity (default): **929.81** points/s².
- Hop base velocities: **HOP_Y = 30.0**, **HOP_X = 60.0**.
- Charge: **CHARGE_POWER = 360.0** (extra upward velocity at full charge); charge accrues at **2.4 /s**, max 1.0; min hold to count as charging **0.2 s**.
- Charged-jump horizontal speed: **JUMP_X = 135.0**.
- Combo: a hop's `hopMultiplier = consecutiveHopNumber × 0.3 + 0.7` (1.0 at hop #1, up to 3.7 at hop #10). The vertical multiplier is `(hopMultiplier + 3.0) × 0.25`. Max consecutive hops **10**; max time between combo hops **0.3 s**.
- Cannon launch power: **600.0**.
- Wings flap: **+180.0** to vertical velocity per press.
- Swim: forward stroke **+40** (cap forward **135**), upward stroke **+200** (cap upward **450**).
- Cat body size **20 × 20**; cursor box **10 × 10**.
- Cosmetic wobble: max vertex displacement **0.0625**, max wobble factor **1.125**, new wobble target every **0.34–1.36 s**; squash/stretch is volume-preserving (`scaleX = s`, `scaleY = 1/s`).

### 5.3 The launch math (used by both hop and charged jump)

When launching:
- `yVelocity = upsideDownFactor × (HOP_Y × verticalMultiplier + jumpCharge × CHARGE_POWER) + (platform's yVelocity)`
- If not charging: `xVelocity = HOP_X × direction × hopMultiplier + (platform's xVelocity)` (≈ 60–222).
- If charged: `xVelocity = JUMP_X × direction + (platform's xVelocity)` (= 135).

After launching: state → FALLING, charge reset, the cat detaches from whatever it was stuck to, and it flips upright. Notably the cat **inherits the velocity of a moving platform** it launches from (moving platforms throw you).

- **Hop:** plays the hop sound, increments the combo (to a max of 10).
- **Charged jump:** plays the jump sound, does **not** increment the combo (it's a deliberate big jump).
- **Fire (cannon):** `xVelocity = cos(barrelAngle) × 600 + cannon.xVel`, `yVelocity = sin(barrelAngle) × 600 + cannon.yVel`; facing is set from the shot angle; plays the cannon sound; state → FALLING.

### 5.4 Death & goal

- **Die:** play `burn.wav`, state → DEAD (level respawns the cat at the start marker, resetting velocity, facing to +1, upright, wings off, charge cleared).
- **Reach goal:** play `goal.wav`, state → REACHED_GOAL (level advances).

---

## 6. Collision System

Collision is a **custom continuous swept-AABB resolver** (the original does **not** use Box2D for the cat). Each frame:

1. Find the topmost physics zone the cat overlaps and apply gravity through it.
2. Compute the continuous collision time of the cat against every brick it could hit this frame (only when the cat or the brick is moving).
3. **0 colliding bricks:** move freely. **1:** resolve that collision. **≥ 2:** resolve the multi-element case.
4. For a single collision, determine the **side** of contact (TOP / BOTTOM / LEFT / RIGHT) from the swept motion and dispatch to that side's handler on the brick (each brick type defines its own per-side behavior — see §7).
5. **Non-solid elements** (markers, cannons, triggers, power-ups, water) are handled separately: when the cat overlaps one, its non-solid handler fires.

**Multi-brick rules:**
- If the cat is squeezed by an **opposing pair** of sides (left+right or top+bottom) → it is **crushed and dies**.
- When multiple bricks are hit on the **same side**, **deadly bricks take priority, then sticky bricks**.

**Pushing:** while the cat is stuck to one element, a *different* brick approaching from a non-interaction side **pushes** the cat out of the way (up/down/left/right) rather than re-sticking it. This is how moving platforms shove the cat along walls.

---

## 7. Elements Catalog (every brick, hazard & interactive)

All `(x, y)` placements below are **centers** (in game space) unless stated as corners. Colors are RGBA in 0..1. The base look of a brick is a metaball blob skin (see §12); the colors listed are the brick's fallback/base tint.

### 7.1 Brick (standard, solid) — base color (0.25, 0.45, 0.25) muted green
- **Top:** the cat **sticks** to it (plays `land.wav`), snapping onto the top surface. This is the normal "land and stand."
- **Bottom:** **bounce** (head-bonk); vertical velocity reverses; plays `bump.wav`.
- **Left / Right:** **bounce** off the wall; horizontal velocity reverses and facing flips; plays `bump.wav`.
- Sticky only on **top**.

### 7.2 BrickDeadly — color (0.8, 0, 0) red
- **Any** side of contact → the cat **dies** (→ `burn.wav`, restart). Base class for Bullet, Gun, Thwomp, VerticalJumper, Skewer.

### 7.3 BrickSticky — color (0.2, 0.2, 0.2) dark grey
- Sticky on **all** sides: stick to left/right faces (flipping facing), stick **underneath** a ceiling (cat hangs, becomes upside-down so its launches invert), stick on top like a normal brick. Enables wall-climbing and ceiling-crawling.

### 7.4 BrickBouncy — color (0.35, 0.25, 0.45) purple
- On a **top** landing: if you hit **gently** (downward speed ≥ −80) it **sticks** like a normal brick; if you hit **harder** it **bounces** you with a damping factor of **0.75** (you keep 75% of speed, reversed). Soft landings stick, fast landings bounce.

### 7.5 BrickSpringy — color (0.85, 0.45, 0.25) orange
- On a **top** landing: **spring** upward with strength **+350** added to the reversed vertical velocity (plays `bump.wav`). Never sticks.

### 7.6 Cannon — 20 × 20, non-solid
- On overlap (if not just fired): plays `enter_cannon.wav`, the cat becomes **ENGULFED** (pinned, dimmed to half opacity). If the cannon has both a start and end angle, its barrel **oscillates** between them (ease-in-out) over its `duration`, letting the player time the aim. **Tap to fire** (launch power 600). After firing, the barrel reverts (over ~0.15 s) and re-entry is briefly blocked.
- Authoring: `addCannon(x, y, startAngle, endAngle = null, duration = 2.0)`.

### 7.7 Gun — 10 × 10, **deadly** to touch
- Auto-fires bullets on a loop: `delay(startPause) → shoot → delay(endPause)`. Each shot spawns a bullet at the gun moving at `bulletSpeed` along the gun's fixed angle (default speed **524**). Touching the gun body kills the cat.
- Authoring: `addGun(x, y, angle, bulletSpeed = 524.0, startPause = 1.0, endPause = 1.0)`.

### 7.8 Bullet — 10 × 10, **deadly** projectile
- Moves by its velocity each frame; plays `cannon_shoot.wav` when spawned; destroyed when it leaves the level bounds or overlaps any non-gun/non-bullet brick. Hitting the cat kills it.

### 7.9 Thwomp — 40 × 40, **deadly**, slams down
- Motion loop: wait `startPause` → ease-in **drop** by `height` over ~0.15 s → pause ~0.25 s → slow **rise** back over ~1.1 s → wait `endPause` → repeat. Default fall height 120 (often overridden, e.g. 210).
- Authoring: `addThwomp(x, y, startPause, endPause, height = 120.0)`.

### 7.10 VerticalJumper — 15 × 15, **deadly**, bobs up/down
- Motion loop: wait → ease-out **up** by `height` (~0.35 s) → ease-in **down** (~0.35 s) → wait → repeat. A timing hazard.
- Authoring: `addVerticalJumper(x, y, startPause, endPause, height = 140.0, legDuration = 0.35)`.

### 7.11 Skewer — **deadly**, lunges & retracts
- Motion loop: start retracted → ease-in **lunge** along `(xMotion, yMotion)` over ~0.125 s → pause ~0.475 s → slow **retract** over ~0.9 s → repeat. A spike trap.
- Authoring: `addSkewer(width, height, x, y, xMotion, yMotion, startPause = 1.0, endPause = 1.0)`.

### 7.12 Moving brick (linear platform)
- A brick that travels back and forth along a vector, optionally eased (the most common easing is sine-in-out). It continuously sets its own velocity from its per-frame delta so it imparts momentum to a riding cat.
- Authoring: `addMovingBrick(width, height, x, y, MovementDescriptor[, brickClass = Brick])`, where `MovementDescriptor(xDelta, yDelta, legDuration = 2.0, easeClass = null, easeParameters = [])` defines one leg of the back-and-forth.

### 7.13 Circling brick
- A brick (default deadly) that orbits a center point.
- Authoring: `addCirclingBrick(width, height, centerX, centerY, CircularMovementDescriptor[, brickClass = BrickDeadly])`, where `CircularMovementDescriptor(radius, revolutionDuration = 2.0, startAngleDegrees = 0.0, clockwise = false)`.

### 7.14 Wings power-up — 10 × 10, non-solid, color (0, 0.5, 1) blue
- On first overlap: plays `grow_wings.wav`, enables wings (cat tints pale cyan (0.7, 1.0, 1.0)), and the pickup disappears. With wings, **each press while FALLING flaps** (+180 vertical, `flap.wav`). Wings last **until death/level reset** (no timer).
- Authoring: `addWingsPowerup(x, y)`.

### 7.15 Goal marker — non-solid
- On overlap → the cat reaches the goal (`goal.wav`) → level ends. Drawn above everything.

### 7.16 Start marker — non-solid
- Defines the spawn point. On reset the cat is placed here with velocity cleared, facing +1, upright, wings off.

### 7.17 Event trigger
- A one-shot trigger that fires a callback once on overlap and latches until reset; optional sound. Used for scripted level events.
- Authoring: `addEventTrigger(x, y, callback)`.

### 7.18 Corner-based brick helper
- `addBrickWithCorners(leftX, bottomY, rightX, topY[, brickClass = Brick])` — computes width/height/center from corners. Used heavily for level boundaries.

> **Authoring API note (important for porting):** every level file authors elements through this *old, id-less* API (`addBrick(width, height, x, y[, class])`, `addBrickWithCorners(...)`, `addCannon(...)`, etc.) and a 4-argument level constructor `(width, height, startLocation, goalLocation)` that auto-creates the start/goal markers and camera. The rebuild must implement **this** API as the level-authoring surface (generating any internal element ids itself). See §11.4.

---

## 8. Physics Zones & Water

- **Physics zone:** while the cat overlaps it, the zone overrides gravity (default 929.81) and may apply quadratic air drag (default 0). Used to vary gravity in regions.
- **Water zone:** gravity **150** (floaty), quadratic drag **0.01**, swimming enabled. In water, each press strokes the cat **upward (+200, cap 450)** and **forward (+40 in facing direction, cap 135)**; outside water with no wings the cat just sinks. Authoring: `addWater(width, height, x, y)` (center-based).

---

## 9. Camera

The camera follows the cat with **lag**, and is implemented by **moving the level layer** under a fixed screen window (not by a view matrix):

- Target is clamped so the view never leaves the level bounds: the camera X target is clamped to `[WIDTH/2, levelWidth − WIDTH/2]` (and the axis is locked centered if the level is smaller than the screen on that axis); same for Y.
- Smoothing per frame: `delta = (target − current) / (LAG_FACTOR × deltaTime)` with **LAG_FACTOR = 358.2**. (Note this makes the follow framerate-dependent in the original; reproduce the formula as-is to match feel.)
- Parallax/scenery layers offset relative to the camera (see §12.5).

---

## 10. (reserved)

*(Section intentionally left as a placeholder so later numbered references stay stable.)*

---

## 11. Screens, Navigation & Levels

### 11.1 Boot flow

On launch the game preloads sounds and the pixel font, initializes shaders, builds the level classes, selects the first level, and shows the **Main Menu**. (The original gates a dev level-editor and an "instant restart into the last level" behind debug flags; **neither ships** in this rebuild.) A **TitleScreen** exists in the original but is **off the default boot path** — the game boots directly to the Main Menu. The rebuild does the same; the title screen is out of scope unless listed as future work.

### 11.2 Screen-by-screen

All UI text uses the **SF Pixelate** pixel font (uppercase-only glyph set). Each scene is full-screen and transitions via a loading screen where noted.

**Main Menu** (first screen)
- **Backdrop:** full-screen vertical gradient (5 stops): (0.69,0.81,0.81) → (0.60,0.71,0.63) → (0.23,0.54,0.47) → (0.18,0.46,0.58) → (0.06,0.24,0.27) (teal→green→deep blue).
- **PLAY button:** a 50 × 50 dark-green (0.0,0.4,0.0) square centered on screen, with its "PLAY" label just below it.
- **MORE LEVELS button:** a text button (black text) near the bottom.
- **Selected-level name label:** the currently selected level's name, near the top (if any).
- Interactions: **PLAY** (on release) → start the selected level; **MORE LEVELS** (on release) → Level Select.
- Loading screen used when entering: solid **white**.

**Level Select Menu**
- Shows **one world at a time** as a grid of numbered level buttons.
- **Backdrop:** 5-stop gradient (0.72,0.46,0.24) → (0.99,0.80,0.51) → (0.60,0.72,0.84) → (0.26,0.47,0.62) → (0.09,0.15,0.25) (brown→sand→blue→navy).
- **Level buttons:** 50 × 50, one per level in the world; label is the **per-world** index zero-padded to 3 digits (`001`, `002`, …). The grid fills bottom-up, left-to-right, within a usable area of 95% width × 80% height, with 6-point minimum spacing. Tapping a button (on release) selects that level and returns to the **Main Menu** (it does not jump straight into the level).
- **NEXT / PREVIOUS buttons:** shown top-right / top-left when another world exists; switch the displayed world.
- **Title label:** the world's name near the top.
- No loading screen (instant scene swap).

**Level Scene** (gameplay)
- Builds the level, sets up the camera, parallax, and scenery; shows a **Pause button** at the **bottom-left** (an 80 × 80 touch area with a small semi-transparent white "❚❚" icon). Animates the level's **title label** in from the top, then fades it out (slides down over ~0.5 s, holds, fades over ~2.5 s, removes).
- Gameplay touch is forwarded to the level (press → on-touch-down, release/cancel → on-touch-up). See §4.
- On reaching the goal: destroy the level and load the **next** level (or return to Main Menu after the last). On death: respawn at the start (no screen).
- Loading screen used when entering: an **orange (1.0,0.75,0.2)** background with a **progress bar** (light-blue (0.5,0.75,1.0), 80% width × 60 tall, anchored left, near 80% screen height) that fills as the level's terrain/scenery meshes build over several frames. Fade-out 1.0 s.

**Pause Menu** (overlay on the Level Scene, not a separate scene)
- A full-screen semi-transparent grey (0.4,0.4,0.4,0.6) overlay.
- **Level title label** at top.
- **RESUME button** (grey (0.25,0.25,0.25)) → close the overlay and unpause.
- **QUIT button** → destroy the level and return to the Main Menu.

### 11.3 Complete navigation flow

```
App launch
  └─ Main Menu (selected level = level #1)
       ├─ PLAY ───────────────► Level Scene (selected level)
       └─ MORE LEVELS ────────► Level Select (current world)

Level Select (one world at a time)
  ├─ level number button ──► select level ──► Main Menu
  ├─ NEXT (if exists) ─────► next world ──► Level Select
  └─ PREVIOUS (if exists) ─► prev world ──► Level Select

Level Scene (playing)
  ├─ Pause button ──► Pause Menu overlay
  │       ├─ RESUME ─► resume Level Scene
  │       └─ QUIT ───► Main Menu
  ├─ death / fall out of bounds ──► respawn at start (same level)
  └─ reach goal ──► next level  (or Main Menu after the last level)
```

There are **no** win/lose/score/level-complete/game-over screens.

### 11.4 Level format & authoring

Each level in the original is a class that extends a base `Level`, whose constructor declares the level's `width`, `height`, `startLocation`, and `goalLocation`, then issues a sequence of imperative `add*` calls to place elements. Levels are **procedural code**, not declarative data. A canonical example:

```
class LevelBasic extends Level {
  constructor() {
    width = 320; height = 140;
    startLocation = (40, 100); goalLocation = (280, 40);
    base.constructor(width, height, startLocation, goalLocation);
    addBrickWithCorners(0, 0, 320, 20);      // floor
    addBrickWithCorners(0, 20, 20, 140);     // left wall
    addBrickWithCorners(300, 20, 320, 140);  // right wall
  }
  static getName() { return "..." }   // uppercase display name
}
```

A level contains: **dimensions** (the world rectangle, bottom-left origin), **start & goal** points (auto-creating the markers + camera), a sequence of **element placements** (§7), an optional uppercase **display name**, and an optional **scenery build** step (decorative metaballs/trees/grass — §12).

**Porting requirement:** the rebuild must consume this **old, id-less authoring API** exactly (it is the real content of all level files), translating each level's Squirrel constructor into an equivalent in the rebuild's language while preserving every coordinate, size, angle, timing, and call order. (The committed original `Level.nut`/editor were mid-migration to a newer id-based API the level files were never converted to — ignore that newer API; the id-less form is ground truth. Internal element ids, where needed, are generated by the engine.) See §14.4 for the porting approach.

### 11.5 The 49 shipping levels (3 worlds)

Exactly these levels ship, in these worlds, in this order. Progression is **linear across the concatenation** of all three worlds (finishing the last INTRO level loads the first CONCEPTS level, etc.; finishing the last DECENT LEVELS level returns to the Main Menu). Per-world button numbering restarts at 001 in each world.

**World 1 — "INTRO" (16):** RampUpIntro, RampUpGapOne, RampUpGapTwo, RampUpDropTurn, RampUpFlatTurn, RampUpFlatTurnGap, RampUpPlatform, RampUpTurnPlatform, RampUpFallTurnGap, RampUpFallTurnPlatform, RampUpCrossingOne, RampUpCrossingTwo, RampUpCrossingThree, RampUpSpikes, RampUpSpikesTwo, RampUpSpikesFive.

**World 2 — "CONCEPTS" (15):** RampUpLearnToSwimOne, RampUpJumpers, RampUpStickiness, RampUpFunSeven, RampUpHotLavaCrossing, GumOne, RampUpFunThirtyFour, RampUpAmphibious, RampUpFunTwentyEight, RampUpSimpleStuffTwo, RampUpStuffThree, RampUpFunEighteen, RampUpFunFive, RampUpFunTwentyFive, RampUpMix.

**World 3 — "DECENT LEVELS" (18):** RampUpFunSeventeen, GumTwo, GumThree, GumFour, GumFive, GumSix, RampUpFunThree, RampUpFunFour, RampUpFunSix, RampUpBumEight, RampUpFunEight, RampUpFunTen, RampUpFunSixteen, RampUpFunNineteen, RampUpFunTwenty, RampUpFunTwentyOne, RampUpFunTwentyFour, RampUpFunTwentySix.

Every shipping level must have an uppercase display name (the original asserts this for active levels). The remaining ~200 dormant level files in the original are **out of scope**.

### 11.6 Progression & persistence

- **No locking / no unlock gates:** every world and every level button is always selectable.
- **No persistence:** the original saves nothing — no progress, no furthest level, no settings. On every launch it starts fresh at the Main Menu with level #1 selected and world #1 shown. The rebuild matches this (persistence is listed as optional future work in §16).

---

## 12. Visual Style & Rendering

### 12.1 Overall art direction

Burj's signature look is **organic, blobby terrain that appears to be "made of fruit."** Nothing is drawn as a hard rectangle. Terrain (bricks, walls, lava, sticky surfaces) is rendered as **metaball blob fields** baked into an **elevation (height) map**, then **lit per-pixel** with a normal derived from that height map, then **skinned with photographic fruit textures**. The player cat shares the soft blobby aesthetic via its own jelly shader. UI is retro pixel-font text over solid/gradient backdrops. Mood is soft, rounded, slightly surreal.

**Draw ordering** is CPU-determined (not depth-buffered): the scene graph is walked depth-first with children sorted by an integer z-index per parent; a separate signed "global z" splits into negative / zero / positive buckets (negative and positive are stable-sorted by global-z, the zero bucket preserves traversal order). Default blending is standard source-over alpha. Reproduce this ordering so overlapping elements stack identically.

**Level layer z-order (bottom→top):** backdrop (10), rendered terrain layer (20), elements (30), cursor/cat (40), start marker (50), goal marker (60), zones (70), foreground scenery (80), pause menu (90). Terrain scenery sub-layers render in the order: background-scenery → lava → sticky → normal → foreground-scenery.

### 12.2 The metaball terrain pipeline (two passes)

For each **40 × 40** terrain grid cell:

1. **Elevation pass** (a "metaball distance" fragment shader rendered to an offscreen texture): the cell's metaball positions/sizes are provided as inputs; the shader sums radial falloff fields (effective radius = size × **1.8**, falloff `pow(max(1 − (d/r)², 0), 5.0)`), thresholds visibility at **0.15**, and outputs a height value (packed into RGB) with **antialiased** soft edges (smoothstep over [0.0, 0.05]).
2. **Lighting pass** (a "brick lighting" fragment shader): samples the elevation map, derives a surface normal from neighbor-pixel height differences (finite-difference, strength ~0.006), computes a single directional light dot-product, multiplies by the tiled **fruit texture**, applies a gamma/tone curve, and composites into the level-sized terrain buffer. The composited buffer is drawn as one large image.

**Default lighting:** ambient (0.02,0.02,0.02) (near-black, high contrast), white light, light direction (0, 0.5, 1) (slightly up, mostly toward the viewer), gamma 0.46, image texture scale 2.0, fruit texture wrapped (tiled).

**Metaball types → fruit skins:**
| Type | Fruit texture | (editor indicator color) |
|---|---|---|
| NORMAL | orange-flesh image | (0.2,0.4,0.85) blue |
| LAVA | tomato-flesh image | (0.95,0.6,0.55) salmon |
| STICKY | kiwi-skin image | (0.43,0.42,0.38) grey |

Metaballs are scattered over each brick rectangle using **Halton low-discrepancy sequences** (one per axis) for even, non-gridded coverage (density ~1.5, radius jittered ×[0.8, 1.2]). In the original this scatter was generated by the editor and serialized; in the rebuild the same scatter can be generated procedurally from each brick's rectangle at load time using the Halton approach so terrain looks equivalent.

### 12.3 The cat (player) shader

The cat is a **3 × 3-vertex (9 vertices → 8 triangles) mesh** drawn with a dedicated "cat body" fragment shader, not a metaball. Its look:
- **Soft circular alpha:** `alpha = smoothstep(0.5, 0.45, distanceFromCenter)` — the square mesh renders as a soft round blob.
- **Iridescent internal gradient with a 16-spoke shine ripple:** `brightness = sin(16 × angle) × clamp(distFromCenter × 4 − 0.125, 0, 2)`, then
  - `r = mix(0.53, 0.95, y) × (1 + 0.03 × brightness)`
  - `g = mix(0.35, 0.9, clamp(y×2 − 1, 0, 1)) × (1 + 0.10 × brightness)`
  - `b = mix(0.9, 0.2, x) × (1 + 0.07 × brightness)`
  — bottom-left reads blue/purple, top reads warm cream; overall a multicolored jelly.
- **Compression warp:** a `compression` input blends squared/sine warps to fleshily squash the body on land/jump/bounce (impact-scaled, clamped to ±2).
- **Jelly wobble:** the inner vertices drift toward fresh random targets every 0.34–1.36 s (max displacement 0.0625), with volume-preserving stretch.
- Final color is the shader color × the per-vertex/tint color (white normally, pale cyan (0.7,1.0,1.0) with wings, half-opacity when engulfed).

Because Flutter supports custom **fragment** shaders but not custom vertex shaders, the per-vertex animation (wobble, squash, trunk sway, neighbor-UV precompute) must be computed CPU-side in the mesh geometry and passed via `drawVertices` (positions + UVs + per-vertex colors), with the fragment logic ported to fragment programs. See §14.3.

### 12.4 Sky & background

- **Flat gradient sky:** a vertical gradient, default top (0.9,0.94,1.0) (pale blue) → bottom (0.4,0.45,0.5) (slate); rendered fixed to the screen (parallax rate 0).
- **Textured/cloud sky (optional shader):** a vertical gradient plus perspective-projected drifting clouds (cloud mask from a texture's red channel; clouds slowly drift and recede toward a horizon). Default top cyan, bottom blue, white clouds.
- **Parallax:** background and foreground hold ordered parallax layers. A layer's offset is `(parallaxRate − 1) × cameraOffset`, so rate 1.0 = locked to the world and rate 0.0 = locked to the screen (infinitely far). Foreground layers draw above the playfield.
- Note: shipping levels mostly leave backgrounds at defaults (sky/parallax content was editor-authored data); reproduce the defaults and the parallax mechanism.

### 12.5 Scenery: grass, trees, plants

- **Grass:** a fragment shader procedurally generates ~20 blades across with jittered heights as an elevation map (then lit), skinned with a grape-leaf texture (texture scale 1.5, layer opacity 0.9), drawn in the foreground.
- **Simple tree trunk:** a shader makes a rounded vertical column (bulging center), skinned with a coconut-skin texture, tapering top/bottom.
- **"Nutty" trees (animated):** a swaying trunk (top vertices sway sinusoidally) + a dome/sphere-shaped foliage canopy (its own shader), skinned with durian-skin (trunk) and tomato-leaf (foliage). **Wind sway:** a sine drives trunk rotation (±3°), foliage horizontal scale (±0.04) and X offset (±4 points), with per-tree variety (trunk W 10–15, H 50–90, skew 2–5, sway period 5–7.5 s, foliage W 30–60, H 30–40) seeded by a Halton sequence.

### 12.6 Fonts & text

- The only font is **SF Pixelate** (`sfpixelate.ttf`, present in the original's resources), used at size 20, **uppercase letters + digits + limited punctuation only** (glyph set `" .0123456789+-ABCDEFGHIJKLMNOPQRSTUVWXYZ;,'?!"`). All UI text is uppercase. The original bakes a glyph atlas at load; the rebuild can simply use the TTF directly with crisp (non-smoothed) rendering to preserve the pixel look. Reuse the original `sfpixelate.ttf` asset.

### 12.7 Color palette quick reference

| Element | Color |
|---|---|
| Cat normal tint | (1,1,1,1) white |
| Cat wings tint | (0.7,1.0,1.0,1) pale cyan |
| Title backdrop (if used) | (0.30,0.10,0.05,1) dark maroon |
| Sky top / bottom (default) | (0.9,0.94,1.0) / (0.4,0.45,0.5) |
| Ambient light / light dir / gamma | (0.02,0.02,0.02) / (0,0.5,1) / 0.46 |
| Brick base (green) | (0.25,0.45,0.25,1) |
| Brick deadly (red) | (0.8,0,0) |
| Brick sticky (grey) | (0.2,0.2,0.2) |
| Brick bouncy (purple) | (0.35,0.25,0.45) |
| Brick springy (orange) | (0.85,0.45,0.25) |
| Wings power-up (blue) | (0,0.5,1) |
| Level world background | (0.0,0.1,0.0) |
| Main-menu / level-select gradients | see §11.2 |
| Loading: title peach / menu white / level orange bg + light-blue bar | (1,0.9,0.75) / white / (1,0.75,0.2) + (0.5,0.75,1) |
| Pause overlay / buttons | (0.4,0.4,0.4,0.6) / (0.25,0.25,0.25) |

### 12.8 Art assets — the missing fruit textures (action required)

The original references these fruit textures, but **they are not present in the repo** (only an unused `galaga@1x.png` is): `apple_skin`, `orange_filling_a`, `tomato_filling`, `kiwi_skin`, `grape_leaf`, `coconut_skin`, `durian_skin`, `tomato_leaf`. **Per Aaron's decision, the rebuild will source or recreate fruit photo textures** approximating these (cut-fruit flesh / skin photography) so the "made of fruit" look matches as closely as possible. These should be seamless-tileable (they are sampled with wrap/repeat). The `sfpixelate.ttf` font and the `.wav` sound files **are** present and should be reused as-is. (`galaga@1x.png` is unused and can be ignored.) The `@1x` suffix is the original's density convention; in Flutter use the standard asset-resolution mechanism instead.

---

## 13. Audio

- Backend: a sound-effects engine (no music). The original plays **one-shot WAVs** with overlapping playback allowed, a single global effects volume (default full), and no looping/pitch/pan. Reuse the original `.wav` files unchanged.
- The 14 WAV assets present: `jump`, `burn`, `bump`, `goal`, `stuck`, `land`, `charge`, `enter_cannon`, `cannon_shoot`, `grow_wings`, `flap`, `open_level`, `thtyww`, `alien_liftoff`. (`alien_liftoff` and `stuck` are present but the shipped code never plays them; `stuck` is preloaded but unused.)

**Event → sound map (reproduce exactly):**

| Event | Sound |
|---|---|
| Cat sticks to a surface (land) | `land.wav` |
| Charged jump (hold-release) | `jump.wav` |
| Normal hop (tap) | `open_level.wav` |
| Turn-in-place (swipe while standing) | `thtyww.wav` |
| Charge begins (held ≥ 0.2 s) | `charge.wav` |
| Bounce off wall/floor/ceiling, springy, bouncy | `bump.wav` |
| Death (deadly / out of bounds / crushed) | `burn.wav` |
| Reaching the goal (win) | `goal.wav` |
| Entering a cannon | `enter_cannon.wav` |
| Firing from a cannon; gun/bullet spawn | `cannon_shoot.wav` |
| Picking up wings | `grow_wings.wav` |
| Flapping wings | `flap.wav` |

Preload all of these at startup (the original preloads 12 of the 14). Sounds must trigger on exactly these events to feel like the original.

---

## 14. Architecture (high-level)

> Per project convention this section names frameworks/packages and explains major decisions and reasoning. It deliberately contains **no code and no concrete data model** — those are the implementer's to decide.

### 14.1 Stack

- **Flutter 3.44.1** (latest stable; pinned via **FVM** in `.fvmrc`). macOS desktop target; structured to also support a future web build.
- **State management:** `flutter_riverpod` (latest stable from pub.dev — confirm at build time).
- **Routing/navigation between scenes:** `go_router` (latest stable) for the menu↔level scene navigation. (Gameplay itself is a single render surface; routing is for the screen flow.)
- **Theming:** `theme_tailor` / `theme_tailor_annotation` (latest stable) for the (small) themed UI surface — the menus and pixel-font text styles.
- **Local persistence (if/when added):** `shared_preferences` — but note the original persists nothing, so this is unused in v1 (reserved for optional future settings like a mute toggle).
- **Audio:** `flutter_soloud` (3.5.4) for low-latency overlapping one-shot sound effects.
- **Rendering:** Flutter's `CustomPainter` / `Canvas` with `drawVertices` for meshes, and `FragmentProgram` for the GLSL fragment shaders (see §14.3). Real-time updates are driven by a `Ticker` (see §14.2).
- **No Squirrel runtime, no Box2D, no OpenGL host.** The original's Squirrel scripts and ObjC++/OpenGL engine are the *reference*, not a dependency. All gameplay logic is reimplemented natively in Dart; all rendering is reimplemented with Flutter's canvas + fragment shaders. (Box2D was wrapped by the engine but unused by burj, so it is irrelevant; the cat's custom swept-AABB physics is ported instead.)
- **Styling:** use Flutter's Material widgets sparingly for window scaffolding only; **do not ship a default Material look** — the game has its own distinct theme (pixel font, custom gradients, the blobby art). The play surface is fully custom-drawn, not Material widgets.

### 14.2 Game loop & timing

A single `Ticker` drives a **variable-timestep** loop: each tick computes the real elapsed delta, clamps it to **0.25 s**, and runs update → render (render reads current state). Large deltas are subdivided (up to ÷10) for stable physics. This mirrors the original's update model (variable timestep with a large-spike guard; no fixed-step accumulator). Keeping this model matters because the camera lag and some timings are framerate-sensitive in the original.

### 14.3 Rendering & shader strategy

- **Fragment shaders:** port each original GLSL fragment shader (cat body, metaball-distance/elevation, brick lighting, textured sky, grass, tree trunk, animated foliage) to Flutter's fragment-shader format (GLSL `.frag` declared in `pubspec.yaml`, loaded via `FragmentProgram`, applied via `Paint.shader`). Keep the math identical.
- **Vertex animation:** Flutter has no custom vertex shaders, so anything the original did in a vertex shader (the cat's 3×3 wobble, the swaying tree trunk's top vertices, the brick-lighting neighbor-UV precompute) must be computed on the CPU in Dart and supplied through `drawVertices` (positions/UVs/colors) — the elevation/lighting fragment passes then run as fragment programs.
- **Two-pass metaball terrain:** render the elevation pass to an offscreen `ui.Image` (record a picture that draws the metaball-distance shader, rasterize to an image), then feed that image as a sampler to the lighting pass. Cache the composited terrain image per level (rebuilt over several frames to drive the loading progress bar, as the original does).
- **Coordinate mapping:** all drawing happens in the game's bottom-left/Y-up/320×480 space; a single transform converts to Flutter's top-left/Y-down canvas. The same inverse transform converts pointer events to game space (§2.3). These must be the exact inverse of each other.
- **Draw order:** reproduce the original's scene-graph + z-bucket ordering (§12.1).

### 14.4 Level porting

The 49 shipping levels are translated from their Squirrel constructors into equivalent Dart level definitions that call the **same id-less authoring API** (§7, §11.4) with **identical coordinates, sizes, angles, timings, and call order**. The cleanest approach is a faithful 1:1 transliteration of each level's constructor (the calls are simple `add*` sequences). Preserve each level's `width`/`height`/start/goal/name. The element-authoring API, base level behavior, movement descriptors, and scenery hooks form the small "engine" the levels run on.

### 14.5 Suggested module structure (guidance, not prescriptive)

- **core/coordinate space & transform**, **game loop/ticker**.
- **engine:** entity/element base, the element catalog (§7), the swept-AABB collision detector, physics zones, camera, movement descriptors, level base + authoring API.
- **levels:** the 49 ported level definitions + world/collection grouping.
- **render:** custom painters, the fragment-shader wrappers, the metaball terrain builder, scenery/sky/parallax, the cat renderer, the font/text rendering.
- **audio:** the SFX manager (preload + play) over `flutter_soloud`.
- **scenes/UI:** Main Menu, Level Select, Level Scene + Pause overlay, loading screens, buttons — wired with `go_router` + `riverpod`.

The architecture intentionally separates the deterministic simulation (engine + levels) from rendering and from the UI shell, so the simulation can be made bit-faithful to the original independently of the Flutter presentation.

---

## 15. Constraints (including negative constraints)

These are requirements; several are explicit "do NOT" constraints implied by "play exactly as the original."

1. **Exact coordinate system:** bottom-left origin, Y-up, points, default 320 × 480 logical play area, default center anchor, degrees CCW rotation. Everything must lay out and hit-test in this space (§2). This is the top priority.
2. **Exact pointer→game-space mapping:** including the Y-flip and scale/letterbox removal, so every click maps where a touch did in the original (§2.3).
3. **Exact sound effects:** reuse the original `.wav` files and trigger them on exactly the events in §13, with overlapping one-shot playback.
4. **Exact physics feel:** reproduce all tuning constants and formulas (§5, §6, §8, §9), including the framerate-sensitive camera lag and the swept-AABB resolution and crush/push rules.
5. **Window ~ iPhone portrait:** 320 × 480 logical, shown ~2× (≈640×960), fixed 2:3 aspect.
6. **No accounts, no network, no analytics, no monetization.**
7. **No persistence** (no saved progress/settings) — matches the original. (Optional future work only.)
8. **No win/lose/score/level-complete/game-over screens** — winning advances instantly; dying respawns instantly.
9. **No level locking / no unlock gates** — all worlds and levels are freely selectable.
10. **No level editor** — it was a dev-only tool behind a debug flag and does not ship.
11. **No TitleScreen on the boot path** — boot directly to the Main Menu (the title screen is out of scope / future work).
12. **No default Material styling** — the app must have its own distinct theme (pixel font, custom gradients, blobby art); Material widgets only for window scaffolding.
13. **No Box2D, no Squirrel runtime, no OpenGL** — reimplement natively in Dart/Flutter; the originals are reference only.
14. **Reuse original assets where present:** `sfpixelate.ttf` and all `.wav` files. The fruit textures must be sourced/recreated (§12.8).
15. **No debug-only behaviors shipped:** the original's debug keys (teleport/travel/flip/toggle-wings/move-start/reset) and debug-flag launch modes are not part of the shipping game.

---

## 16. Open Questions / Future Work (out of scope for this version)

- **Fruit textures sourcing:** the specific images will be sourced/recreated (Aaron's decision). Final selection/look is a creative task to finalize during the build; the spec fixes only *which fruit maps to which surface type* (§12.2/§12.8).
- **TitleScreen:** present in the original but unused; could be added on the boot path later (dark-maroon backdrop, "BURJ" label, tap to continue). Out of scope now.
- **The ~200 dormant levels:** could be triaged and added as more worlds later. Out of scope now.
- **Persistence:** remembering the furthest level, selected world, or a mute toggle (via `shared_preferences`) — not in the original; optional later.
- **Background music / mute UI:** the original has effect/background volume hooks but ships no music and no settings UI; optional later.
- **Web build & aaronbarrett.com embedding:** keep the build web-feasible, but web is not a target for this version.
- **Level editor:** intentionally omitted; could be revived later if Aaron wants to author new levels in-app.
- **Unused sounds (`stuck`, `alien_liftoff`):** present but never played in the shipped code; left unused unless Aaron wants to wire them up.
- **`MenuFirstWorld` alternate browser:** an alternate paginated level browser exists in the original but is unused; the grid-based Level Select is the shipping browser.

---

*End of specification.*
