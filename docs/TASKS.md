# RE-LEAF: IDLE FANTASY

# TASKS

This document contains the active development tasks.

Update this file after every development session.

---

## CURRENT TASK

☐ Implement Farming System (Phase 2)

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

---

## IN PROGRESS

*(none)*

---

## BACKLOG

* Farming System (Phase 2)
* Heart Tree (Phase 3)
* Idle Mechanics (Phase 4)
* UI Polish (Phase 5)
* Save System (Phase 6)
* World Expansion / Biomes (Phase 7)
* Guardian System (Phase 8)
* Skill Tree (Phase 9)
* Weather & Events (Phase 10)
* Polish (audio, particles, animation, optimization)

---

## RULES

Always finish one task completely before starting another.

Refactor if needed.

Never leave half-finished systems.
