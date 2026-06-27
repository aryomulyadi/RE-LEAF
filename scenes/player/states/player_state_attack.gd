extends PlayerState
class_name PlayerStateAttack

func enter_state() -> void:
	player.play_direction_anim("attack")
	player.anim_sprite.animation_finished.connect(_on_animation_finished)

func exit_state() -> void:
	if player.anim_sprite.animation_finished.is_connected(_on_animation_finished):
		player.anim_sprite.animation_finished.disconnect(_on_animation_finished)

func _on_animation_finished() -> void:
	fsm.transition_to("Idle")
