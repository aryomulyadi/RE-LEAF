extends Node

func _ready() -> void:
	EventBus.on_life_essence_updated.emit(GameData.life_essence)

func add_life_essence(amount: float) -> void:
	GameData.life_essence += amount
	EventBus.on_life_essence_updated.emit(GameData.life_essence)

func spend_life_essence(amount: float) -> bool:
	if GameData.life_essence >= amount:
		GameData.life_essence -= amount
		EventBus.on_life_essence_updated.emit(GameData.life_essence)
		return true
	return false

func get_life_essence() -> float:
	return GameData.life_essence
