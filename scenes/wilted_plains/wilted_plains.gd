extends Node2D
class_name WiltedPlains

@export var player_scene: PackedScene

func _ready() -> void:
	create_player()
	WorldRestorationManager.register_world(self)

func create_player() -> void:
	var player = player_scene.instantiate()
	add_child(player)
	player.position = Vector2(0, 280)
	Refs.player = player
	EventBus.on_player_created.emit()
