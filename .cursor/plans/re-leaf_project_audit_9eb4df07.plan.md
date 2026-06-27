---
name: RE-LEAF Project Audit
overview: "Complete read-only audit of the existing Godot 4.6 \"Releaf Valley\" Udemy RPG template before transforming it into RE-LEAF: IDLE FANTASY. No code changes — this document maps what exists, what can be reused, what should be deprecated, and the recommended build order."
todos:
  - id: confirm-audit
    content: User confirms audit report; no code changes until approved
    status: pending
  - id: phase1-strip-combat
    content: "Phase 1: Remove combat from town.tscn (EnemyZones, skill hotbar wiring)"
    status: pending
  - id: phase1-refactor-player
    content: "Phase 1: Refactor player.gd + FSM to Luma movement only (Idle/Walk)"
    status: pending
  - id: phase1-simplify-hud
    content: "Phase 1: Simplify HUD — hide RPG panels, add Essence/Heart Tree placeholders"
    status: pending
  - id: phase1-rename-project
    content: "Phase 1: Rename project to RE-LEAF: IDLE FANTASY in project.godot"
    status: pending
  - id: update-tasks-md
    content: Mark audit checklist items complete in docs/TASKS.md
    status: pending
isProject: false
---

# RE-LEAF: Initial Project Audit Report

**Status:** Read-only audit complete. No files were modified.

**Source of truth for target game:** [docs/GAME_SPEC.md](docs/GAME_SPEC.md)

---

## 1. Current Project Summary

| Attribute | Current State |
|-----------|---------------|
| **Engine** | Godot 4.6 (`config/features=4.6`) |
| **Project name** | `"Releaf Valley"` (not yet renamed to RE-LEAF) |
| **Origin** | Udemy-style top-down action RPG template (`config/tags=udemy`) |
| **Main scene** | [scenes/town/town.tscn](scenes/town/town.tscn) (`uid://clfcg8bov343g`) |
| **Playable today** | Top-down combat RPG: move, click-select enemies, melee attack, 4 skill hotkeys, inventory/equipment/shop/craft/quest UI |
| **Target game** | Cozy idle farming — Luma restores Aetheria via trees, Life Essence, Heart Tree, Guardians |

**Gap:** The codebase is a functional RPG prototype with **zero farming, idle, Heart Tree, Guardian, or save systems**. Architecture docs ([docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)) describe the **target** hierarchy (Main → World, Player, HeartTree, FarmManager, UI, Camera2D, GameManager), not the current one.

```mermaid
flowchart LR
    subgraph current [Current Gameplay]
        Town --> Combat[Enemy Zones]
        Town --> RPG[Inventory / Shop / Quest]
        Player --> Attack[Melee + Skills]
    end
    subgraph target [GAME_SPEC Target]
        Main --> Farm[Farming Loop]
        Farm --> Essence[Life Essence]
        Essence --> HeartTree[Heart Tree]
        HeartTree --> Guardians[Guardians / Areas]
    end
    current -.->|Transform| target
```

---

## 2. Folder Overview

| Folder | Path | Contents | RE-LEAF relevance |
|--------|------|----------|-------------------|
| **autloads/** | [autloads/](autloads/) | 6 singleton scripts + 2 scenes | Core infrastructure — **note typo** (`autloads` vs `autoloads` in docs) |
| **scripts/** | [scripts/](scripts/) | FSM framework (3 files) | Reusable patterns |
| **scenes/** | [scenes/](scenes/) | 48 `.tscn` + ~35 `.gd` | Main content — heavily combat/RPG |
| **data/** | [data/](data/) | Resource class defs + ~35 `.tres` items | Data-driven pipeline — extend for seeds/crops/essence |
| **resources/** | [resources/](resources/) | `floor.tres`, `deco.tres`, 2 shaders | TileSets + transition/shine shaders |
| **Sprites/** | [Sprites/](Sprites/) | ~895 PNGs — full Japanese fantasy RPG pack | Rich placeholder library |
| **Audio/** | [Audio/](Audio/) | 38 OGG music, ~130 WAV SFX, 16 jingles | Ready but mostly unused |
| **docs/** | [docs/](docs/) | GAME_SPEC, ARCHITECTURE, ROADMAP, TASKS | Target design |

**Not present yet (per GAME_SPEC / ARCHITECTURE):** `FarmManager`, `HeartTree`, `SaveManager`, `ResourceManager`, `WorldManager`, `GuardianManager` scenes/scripts.

---

## 3. Scene Hierarchy

### 3.1 Main / World Scenes

| Scene | Purpose | Disposition |
|-------|---------|-------------|
| [scenes/town/town.tscn](scenes/town/town.tscn) | Main world: TileMap layers (Floor, Deco, House, Navigation), ShopInterior, HUD, 5 EnemyZones, 10 NPCs, portals, test loot | **Refactor** → becomes `Main`/`World` shell; strip combat zones and RPG NPC wiring |
| [scenes/town/portal.tscn](scenes/town/portal.tscn) | Area2D teleport with diamond fade | **Reuse** for area unlocks / biome transitions |
| [scenes/player/player.tscn](scenes/player/player.tscn) | CharacterBody2D + FSM (Idle/Walk/Attack) + Camera2D + combat weapon area | **Refactor** → Luma: keep movement/camera/anim; remove attack/weapon/enemy selection |
| [scenes/health_component/health_component.tscn](scenes/health_component/health_component.tscn) | Reusable HP component | **Deprecate for idle** (no combat HP needed initially); pattern reusable for tree health later |
| [scenes/drop_item/drop_item.tscn](scenes/drop_item/drop_item.tscn) | World pickup with shine shader → Inventory | **Reuse** → Life Essence / harvest drops |

### 3.2 Combat Scenes (Deprecate, do not delete yet)

| Scene group | Count | Purpose | Disposition |
|-------------|-------|---------|-------------|
| [scenes/enemy/](scenes/enemy/) | 6 enemy variants + base | Click-target AI enemies with FSM (Wander/Follow/Attack) | **Remove from main scene**; eventually **replace** with Guardian companions |
| [scenes/enemy/enemy_zone.gd](scenes/enemy/enemy_zone.gd) | 1 script | Timer spawner for enemies | **Deprecate** |
| [scenes/effects/skill_*.tscn](scenes/effects/) | 9 skill VFX + damage FX | Combat visuals | **Deprecate**; `skill_orb_plant.tscn` iconically closest to farming theme |
| [scenes/effects/damage_text.tscn](scenes/effects/damage_text.tscn) | Floating numbers | Combat feedback | **Deprecate**; pattern reusable for "+Essence" popups |

### 3.3 NPC Scenes

| Scene | Purpose | Disposition |
|-------|---------|-------------|
| [scenes/npc/npc_simple.tscn](scenes/npc/npc_simple.tscn) | Base NPC: click → dialogue → shop/craft/quest panel | **Refactor later** for tutorial/merchant guardians |
| 9 NPC variants | Different sprites | **Keep assets**; hide from prototype world |

### 3.4 UI Scenes

| Scene | Purpose | Disposition |
|-------|---------|-------------|
| [scenes/ui/dialogue_panel/](scenes/ui/dialogue_panel/) | Typewriter dialogue box | **Reuse** for tutorials / story beats |
| [scenes/ui/inventory_panel/](scenes/ui/inventory_panel/) | 30-slot grid + drag/drop | **Refactor** — seeds/tools later (inventory is backlog in GAME_SPEC) |
| [scenes/ui/equipment_panel/](scenes/ui/equipment_panel/) | 5-slot paper doll | **Deprecate** (combat equipment) |
| [scenes/ui/stats_panel/](scenes/ui/stats_panel/) | STR/DEX/INT leveling | **Deprecate** (RPG stats) |
| [scenes/ui/skill_panel/](scenes/ui/skill_panel/) | Skill shop + 4-slot hotbar | **Deprecate** → future Skill Tree UI replaces this |
| [scenes/ui/shop_panel/](scenes/ui/shop_panel/) | Buy items with coins | **Refactor** → Heart Tree upgrade / seed shop |
| [scenes/ui/craft_panel/](scenes/ui/craft_panel/) | Recipe crafting UI | **Refactor** → upgrade recipes |
| [scenes/ui/quest_panel/](scenes/ui/quest_panel/) | Kill-quest tracker | **Deprecate** → retarget to farming milestones later |

**HUD** ([scenes/town/hud.gd](scenes/town/hud.gd)) is embedded in `town.tscn`: Health/Mana/Exp bars + 4 main panel toggles + skill hotbar. Must be **refactored** to show Life Essence + Heart Tree Level + interaction prompt per GAME_SPEC.

### 3.5 Autoload Scenes

| Scene | Purpose | Disposition |
|-------|---------|-------------|
| [autloads/transition.tscn](autloads/transition.tscn) | Diamond shader scene fade | **Reuse as-is** |
| [autloads/sound_manager.tscn](autloads/sound_manager.tscn) | 10 SFX pool + music autoplay | **Reuse**; expand Sound enum |

### 3.6 Target vs Current Scene Tree

**Current runtime tree (simplified):**

```
Town [town.gd]
├── Terrain (TileMapLayers: Floor, Deco, House, Navigation)
├── ShopInterior
├── HUD [hud.gd] — full RPG UI
├── EnemyZones ×5 → spawns enemies
├── NPCs ×10
├── Portals ×2
└── Player (spawned at runtime, not in .tscn)
```

**Target tree ([docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)):**

```
Main
├── World
├── Player (Luma)
├── HeartTree
├── FarmManager
├── UI
├── Camera2D
└── GameManager
```

Evolution path: rename/restructure `Town` incrementally — do **not** create a new project or reorganize folders.

---

## 4. Script Overview

**Total:** ~44 GDScript files (3 shared + 6 autoloads + ~35 scene-attached + 10 data classes).

### 4.1 Shared Framework — **Keep**

| Script | Responsibility | Complexity | Reuse |
|--------|----------------|------------|-------|
| [scripts/fsm.gd](scripts/fsm.gd) | Generic FSM: `transition_to()`, child State nodes | Medium | High — player states, future automation states |
| [scripts/state.gd](scripts/state.gd) | Abstract state base class | Low | High |
| [scripts/sound.gd](scripts/sound.gd) | SFX enum constants | Low | Extend with PLANT, HARVEST, WATER |

### 4.2 Player Scripts

| Script | Responsibility | Dependencies | Disposition |
|--------|----------------|--------------|-------------|
| [scenes/player/player.gd](scenes/player/player.gd) | Movement stats, combat, XP/leveling, skill casting, enemy selection | FSM, HealthComponent, GameData, EventBus, Refs | **Refactor heavily** — strip combat/XP; keep movement + direction anim |
| [scenes/player/states/player_idle_state.gd](scenes/player/states/player_idle_state.gd) | Idle + attack transition | Input, FSM | **Refactor** — remove attack branch |
| [scenes/player/states/player_state_walk.gd](scenes/player/states/player_state_walk.gd) | WASD movement via `Input.get_vector` | Input map | **Keep** — core Phase 1 logic |
| [scenes/player/states/player_state_attack.gd](scenes/player/states/player_state_attack.gd) | Melee attack animation + weapon collision | FSM, Refs | **Deprecate** |
| [scenes/player/states/player_state.gd](scenes/player/states/player_state.gd) | Player state base | State | **Keep** |

### 4.3 World / Town Scripts

| Script | Responsibility | Disposition |
|--------|----------------|-------------|
| [scenes/town/town.gd](scenes/town/town.gd) | Spawns player, sets Refs, handles potion use | **Refactor** → world bootstrap / GameManager duties |
| [scenes/town/hud.gd](scenes/town/hud.gd) | RPG HUD + panel toggles | **Refactor** → Life Essence + Heart Tree HUD |
| [scenes/town/portal.gd](scenes/town/portal.gd) | Fade + teleport | **Keep** |

### 4.4 Combat Scripts — **Deprecate**

| Script | Responsibility |
|--------|----------------|
| [scenes/enemy/enemy.gd](scenes/enemy/enemy.gd) | Click-select, AI FSM, loot drop, quest progress |
| 4× enemy state scripts | Wander / Follow / Attack AI |
| [scenes/enemy/enemy_zone.gd](scenes/enemy/enemy_zone.gd) | Enemy spawner |
| [scenes/effects/skill_effect.gd](scenes/effects/skill_effect.gd) | Auto-free VFX base |

### 4.5 Utility Scripts — **Keep / Adapt**

| Script | Responsibility | Reuse |
|--------|----------------|-------|
| [scenes/drop_item/drop_item.gd](scenes/drop_item/drop_item.gd) | Pickup → Inventory + shine shader | High — essence pickups |
| [scenes/health_component/health_component.gd](scenes/health_component/health_component.gd) | Damage/heal/death signals | Medium — optional for trees |
| [scenes/npc/npc.gd](scenes/npc/npc.gd) | Dialogue + panel routing + optional wander | Medium — future NPCs |

### 4.6 UI Scripts (11 files)

All follow a clean pattern: listen to `EventBus` / `Inventory` signals, update Controls. **Inventory panel + slot drag/drop** is the strongest reusable UI code. Equipment, stats, skills, quest panels are combat-specific.

### 4.7 Data Classes — **Extend**

| Script | Purpose | RE-LEAF action |
|--------|---------|----------------|
| [data/item.gd](data/item.gd) | Base item Resource | Keep |
| [data/item_data.gd](data/item_data.gd) | Types: FOOD, ORE, POTION, SCROLL, EQUIPMENT | Add SEED, CROP, ESSENCE, TOOL |
| [data/slot_data.gd](data/slot_data.gd) | Inventory cell | Keep |
| [data/loot_data.gd](data/loot_data.gd) | Drop table entry | Keep — tree harvest drops |
| [data/craft_data.gd](data/craft_data.gd) + [craft_material.gd](data/crafting/craft_material.gd) | Recipe system | Keep — upgrade recipes |
| [data/equip_data.gd](data/equipment/equip_data.gd) | Combat gear | Deprecate |
| [data/skills/skill_data.gd](data/skills/skill_data.gd) | Combat abilities | Deprecate → Skill Tree Resource later |
| [data/quest/quest_data.gd](data/quest/quest_data.gd) | Quest definitions | Refactor later |
| [data/dialogue/dialogue_data.gd](data/dialogue/dialogue_data.gd) | NPC lines | Keep |

---

## 5. Autoload Overview

Registered in [project.godot](project.godot):

| Autoload | Script | Responsibility | RE-LEAF verdict |
|----------|--------|----------------|-----------------|
| **EventBus** | [autloads/event_bus.gd](autloads/event_bus.gd) | 10 global signals (player stats, inventory, dialogue, quests) | **Keep + extend** with `on_essence_changed`, `on_plot_state_changed`, `on_heart_tree_upgraded` |
| **Inventory** | [autloads/inventory.gd](autloads/inventory.gd) | 30-slot bag, stack/merge/swap, equip, use | **Keep** — stacking + `count_item()` for recipes |
| **Refs** | [autloads/refs.gd](autloads/refs.gd) | Service locator: player, hud, navigation; FX/drop preloads | **Keep short-term** — replace combat FX preloads with farming VFX |
| **GameData** | [autloads/game_data.gd](autloads/game_data.gd) | `equipment`, `skill_slots[4]`, `coins: 500` | **Refactor** → Life Essence, Heart Tree level, farm state |
| **Transition** | [autloads/transition.gd](autloads/transition.gd) | Diamond fade tweens | **Keep as-is** |
| **SoundManager** | [autloads/sound_manager.gd](autloads/sound_manager.gd) | SFX pool + music | **Keep** — only 4 SFX wired today |

**Missing autoloads (ARCHITECTURE target):** SaveManager, ResourceManager (Life Essence), FarmManager, GuardianManager, WorldManager, GameManager. These should be added incrementally — not all at once.

---

## 6. Existing Reusable Systems

| System | Why it maps to RE-LEAF |
|--------|------------------------|
| **FSM framework** | Clean state pattern for player + future plot/growth states |
| **EventBus pub/sub** | Decouples UI from gameplay — matches GAME_SPEC "Signals whenever possible" |
| **Inventory + SlotData** | Stack management, recipe consumption (`count_item`, `remove_item`) |
| **Item Resource pipeline** | Data-driven items — extend enums/types for seeds and essence |
| **CraftData recipes** | Heart Tree upgrades, tool crafting |
| **DropItem + shine shader** | Harvest pickup feel |
| **TileMap world** (`floor.tres`, `deco.tres`) | Wilted Plains prototype terrain already paintable |
| **Portal + Transition** | Biome unlock transitions |
| **SoundManager pool** | Ready for farming SFX |
| **Dialogue panel** | Tutorial / Luma intro |
| **Player Walk state** | Phase 1 movement — `Input.get_vector("move_left", ...)` already correct |
| **Camera2D on player** | Zoom 3× — pixel-art friendly |

### Asset Reuse Map (no new assets needed for prototype)

| Role | Placeholder asset |
|------|-------------------|
| **Player (Luma)** | `Sprites/Actor/Characters/Boy/SeparateAnim/` (refactor to floating spirit later) |
| **Ground** | `TilesetFloor.png` + `TilesetField.png` via [resources/floor.tres](resources/floor.tres) |
| **Trees / nature** | `TilesetNature.png` via [resources/deco.tres](resources/deco.tres) |
| **Decorations** | `TilesetElement.png`, animated `Backgrounds/Animated/Plant/` |
| **UI chrome** | `Sprites/Ui/Theme/Theme Wood/` |
| **Life Essence icon** | `Sprites/Ui/Skill Icon/Spell/OrbPlant.png` or item icons |
| **Heart Tree** | Large nature tiles from `TilesetNature` (no dedicated asset yet) |
| **Audio** | `Audio/Musics/5 - Peaceful.ogg`, `Audio/Sounds/Elemental/Grass.wav`, `Audio/Sounds/Bonus/Coin.wav` |

**Tile size note:** Runtime tiles are **16×16**; GAME_SPEC targets **32×32**. Current pack works at 2× camera zoom — decide later whether to upscale art or adjust spec.

---

## 7. Systems to Deprecate (not delete during audit)

| System | Reason |
|--------|--------|
| Enemy zones + all enemy scenes | Combat loop conflicts with cozy idle design |
| Player attack FSM state + weapon collision | No combat in RE-LEAF |
| Skill hotbar + SkillData combat abilities | Replaced by Skill Tree (Phase 9) |
| Equipment panel + EquipData | No gear-based combat |
| Stats panel (STR/DEX/INT) | RPG progression replaced by Heart Tree + Skill Tree |
| Health/Mana/Exp HUD bars | Replace with Life Essence + Heart Tree Level |
| Quest kill tracking (`enemy_10`) | Wrong progression model |
| `GameData.coins` as primary currency | Replace with Life Essence |
| Combat FX in Refs (damage_fx, damage_text, new_level_fx) | Wrong feedback type |

**Hide, don't delete:** Keep files in place per development rules; remove instances from main scene and disconnect signals during refactor phases.

---

## 8. Potential Risks

| Risk | Severity | Mitigation |
|------|----------|------------|
| **Combat deeply embedded in `town.tscn`** | High | Incrementally disable EnemyZones/NPC combat wiring before adding farming |
| **No save/load anywhere** | High | Add SaveManager before idle balancing (Phase 6) — critical for incremental games |
| **Quest progress stored on UI nodes** | Medium | Centralize in GameData before reusing quest pattern |
| **Refs service locator coupling** | Medium | Acceptable short-term; migrate to signals as new managers appear |
| **16px vs 32px tile spec mismatch** | Medium | Document decision early; current 3× zoom may suffice |
| **`autloads/` folder typo vs docs** | Low | Do not rename unless explicitly instructed — update docs only |
| **Project still named "Releaf Valley"** | Low | Rename in `project.godot` when starting Phase 1 implementation |
| **RPG UI clutter vs "minimal UI" spec** | Medium | Strip HUD panels before adding farming UI |
| **Player death = queue_free()** | Low | Remove with combat deprecation |
| **Large asset pack noise** | Low | Use existing wired assets first; ignore unused RPG content |

---

## 9. Recommended Refactoring Order

Aligns with [docs/ROADMAP.md](docs/ROADMAP.md) Phase 1, preferring adaptation over replacement:

1. **Strip combat from main scene** — Remove EnemyZone instances, disconnect skill hotbar, hide RPG panel buttons from HUD (keep scenes on disk).
2. **Refactor Player → Luma movement** — Keep Walk/Idle FSM; remove Attack state, weapon, enemy selection, skills, XP/leveling from [player.gd](scenes/player/player.gd).
3. **Simplify HUD shell** — Replace Health/Mana/Exp with placeholder Life Essence + Heart Tree labels; keep dialogue panel.
4. **Extend EventBus + GameData** — Add Life Essence field and signals; deprecate combat signals gradually.
5. **Repurpose input** — Map `attack` → `interact`; reserve skill keys for future tools/upgrades.
6. **Refactor town.gd bootstrap** — Prepare for FarmManager/HeartTree child nodes without renaming folder structure.
7. **Add interactable area pattern** — Reuse NPC click pattern (`_on_input_event`) for farm plots.
8. **Later:** Inventory/craft panels only when inventory enters scope (currently backlog).

---

## 10. Recommended Implementation Order for RE-LEAF

Follow [docs/ROADMAP.md](docs/ROADMAP.md) strictly:

| Phase | Deliverable | Leverage existing |
|-------|-------------|-------------------|
| **1 — Foundation** | Playable Luma in small tilemap world | player Walk state, town TileMaps, Camera2D, Transition |
| **2 — Farming** | Plant → water → grow → harvest → essence | New FarmPlot scene; DropItem pattern; EventBus |
| **3 — Heart Tree** | Central upgrade progression | Shop panel UI pattern; CraftData recipes |
| **4 — Idle mechanics** | Passive growth/production | EnemyZone timer pattern → growth timers |
| **5 — UI** | Essence display, upgrade panel, prompts | HUD refactor, Theme Wood assets |
| **6 — Save system** | Persistent world | New SaveManager autoload (nothing exists today) |
| **7+ — World, Guardians, Skill Tree** | Biomes, companions, branches | Portal transitions, NPC framework, data Resources |

---

## Architecture Comparison

### Strengths of current codebase

- Signal-driven architecture (EventBus) matches GAME_SPEC
- Modular FSM already proven on player
- Data-driven Resources (`ItemData`, `CraftData`) ready to extend
- Full TileMap world with navigation layer
- Rich placeholder art and audio already imported
- UI drag-and-drop inventory is production-quality

### Weaknesses vs GAME_SPEC

- Main scene is combat hub, not farming idle loop
- No FarmPlot, Plant, Growth Timer, Heart Tree, Guardian, or Skill Tree systems
- No Life Essence resource manager
- No SaveManager (mandatory for idle games)
- HUD shows wrong resources (HP/Mana/EXP vs Essence/Heart Tree Level)
- Manager layer from ARCHITECTURE.md not implemented

### Missing systems (to build)

- FarmManager + FarmPlot state machine (Empty → Seeded → Watered → Growing → Mature → Harvestable)
- ResourceManager (Life Essence)
- HeartTree progression node
- Growth timers / idle tick
- Interaction prompt UI
- SaveManager
- GuardianManager (Phase 8)
- Skill Tree data + UI (Phase 9)

---

## Input System

**Current Input Map** ([project.godot](project.godot)):

| Action | Key | RE-LEAF recommendation |
|--------|-----|------------------------|
| `move_left/right/up/down` | A/D/S/W | **Reuse as-is** |
| `attack` | Space | **Repurpose → `interact`** (plant, water, harvest) |
| `skill_1`–`skill_4` | 1–4 | **Defer** — unbind from combat skills; later tool/quick-action slots |

**Recommended additions (when implementing farming):**

- `interact` (or repurpose `attack`) — primary action near plots
- Optional: `ui_cancel`, gamepad stick bindings for Mobile feature flag

Movement already uses `Input.get_vector("move_left", "move_right", "move_up", "move_down")` in walk state — no changes needed for Phase 1.

---

## Proposed First Development Task (after audit confirmation)

**Task:** Phase 1 — Create a clean playable foundation (combat-free Luma in world)

Concrete steps (no new project, no folder reorg):

1. Update [docs/TASKS.md](docs/TASKS.md) — mark audit items complete.
2. In [scenes/town/town.tscn](scenes/town/town.tscn): disable/remove EnemyZone nodes and combat NPC interactions from the active tree (instances only).
3. Refactor [scenes/player/player.gd](scenes/player/player.gd) + FSM: retain Idle/Walk only; remove attack, skills, enemy selection, XP.
4. Simplify [scenes/town/hud.gd](scenes/town/hud.gd): hide RPG panels; add placeholder labels for Life Essence (0) and Heart Tree Level (1).
5. Rename project display name to `"RE-LEAF: IDLE FANTASY"` in [project.godot](project.godot).
6. Verify: WASD movement, camera follow, tilemap collision, no combat input response.

**Exit criteria:** Playable character in small world with clean HUD — matches ROADMAP Phase 1 deliverable.

---

**Awaiting your confirmation before any code changes.**
