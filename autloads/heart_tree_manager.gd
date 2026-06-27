extends Node

var level: int = 1

const BASE_COST: int = 10
const COST_GROWTH: float = 1.5

func _ready() -> void:
	EventBus.on_heart_tree_level_updated.emit(level)

func get_upgrade_cost() -> int:
	return int(BASE_COST * pow(COST_GROWTH, level - 1))

func level_up() -> void:
	level += 1
	EventBus.on_heart_tree_level_updated.emit(level)

func get_growth_multiplier() -> float:
	return 1.0 + (level - 1) * 0.1
