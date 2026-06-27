extends Node2D
class_name Town

@export var player_scene: PackedScene

@onready var navigation: TileMapLayer = %Navigation

func _ready() -> void:
	Refs.navigation = navigation
	create_player()

func create_player() -> void:
	var player: Luma = player_scene.instantiate()
	add_child(player)
	Refs.player = player
	EventBus.on_player_created.emit()
