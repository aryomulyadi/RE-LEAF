# RE-LEAF: IDLE FANTASY

## GAME_SPEC.md

---

# Project Overview

## Game Title

RE-LEAF: IDLE FANTASY

## Genre

* Cozy Idle Farming
* Incremental
* Fantasy Simulation
* Top-down 2D Pixel Art

## Engine

Godot 4.x

## Art Style

* Modern Pixel Art
* Cozy Fantasy
* Bright Color Palette
* Top-down
* Pixel Perfect
* 32x32 Tile Based
* Clean Pixel Clusters

Placeholder assets may be used during development.

---

# Vision

RE-LEAF is a relaxing idle farming game where players gradually restore a dead magical world by growing enchanted trees and collecting Life Essence.

The game emphasizes calm progression, automation, exploration, and long-term satisfaction rather than challenge or punishment.

---

# Core Gameplay Loop

Plant Seed

↓

Water Tree

↓

Tree Grows

↓

Generate Life Essence

↓

Collect Life Essence

↓

Upgrade Heart Tree

↓

Unlock New Area

↓

Summon Guardian

↓

Increase Automation

↓

Restore Aetheria

---

# Story

The magical world of Aetheria was once sustained by the Heart Tree.

A mysterious corruption known as the Withering Mist drained all Life Energy from the land.

Before fading away, the Heart Tree created one final spirit named Luma.

The player's mission is to restore life to the world and awaken the Heart Tree once again.

---

# Main Character

Name

Luma

Description

Small floating forest spirit.

Cute.

Friendly.

Represents hope.

Player controlled.

---

## Temporary Player Asset

During development, use the existing Spirit sprite found in the Sprites folder as the placeholder for Luma.

Do not use the default Boy character.

No new player assets should be imported until the final artwork is ready.

# Main Resource

Life Essence

Used for:

* Heart Tree upgrades
* Unlocking areas
* Guardian summoning
* Skill upgrades

Always visible in the UI.

---

# Main Progression

Player

↓

Plants

↓

Life Essence

↓

Heart Tree

↓

Automation

↓

More Life Essence

↓

More Areas

↓

More Guardians

↓

World Restoration

---

# Farming System

Each Farm Plot has the following states:

* Empty
* Seeded
* Watered
* Growing
* Mature
* Harvestable

Growth occurs automatically.

Watering increases growth speed.

Harvest generates Life Essence.

---

# Heart Tree

The Heart Tree is the central progression system.

Each level:

* increases production
* unlocks features
* unlocks new areas
* strengthens the world

The Heart Tree should always feel important.

---

# Guardian System

Guardians are passive companions.

Current Guardians:

* Dewdrake
* Sylvan Deer
* Moss Golem
* Lumina Butterfly
* Crystal Turtle
* Ancient Treant
* Phoenix of Spring

Each Guardian has:

* passive ability
* unlock condition
* level
* future upgrades

---

# Skill Tree

Branches

Water

Growth

Guardian

Heart Tree

Each skill:

* cost
* effect
* dependencies

Must be data-driven.

---

# World Structure

Biome 1

Wilted Plains

↓

Biome 2

Verdant Meadow

↓

Biome 3

Mystic Forest

↓

Biome 4

Crystal Grove

↓

Biome 5

Celestial Woods

Each biome unlocks through Heart Tree progression.

---

# UI Principles

Simple

Minimal

Readable

Pixel art friendly

No clutter

Always display:

Life Essence

Heart Tree Level

Interaction Prompt

---

# Coding Principles

Always keep scripts modular.

Use Signals whenever possible.

Separate gameplay logic from UI.

Avoid hardcoded values.

Prefer Resources and Data files.

Avoid duplicated logic.

One responsibility per script.

Write reusable systems.

---

# Folder Structure

res://

autoloads/

Audio/

data/

resources/

scenes/

scripts/

Sprites/

---

# Development Rules

Never rewrite the entire project unless explicitly instructed.

Always reuse existing scenes and scripts whenever possible.

Always inspect existing assets before creating new placeholders.

Keep placeholder assets until final artwork is available.

Prioritize gameplay systems over visual polish.

Implement one feature at a time.

Refactor instead of replacing when possible.

---

# Future Features (Not Yet Implemented)

Weather

Seasons

Withering Mist Events

Guardian AI

Inventory

Crafting

Quests

Achievements

Offline Progression

Cloud Save

Sound Effects

Background Music

Particles

NPCs

Story Events

Do not implement these until requested.

---

# Current Development Goal

Build a stable, modular, expandable prototype focused on:

* Player movement
* Farming
* Plant growth
* Life Essence
* Heart Tree progression
* Basic UI
* Save system

Everything else should be prepared for future expansion.

---

# AI Instructions

Before making any code changes:

1. Read this GAME_SPEC.md.
2. Treat this document as the single source of truth.
3. Preserve project structure.
4. Reuse existing assets whenever possible.
5. Keep code clean and modular.
6. If a requested feature conflicts with this specification, ask for clarification instead of making assumptions.
