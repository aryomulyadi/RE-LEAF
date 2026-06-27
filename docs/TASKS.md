# RE-LEAF: IDLE FANTASY

# TASKS

This document contains the active development tasks.

Update this file after every development session.

---

## CURRENT TASK

☐ Heart Tree system with upgrades and production multiplier (Phase 6)

---

## COMPLETED

☑ Inspect project structure
☑ Review existing scripts
☑ Review existing scenes
☑ Review existing placeholder assets
☑ Refactor old mechanics
☑ Replace previous gameplay
☑ Implement player movement

☑ Project conversion (Phase 1):
  - Created 5 manager stubs (Farm, Resource, HeartTree, Guardian, Save)
  - Refactored Player → Luma (stripped combat, kept movement/FSM/Camera)
  - Replaced Coins with Life Essence in GameData
  - Simplified HUD (Life Essence, Heart Tree Level, Interaction Prompt labels)
  - Cleaned EventBus signals for idle/farming
  - Disabled EnemyZones

☑ World conversion (Phase 1.5):
  - Replaced Boy sprites with Spirit sprites for Luma
  - Disabled NPC interactions (NPCs frozen as decoration)
  - Hid combat HUD elements (health/mana/exp bars, skill bar, equipment/stats/skills buttons)
  - Renamed map context to Wilted Plains biome
  - All combat systems preserved on disk (disabled in scene)

☑ Interaction Framework (Phase 2a):
  - Created Interactable base class (scripts/interactable.gd)
  - Added InteractionDetector Area2D to Luma
  - Player detects nearby Interactables on collision layer 4
  - Space (attack) triggers interact on nearest interactable
  - HUD prompt shows/hides via EventBus signal
  - Framework ready for FarmPlot, HeartTree, Guardians, NPCs

☑ FarmPlot Foundation (Phase 3):
  - Created FarmPlot class extending Interactable
  - Added FarmPlotState enum (EMPTY → SEEDED → WATERED → GROWING → MATURE → HARVESTABLE)
  - State-driven interaction hints via get_interaction_hint()
  - Placeholder visual feedback (ColorRect color + Label per state)
  - 4 test plots placed in Wilted Plains
  - Interact cycles states for testing (no farming logic yet)
  - Fully modular — no dependencies on farming resources

☑ Plant Data System (Phase 4):
  - Created PlantData Resource class (data/plants/plant_data.gd)
  - Fields: id, display_name, description, grow_time, life_essence_reward, rarity (enum), sprite (Texture2D)
  - Created Magic Sapling example resource (plant_magic_sapling.tres)
  - No hardcoded plant values in FarmPlot
  - Adding new plants only requires a new .tres file

☑ World Rebuild:
  - Created wilted_plains.tscn as new main gameplay scene
  - Clean scene without combat baggage (no NPCs, EnemyZones, DropItems, Portals, ShopInterior)
  - Contains: Luma (instantiated from player.tscn), terrain (15×15 floor tiles), farm plots, reserved areas for Heart Tree / FarmPlots / Guardians, simplified HUD
  - Simplified HUD (wilted_plains_hud.gd) with LifeEssenceLabel, HeartTreeLabel, InteractionPrompt only — no old combat panels
  - WorldBounds (StaticBody2D) with 4 collision walls to keep player in play area
  - Original town.tscn preserved unmodified as backup

☑ Core Farming Loop (Phase 5):
  - FarmPlot state machine simplified to 4 states: EMPTY → PLANTED → GROWING → HARVESTABLE
  - Plant seed: auto-plants Magic Sapling from PlantData resource (no hardcoded values)
  - Water: starts growth Timer with PlantData.grow_time duration
  - Growth timer counts down automatically; HUD shows remaining seconds
  - Harvest: grants PlantData.life_essence_reward via ResourceManager, resets plot to EMPTY
  - PlantSprite (Sprite2D) displays plant texture when seeded/growing/ready
  - ResourceManager implemented: add_life_essence(), spend_life_essence(), get_life_essence()
  - FarmManager implemented: plot registry (register_plot, get_plots), lifecycle signal hooks
  - HeartTreeManager implemented: level tracking, level_up(), get_growth_multiplier()
  - HUD now reads real values from GameData (LE) and HeartTreeManager (level)
  - Bloomweed plant added (Uncommon, 60s grow, 15 LE)
  - EventBus: added on_plant_planted, on_plant_growth_complete, on_plant_harvested signals

☑ Farming Polish (Phase 5.5):
  - PlantData.growth_stages: Array[Texture2D] for multi-stage plant visuals
  - Magic Sapling stages: Seed1 → Grass → TeaLeaf → Spark
  - Bloomweed stages: SeedBig1 → Branch → LeafPink → Honey
  - _process() cycles sprite based on growth progress (0–100%)
  - ProgressBar shows real-time growth % below plot during GROWING state
  - Interaction hints improved: shows plant name, growth %, harvest reward amount
  - Placeholder effects: brown flash + bounce on plant, blue flash + bob on water, gold flash on harvest, gold pulse on ready
  - EffectRect overlay (ColorRect) used for all effects, independent of sprite state
  - CooldownTimer (0.5s) prevents interaction spam during state transitions
  - is_processing guard in interact() rejects inputs during cooldown
  - HP/HarvestReady tweens reset sprite state on state change

---

## BACKLOG

* Heart Tree system with upgrades and production multiplier (Phase 6)
* Idle Mechanics (automatic growth, passive production) (Phase 7)
* UI Polish (upgrade panel, notifications, tooltips) (Phase 8)
* Save System (Phase 9)
* World Expansion / Biomes (Phase 10)
* Guardian System (Phase 11)
* Skill Tree (Phase 12)
* Weather & Events (Phase 13)
* Polish (audio, particles, animation, optimization)



---

## RULES

Always finish one task completely before starting another.

Refactor if needed.

Never leave half-finished systems.
