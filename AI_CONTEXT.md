# AI Context

Project:
RE-LEAF: IDLE FANTASY

Engine:
Godot 4.x

Genre:
Cozy Idle Farming

Read first:

- GAME_SPEC.md
- ARCHITECTURE.md
- ROADMAP.md
- TASKS.md

Rules:

- Never rewrite the project.
- Refactor existing systems.
- Reuse scenes and scripts.
- Preserve folder structure.
- One feature per session.
- Follow Godot 4 best practices.

Current Phase: 6 — Heart Tree System
Previous Phase: 5.5 — Farming Polish (completed)
- Growth_stages array on PlantData for multi-stage plant visuals
- _process() cycles sprite by growth progress (0–100%)
- ProgressBar below plot shows real-time growth %
- Better interaction hints (plant name, %, harvest LE amount)
- Placeholder effects via EffectRect overlay (+ tweens)
- CooldownTimer (0.5s) prevents interaction spam
- Magic Sapling: Seed1 → Grass → TeaLeaf → Spark
- Bloomweed: SeedBig1 → Branch → LeafPink → Honey

Next: Heart Tree upgrades, essence costing, production multiplier.