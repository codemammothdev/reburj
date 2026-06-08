---
description: Turn a voice-dump markdown file into an exhaustive docs/spec.md, then generate the Claude Design prototype prompt, the Claude Code build prompt, and project scaffolding.
argument-hint: [path-to-voice-dump.md]
---

# Voice Dump → Spec → Build Pipeline

You are helping **Aaron Barrett** (software engineer) turn a rough, dictated "voice dump" into a complete app-development kickoff package. Aaron speaks his ideas into a transcription app while walking, so the input is long, disorganized, and stream-of-consciousness. Your job is to extract a crystal-clear product vision from it and produce everything needed to design and build the app.

The voice dump to work from is here: **$ARGUMENTS**

If `$ARGUMENTS` is empty, ask Aaron for the path to the voice-dump markdown file (or tell him to attach it with `@`) and stop until he provides it.

Work through the phases below **in order**. Do not skip the clarifying-questions checkpoint.

---

## Phase 1 — Ingest and analyze the voice dump

1. Read the voice-dump file at the path above in full. If it was attached inline instead of by path, use the attached content.
2. Build an internal model of:
   - The app's **purpose** — what task it helps the user accomplish, and how.
   - Every **screen** Aaron describes, every **element** on each screen, and every **state** each screen and element can be in. He tries to enumerate these exhaustively; capture all of them.
   - Any screens or flows he explicitly leaves **unspecified / to be decided later** — note these as open items, do not invent them.
   - The intended **platform and stack**, and how strongly he specified it (see Phase 2).
   - Whether the app needs **AI inference** (see the OpenRouter section).
   - Tone, copy, visual style, animation, sound, and any explicit "do NOT do X" constraints. Aaron's negative constraints are as important as his positive ones — honor every one.
3. Treat the voice dump as the primary source of truth for intent. It will be disorganized; reorganize it in your head, do not lose detail.

## Phase 2 — Determine the stack

Pick the stack using this decision order, and state which branch you took:

- **If the voice dump names a stack, follow it.** Honor explicit framework/package/platform choices exactly.
- **If it names a non-Flutter web app** (or just "web app" with web-style requirements), default to **Next.js (latest version)** with: TypeScript, Tailwind CSS, shadcn/ui, Supabase, Clerk, Vercel — unless the dump says otherwise. Aaron is less experienced on the web, so lean on popular, well-documented choices.
- **Otherwise default to a Flutter Web demo app** intended to be embedded on **aaronbarrett.com** (Aaron's personal site, built with Astro, where he showcases AI demos). The app should build cleanly to web and be embeddable in an iframe.

### Flutter conventions (apply whenever the stack is Flutter)
- Use the **latest stable Flutter**. Web-search `flutter.dev` / `pub.dev` to confirm the current version before writing the spec; never assume.
- Preferred packages (use unless the dump calls for something else). Look up the **latest version of each on pub.dev** and record it in the spec:
  - `shared_preferences` — local persistence. Aaron avoids databases unless a feature truly needs one; default to `shared_preferences`.
  - `riverpod` — state management.
  - `go_router` — navigation/routing.
  - `theme_tailor` — theming.
  - `flutter_soloud` — only if the app uses sound effects.
- **Styling:** use widgets from the `material` package, but do **not** ship default Material Design styling. Give the app its own clean, simple, distinct theme so it doesn't look like a stock "first Flutter app." Describe this custom theming direction in the spec.

### Web conventions (apply whenever the stack is Next.js / other web)
- Use the **latest version** of the framework — web-search to confirm before writing the spec.
- Default companion stack: TypeScript, Tailwind CSS, shadcn/ui, Supabase, Clerk, Vercel, adjusted to the dump.

### OpenRouter / AI inference (apply whenever the app calls an LLM)
Aaron uses **OpenRouter** for AI inference. Web-search the **current OpenRouter API docs** before writing the spec, and:
- **Never hardcode model or provider identifiers, and never use outdated ones.** Specify that the app **queries OpenRouter at runtime for the live list of models and their pricing** rather than baking in a static list.
- **Bring-your-own key:** unless the dump says otherwise, the app lets the user enter their own OpenRouter API key, stored via `shared_preferences` (Flutter) or the appropriate secure/local store (web) plus a server-side `.env` pattern where relevant. If the user triggers an AI feature before entering a key, route them to the key-entry screen.
- **Pricing transparency:** show each model's pricing in the model-selector UI, and after any call (or series of calls), display the cost breakdown and the total — show the math, not just a number.
- For web apps, keep keys out of source: use a `.env` file, document it in `.env.example`, and never commit real keys.

## Phase 3 — Research exhaustively (web search)

Before writing anything, use your web-search tool to learn everything useful about this specific app. Do not rely on memory for anything that changes. At minimum, research:
- **The domain** the app covers (e.g. if it's a crossword app, the relevant file formats and interaction conventions; if it's a shader app, the relevant shader runtime conventions; etc.). If the dump references existing products or formats ("works like the NYT crossword," "ShaderToy uniforms," "PUZ format"), look those up thoroughly and capture the exact details in the spec.
- **Latest versions** of the framework and every package/library you plan to name (pub.dev for Flutter, npm for web).
- **The OpenRouter API** (current endpoints, the models/pricing listing, auth) if the app uses AI.
- Any other technology, standard, or convention the app depends on.

Cite what matters in the spec so a developer can verify it. Prefer official/primary sources.

## Phase 4 — Clarifying questions (CHECKPOINT — stop here)

After analyzing the dump and doing your research, ask Aaron clarifying questions about anything that is unclear, underspecified, or where you had to guess. Then **stop and wait for his answers. Do not write the spec yet.**

- Group questions by topic and number them so they're fast to answer.
- For each, offer a sensible default he can accept in one word, so he isn't forced to type long replies.
- Cover gaps in: flows/screens he left open, edge cases and error states, data persistence, platform specifics, visual/tone decisions, and anything your research surfaced that he didn't address.
- Keep going (re-ask) until you have a **complete and unambiguous** understanding of what to build. Only proceed once Aaron signals he's done answering.

## Phase 5 — Write `docs/spec.md`

This is the most important deliverable. Create `docs/spec.md` as an **extremely detailed, exhaustive product and developer specification** that a developer could follow to build the entire app with no further questions. Requirements:

- **Product completeness:** describe every screen, every element on every screen, and every state each can display, plus exactly how each behaves from the user's perspective — at a low level, with nothing left ambiguous. Describe each feature's behavior precisely.
- **Architecture, high-level only:** name the specific frameworks, packages, and libraries (with the latest versions you confirmed), and explain the high-level architecture and the reasoning behind the major architectural decisions so Aaron understands why. **Do not include any code or code snippets. Do not specify the data model or other concrete implementation details** — leave all implementation decisions to the developer.
- **Honor every constraint** from the dump, including the negative ones ("no splash screen," "no account system," "no haptics," etc.).
- **Stack section** reflecting Phase 2, including the OpenRouter behavior (runtime model+pricing fetch, BYO key flow, cost display) when AI is used.
- **Open questions / future work** section listing anything Aaron deferred (stubbed/placeholder features, screens to be designed later), clearly marked as out of scope for this version.
- Begin with a short overview (purpose, target user, platform), then a screen-by-screen walkthrough, then architecture, then constraints, then open items. Use clear headings and prose; this is a reference document, so favor thoroughness over brevity.
- Author: Aaron Barrett.

## Phase 6 — Write the Claude Design prototype prompt

Create `designs/claude-design-prompt.md` containing a ready-to-paste prompt for **Claude Design** (Aaron's tool for generating HTML UI prototypes). It should:
- Tell Claude Design that `spec.md` is attached/dropped into the project and is the source of truth.
- Ask it to produce an **HTML prototype** of the app's most important screens, following the spec's screens, states, elements, visual style, and tone.
- Tell it the prototype does **not** need to be functional — the goal is to prove out layout, flows, and high-level design before implementation.
- Encourage genuinely distinct design directions rather than minor variations on one idea, and ask it to flag anything in the spec that's visually unclear.
- Note that Aaron will export the result as a zip and drop it into `designs/prototype/`.

## Phase 7 — Write the Claude Code build prompt

Create `docs/claude-code-build-prompt.md` containing a ready-to-paste prompt for a **fresh Claude Code session** that will build the whole app. It should instruct that session to:
- Read `docs/spec.md` **carefully and completely** and confirm it understands exactly what to build.
- Use the HTML prototype in `designs/prototype/` as the guide for visuals and UI/UX, and use `docs/spec.md` as the source of truth for everything else.
- Use the latest framework/package versions named in the spec (and re-verify them).
- Ask Aaron clarifying questions until it has a complete, exhaustive understanding, then build the entire app.
- For Flutter web demos: build to web cleanly and keep it embeddable on aaronbarrett.com (consider `flutter build web`, an appropriate `--base-href` for embedding, and an iframe-friendly layout).
- For AI apps: implement the OpenRouter behavior from the spec (runtime model+pricing fetch, BYO key with `shared_preferences`/`.env`, routing to key entry when unset, per-run cost display) and keep keys out of version control.

## Phase 8 — Scaffold the project (helpful extras)

Set up the surrounding project so Aaron can go straight to designing and building. Do these unless he opts out:
- Create the directory structure: `docs/` (with `spec.md` and `claude-code-build-prompt.md`), `designs/` (with `claude-design-prompt.md`) and an empty `designs/prototype/` for the exported prototype.
- Write a stack-appropriate `.gitignore` (for Flutter: `.dart_tool/`, `build/`, `.env`, etc.; for web: `node_modules/`, `.next/`, `.env*`, etc.). Always ignore `.env`.
- If the app uses OpenRouter/AI, add a `.env.example` documenting the expected keys (e.g. `OPENROUTER_API_KEY=`), and never write a real key anywhere.
- Write a starter `README.md` (app name, one-line purpose, stack, and how to run it).
- Write a project `CLAUDE.md` at the repo root capturing Aaron's conventions and the workflow (spec is source of truth, prototype guides visuals, OpenRouter behavior, no default-Material styling for Flutter), so future Claude Code sessions inherit the context.
- Initialize a git repo and make an initial commit of the scaffolding and `spec.md` (do not commit `.env`).

## Finish

End your turn by:
1. Confirming the files you created and their paths.
2. Pasting the **Claude Design prompt** and the **Claude Code build prompt** directly into the chat so Aaron can copy them immediately.
3. Listing any open questions still parked in the spec's future-work section.
