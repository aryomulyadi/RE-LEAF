extends CharacterBody2D
class_name Luma

@export var move_speed: float = 60.0

@onready var anim_sprite: AnimatedSprite2D = $AnimSprite
@onready var fsm: FSM = $FSM
@onready var health_component: HealthComponent = $HealthComponent
@onready var interaction_detector: Area2D = $InteractionDetector

var last_direction: String = "down"
var nearby_interactables: Array[Interactable] = []

func _ready() -> void:
	interaction_detector.area_entered.connect(_on_interaction_area_entered)
	interaction_detector.area_exited.connect(_on_interaction_area_exited)

func _process(delta: float) -> void:
	if fsm.curr_state:
		fsm.curr_state.process_state(delta)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		try_interact()

func try_interact() -> void:
	nearby_interactables = nearby_interactables.filter(func(i): return is_instance_valid(i))
	
	if nearby_interactables.is_empty():
		return
	
	var nearest = _get_nearest_interactable()
	if nearest:
		EventBus.on_interaction_started.emit()
		nearest.interact()
		EventBus.on_interaction_finished.emit()

func _get_nearest_interactable() -> Interactable:
	var nearest: Interactable
	var nearest_dist: float = INF
	
	for interactable in nearby_interactables:
		if not is_instance_valid(interactable):
			continue
		var dist = global_position.distance_squared_to(interactable.global_position)
		if dist < nearest_dist:
			nearest_dist = dist
			nearest = interactable
	
	return nearest

func _on_interaction_area_entered(area: Area2D) -> void:
	var interactable = area as Interactable
	if not interactable:
		return
	if interactable in nearby_interactables:
		return
	
	nearby_interactables.append(interactable)
	_update_prompt()

func _on_interaction_area_exited(area: Area2D) -> void:
	var interactable = area as Interactable
	if not interactable:
		return
	
	nearby_interactables.erase(interactable)
	_update_prompt()

func _update_prompt() -> void:
	nearby_interactables = nearby_interactables.filter(func(i): return is_instance_valid(i))
	
	if nearby_interactables.is_empty():
		EventBus.on_interaction_prompt_updated.emit("", false)
		return
	
	var nearest = _get_nearest_interactable()
	if nearest:
		EventBus.on_interaction_prompt_updated.emit(nearest.get_interaction_hint(), true)

func is_moving() -> bool:
	var move_input = ["move_down", "move_up", "move_left", "move_right"]
	for input in move_input:
		if Input.is_action_pressed(input):
			return true
	return false

func update_direction(input_vector: Vector2) -> void:
	if input_vector == Vector2.ZERO:
		return

	if abs(input_vector.x) > abs(input_vector.y):
		last_direction = "right" if input_vector.x > 0 else "left"
	else:
		last_direction = "down" if input_vector.y > 0 else "up"

func play_direction_anim(anim_name: String) -> void:
	anim_sprite.play("%s_%s" % [anim_name, last_direction])
