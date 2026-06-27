# RE-LEAF: IDLE FANTASY

# ARCHITECTURE

This document defines the technical architecture of the project.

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

# Scene Hierarchy

Main

├── World

├── Player

├── HeartTree

├── FarmManager

├── UI

├── Camera2D

└── GameManager

---

# Managers

GameManager

Controls game state.

ResourceManager

Stores Life Essence.

SaveManager

Handles save/load.

WorldManager

Controls world progression.

FarmManager

Controls farm plots.

GuardianManager

Controls guardians.

UIManager

Controls UI.

AudioManager

Controls sounds.

---

# Event Flow

Player

↓

FarmPlot

↓

Plant

↓

Growth Timer

↓

Life Essence

↓

Resource Manager

↓

Heart Tree

↓

World Progression

---

# Coding Principles

One responsibility per script.

Signals over direct references.

Avoid hardcoded values.

Reusable systems only.

Data-driven whenever possible.

Keep UI separate from gameplay logic.
