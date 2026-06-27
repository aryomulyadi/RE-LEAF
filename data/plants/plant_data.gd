extends Resource
class_name PlantData

enum Rarity {
	COMMON,
	UNCOMMON,
	RARE,
	EPIC,
	LEGENDARY,
}

@export var id: String
@export var display_name: String
@export_multiline var description: String
@export var grow_time: float
@export var life_essence_reward: int
@export var rarity: Rarity = Rarity.COMMON
@export var sprite: Texture2D
@export var growth_stages: Array[Texture2D]
