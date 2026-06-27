extends Area2D
class_name Interactable

@export var interaction_hint: String = "Interact"

func _init() -> void:
	collision_layer = 4

func get_interaction_hint() -> String:
	return interaction_hint

func interact() -> void:
	push_warning("interact() not implemented for ", name)
