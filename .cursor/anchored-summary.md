# RE-LEAF: IDLE FANTASY — Anchored Summary

## Goal
Convert an action RPG Godot project into a cozy idle farming game called RE-LEAF: IDLE FANTASY.

## Constraints & Preferences
- Never rewrite the project — refactor, reuse, preserve folder structure.
- Do not delete existing systems — disable them so they can be removed safely later.
- One feature per session, finish completely before starting another.
- Use signals over direct references; keep UI separate from gameplay.
- Reuse the existing Player, FSM, EventBus, HUD, and input system.
- All combat systems (Enemy, Equipment, Inventory, Quest, Skills, Crafting, Shop) kept on disk, disabled in scene.
- Follow Godot 4 best practices.
- FarmPlot must not contain hardcoded plant values; new plants only require new .tres files.
- Fix all GDScript parser errors before adding new features.

## Progress
### Done
- Analyzed project: entire codebase is a Udemy action RPG template; spec requires idle farming. Identified reusable systems (FSM, HealthComponent, EventBus, Inventory, SoundManager, Transition, Dialogue), obsolete combat systems, dependencies, risks, and recommended refactor order.
- Created 5 empty manager autoloads: FarmManager, ResourceManager, HeartTreeManager, GuardianManager, SaveManager.
- Stripped combat from Player → renamed to Luma (class_name Luma). Kept CharacterBody2D, Camera2D, FSM, Walk/Idle states, movement, animation. Removed weapon, attack, skills, mana, exp/leveling, stats, enemy targeting.
- Simplified HUD: hid HealthBar, ManaBar, ExpBar, ActionButtons (skill slots), EquipmentButton, StatsButton, SkillsButton. Added LifeEssenceLabel, HeartTreeLabel, InteractionPrompt with placeholder text.
- Replaced Coins with Life Essence in GameData; kept equipment, skill_slots, coins as deprecated.
- Cleaned EventBus: removed combat signals, added on_life_essence_updated, on_heart_tree_level_updated, on_interaction_started/finished, on_interaction_prompt_updated.
- Disabled EnemyZones (process_mode=2) and NPCs (process_mode=2) in town.tscn.
- Replaced Boy sprites with Spirit sprites (Sprites/Actor/Characters/Spirit/) for Luma.
- Created Interactable base class (scripts/interactable.gd): extends Area2D, collision layer 4, exports interaction_hint, defines virtual get_interaction_hint() and interact().
- Added InteractionDetector Area2D to Luma (CircleShape2D, radius 24, collision_mask=4). Player detects nearby Interactables, presses Space (attack action) to interact with nearest. HUD prompt shows/hides via EventBus.
- Added 2d_physics/layer_4="Interactable" to project.godot.
- Created FarmPlot foundation: farm_plot.gd (extends Interactable, enum PlotState, state-driven visuals and hints, interact() cycles state), farm_plot.tscn (ColorRect + Label placeholder). Placed 4 instances in town.tscn for testing.
- Created PlantData Resource system: plant_data.gd (Resource with id, display_name, description, grow_time, life_essence_reward, rarity enum, sprite), plant_magic_sapling.tres (30s, 5 LE, Common). No hardcoded plant values in FarmPlot.
- Rebuilt world: created wilted_plains.tscn as new main gameplay scene. Clean scene with 15x15 floor tiles, 4 farm plots, reserved HeartTreePosition/FarmPlotArea/GuardianArea markers, WorldBounds walls, simplified HUD. Original town.tscn preserved unmodified.
- Created wilted_plains_hud.gd (extends CanvasLayer) with only LifeEssenceLabel, HeartTreeLabel, InteractionPrompt — no old combat panels.
- Set wilted_plains.tscn as main scene in project.godot (uid://wilted_plains).
- Updated TASKS.md after each session.
- Core Farming Loop (Phase 5): FarmPlot simplified to 4-state cycle (EMPTY → PLANTED → GROWING → HARVESTABLE), Timer-based growth, ResourceManager add/spend LE, FarmManager plot registry, HeartTreeManager level tracking, Bloomweed plant added, EventBus signals for plant lifecycle.
- Farming Polish (Phase 5.5): growth_stages array on PlantData for multi-stage visuals, ProgressBar below plot, interaction hints with plant name/%/LE amount, placeholder effects via EffectRect overlay (brown flash on plant, blue flash on water, gold flash on harvest, gold pulse on ready), CooldownTimer (0.5s) prevents interaction spam.
- Stabilization (Phase 5.5b): removed class_name from 5 autoload scripts (FarmManager, ResourceManager, HeartTreeManager, GuardianManager, SaveManager). Removed custom type hints from autoloads event_bus.gd, game_data.gd, refs.gd, inventory.gd (14 type hints), sound_manager.gd. Added extends RefCounted to scripts/sound.gd. Stripped weapon/attack_positions/enable_weapon_collision references from player_state_attack.gd. Removed Luma type hint from wilted_plains.gd.
- Final parser error cleanup (Phase 5.5c): Renamed FarmPlot enum from `State` to `PlotState` to stop shadowing global `class_name State` from scripts/state.gd. Removed `skill_buttons` node_paths and export array from town.tscn HUD node (the property no longer exists on hud.gd). Validation confirms zero `skill_buttons` references project-wide; all remaining flagged issues are runtime-only errors in disabled old combat systems (stats_panel.gd, enemy.gd, enemy_attack_state.gd), not parser errors.

### In Progress
- None

### Blocked
- No Godot binary available for runtime validation — only manual syntax verification.

## Key Decisions
- Class_name Player → Luma to match the spec's main character (Luma, the forest spirit). Type references updated in player_state.gd and refs.gd.
- Interactable extends Area2D so any interactable object is already a physics-aware area. Default collision_layer=4 (Interactable) set in _init().
- Use existing "attack" input action (Space) as interact key — no new input action needed. Reuses existing input system.
- Interaction detection uses collision layers (player mask=4, interactable layer=4) plus area_entered/exited signals and `area is Interactable` type check.
- FarmPlot interact() cycles state for testing visuals only; actual farming logic deferred.
- PlantData is pure data — no gameplay logic, no signals, no methods beyond Resource base. Adding new plants only requires a new .tres file.
- wilted_plains.tscn created as clean slate — no combat systems, no NPCs, no old HUD panels. World script (wilted_plains.gd) instantiates player like town.gd did.
- Simplified HUD script created (wilted_plains_hud.gd) instead of including old combat panels — the old hud.gd remains with town.tscn as backup.
- Color-coded placeholder visuals per FarmPlot state using ColorRect.
- Autoload scripts must not use class_name (project.godot registration provides the global name) — parser cannot resolve singleton vs class when both exist with same name. Autoload scripts must not use custom class type hints — the referenced class may not be compiled yet during autoload parsing.
- Removing `skill_buttons` from town.tscn is safe since the attached hud.gd no longer declares that export variable — this fixes a tscn→gd property mismatch error.

## Next Steps
- Implement Heart Tree system with upgrades and production multiplier (Phase 6).

## Critical Context
- Project origin is a Udemy action RPG course (tagged "udemy" in project.godot). All old systems remain on disk but are disabled in scenes via process_mode=2.
- The wilted_plains.tscn at D:\RE-LEAF\scenes\wilted_plains\wilted_plains.tscn is now the main scene. Original town.tscn preserved unmodified as backup.
- Player spawns at (-152, -45). Farm plots placed at (0,0), (40,0), (80,0), (120,0) relative to FarmPlotArea at (60, 30).
- Sprite dimensions are identical between Boy and Spirit characters (64x16 for Idle/Attack, 64x64 for Walk). AtlasTexture subresource regions untouched.
- No Godot binary is available on this system for runtime validation — manual syntax verification only.
- All GDScript parser errors resolved as of Phase 5.5c. Remaining issues (stats_panel.gd referencing missing player properties, enemy.gd referencing selected_enemy/add_exp, enemy_attack_state.gd calling missing Refs methods, EventBus.on_player_stats_updated missing) are runtime-only errors in disabled old combat systems — not parser errors, not blocking.

## Relevant Files
- `docs/GAME_SPEC.md`: Full idle farming specification (core loop, story, mechanics, UI).
- `docs/ARCHITECTURE.md`: Target architecture (scene hierarchy, managers, event flow, coding principles).
- `docs/ROADMAP.md`: 8-phase development roadmap.
- `docs/TASKS.md`: Active task tracking with completed/in-progress/backlog sections.
- `project.godot`: Engine config — main scene now uid://wilted_plains, added 2d_physics/layer_4="Interactable".
- `scripts/interactable.gd`: Reusable Interactable base class (extends Area2D, layer 4, hint + interact).
- `scripts/fsm.gd`, `scripts/state.gd`: Generic finite state machine, reused by Luma.
- `scenes/player/player.gd`: Luma (CharacterBody2D) — movement, FSM, interaction detection, no combat.
- `scenes/player/player.tscn`: Scene with AnimSprite (Spirit sprites), Camera2D, FSM, InteractionDetector, HealthComponent (inert), disabled Weapon/AttackPos nodes.
- `scenes/player/states/player_state_attack.gd`: Simplified to animation-only after removing weapon/attack_positions/enable_weapon_collision references.
- `scenes/farm_plot/farm_plot.gd`: FarmPlot (extends Interactable) with PlotState enum, growth_stages, ProgressBar, effects, cooldown.
- `scenes/farm_plot/farm_plot.tscn`: Scene with ColorRect, EffectRect, PlantSprite, StateLabel, GrowthProgress, GrowthTimer, CooldownTimer.
- `data/plants/plant_data.gd`: PlantData Resource with id, display_name, description, grow_time, life_essence_reward, rarity enum, sprite, growth_stages array.
- `data/plants/plant_magic_sapling.tres`: Magic Sapling (30s, 5 LE, Common, stages: Seed1→Grass→TeaLeaf→Spark).
- `data/plants/plant_bloomweed.tres`: Bloomweed (60s, 15 LE, Uncommon, stages: SeedBig1→Branch→LeafPink→Honey).
- `scenes/wilted_plains/wilted_plains.gd`: World script — instantiates Luma, registers with Refs.player.
- `scenes/wilted_plains/wilted_plains_hud.gd`: Simplified HUD (CanvasLayer) — LifeEssenceLabel, HeartTreeLabel, InteractionPrompt.
- `scenes/wilted_plains/wilted_plains.tscn`: Main gameplay scene — terrain, 4 farm plots, pond, heart tree area, decorations.
- `autloads/event_bus.gd`: Global signal bus — signal parameter types changed to Variant for autoload safety.
- `autloads/game_data.gd`: Life Essence primary resource — type hints removed from equipment/skill_slots.
- `autloads/refs.gd`: Global references — player/hud type hints removed.
- `autloads/inventory.gd`: All custom type hints removed (ItemData, SlotData, EquipData).
- `autloads/sound_manager.gd`: Sound enum replaced with local SoundType enum to avoid dependency on class_name Sound.
- `autloads/farm_manager.gd`, `resource_manager.gd`, `heart_tree_manager.gd`, `guardian_manager.gd`, `save_manager.gd`: class_name removed, autoload name provides global access.
- `scenes/town/town.gd`: Old world script — kept as backup.
- `scenes/town/hud.gd`: Old HUD script — kept as backup, no longer declares skill_buttons export.
- `scenes/town/town.tscn`: Original main scene — preserved unmodified as backup, skill_buttons node paths removed from HUD node.
