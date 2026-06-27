extends Interactable
class_name FarmPlot

enum PlotState { EMPTY, PLANTED, GROWING, HARVESTABLE }

var current_state: PlotState = PlotState.EMPTY
var plant_data: PlantData = null
var is_processing: bool = false

@onready var plot_visual: ColorRect = $PlotVisual
@onready var effect_rect: ColorRect = $EffectRect
@onready var plant_sprite: Sprite2D = $PlantSprite
@onready var state_label: Label = $StateLabel
@onready var growth_progress: ProgressBar = $GrowthProgress
@onready var growth_timer: Timer = $GrowthTimer
@onready var cooldown_timer: Timer = $CooldownTimer

const STATE_COLORS: Dictionary = {
	PlotState.EMPTY: Color("6b4c3b"),
	PlotState.PLANTED: Color("5a3e2e"),
	PlotState.GROWING: Color("4a7c3f"),
	PlotState.HARVESTABLE: Color("c8a832"),
}

func _ready() -> void:
	growth_timer.timeout.connect(_on_growth_complete)
	cooldown_timer.timeout.connect(_on_cooldown_done)
	growth_progress.hide()
	FarmManager.register_plot(self)
	update_visual()

func get_interaction_hint() -> String:
	match current_state:
		PlotState.EMPTY:
			return "[Space] Plant Seed"
		PlotState.PLANTED:
			var name = plant_data.display_name if plant_data else ""
			return "[Space] Water %s" % name
		PlotState.GROWING:
			var progress = 1.0 - (growth_timer.time_left / growth_timer.wait_time)
			var pct = int(progress * 100)
			return "Growing... %d%%" % pct
		PlotState.HARVESTABLE:
			var reward = plant_data.life_essence_reward if plant_data else 0
			var mult = HeartTreeManager.get_growth_multiplier()
			var total = ceil(reward * mult)
			var name = plant_data.display_name if plant_data else ""
			return "[Space] Harvest %s (+%d LE)" % [name, total]
	return "Interact"

func interact() -> void:
	if is_processing:
		return
	match current_state:
		PlotState.EMPTY:
			try_plant()
		PlotState.PLANTED:
			try_water()
		PlotState.HARVESTABLE:
			try_harvest()

func try_plant() -> void:
	var default_plant = preload("res://data/plants/plant_magic_sapling.tres") as PlantData
	if not default_plant:
		return
	plant_data = default_plant
	current_state = PlotState.PLANTED
	start_cooldown()
	play_plant_effect()
	update_visual()
	EventBus.on_plant_planted.emit(self, plant_data)

func try_water() -> void:
	if not plant_data:
		return
	current_state = PlotState.GROWING
	growth_timer.wait_time = plant_data.grow_time
	growth_timer.start()
	growth_progress.show()
	start_cooldown()
	play_water_effect()
	update_visual()

func _on_growth_complete() -> void:
	current_state = PlotState.HARVESTABLE
	growth_progress.hide()
	play_harvest_ready_effect()
	update_visual()
	EventBus.on_plant_growth_complete.emit(self)

func _process(_delta: float) -> void:
	if current_state != PlotState.GROWING or growth_timer.time_left <= 0:
		return
	var progress = 1.0 - (growth_timer.time_left / growth_timer.wait_time)
	growth_progress.value = progress * 100.0
	update_growth_sprite(progress)

func update_growth_sprite(progress: float) -> void:
	if not plant_data or plant_data.growth_stages.is_empty():
		return
	var stage_count = plant_data.growth_stages.size()
	var stage_index = clampi(int(progress * stage_count), 0, stage_count - 1)
	var tex = plant_data.growth_stages[stage_index]
	if tex:
		plant_sprite.texture = tex

func try_harvest() -> void:
	if not plant_data:
		return
	var reward = plant_data.life_essence_reward
	var mult = HeartTreeManager.get_growth_multiplier()
	var total = ceil(reward * mult)
	play_harvest_effect()
	ResourceManager.add_life_essence(total)
	current_state = PlotState.EMPTY
	plant_data = null
	start_cooldown()
	update_visual()
	EventBus.on_plant_harvested.emit(self, total)

func start_cooldown() -> void:
	is_processing = true
	cooldown_timer.start()

func _on_cooldown_done() -> void:
	is_processing = false

func play_plant_effect() -> void:
	effect_rect.color = Color("8B6914")
	effect_rect.modulate.a = 0.6
	var tween = create_tween()
	tween.tween_property(effect_rect, "modulate:a", 0.0, 0.4)
	var tween2 = create_tween()
	plant_sprite.scale = Vector2(1, 1)
	tween2.tween_property(plant_sprite, "scale", Vector2(3, 3), 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)

func play_water_effect() -> void:
	effect_rect.color = Color("4a8fc5")
	effect_rect.modulate.a = 0.5
	var tween = create_tween()
	tween.tween_property(effect_rect, "modulate:a", 0.0, 0.6)
	var tween2 = create_tween()
	var orig_y = plant_sprite.position.y
	plant_sprite.position.y = orig_y - 4
	tween2.tween_property(plant_sprite, "position:y", orig_y, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)

func play_harvest_effect() -> void:
	effect_rect.color = Color("FFD700")
	effect_rect.modulate.a = 0.7
	var tween = create_tween()
	tween.tween_property(effect_rect, "modulate:a", 0.0, 0.5)

func play_harvest_ready_effect() -> void:
	effect_rect.color = Color("FFD700")
	effect_rect.modulate.a = 0.4
	var tween = create_tween().set_loops(2)
	tween.tween_property(effect_rect, "modulate:a", 0.0, 0.3)
	tween.tween_property(effect_rect, "modulate:a", 0.4, 0.3)

func update_visual() -> void:
	plot_visual.color = STATE_COLORS.get(current_state, Color.WHITE)
	match current_state:
		PlotState.EMPTY:
			state_label.text = "Empty"
			plant_sprite.visible = false
			plant_sprite.modulate.a = 1.0
			plant_sprite.scale = Vector2(3, 3)
			plant_sprite.position.y = -4
			growth_progress.hide()
		PlotState.PLANTED:
			state_label.text = "Seeded"
			plant_sprite.visible = true
			plant_sprite.modulate.a = 1.0
			if _get_stage_texture(0):
				plant_sprite.texture = _get_stage_texture(0)
			elif plant_data and plant_data.sprite:
				plant_sprite.texture = plant_data.sprite
		PlotState.GROWING:
			state_label.text = "Growing..."
			plant_sprite.visible = true
			plant_sprite.modulate.a = 1.0
		PlotState.HARVESTABLE:
			state_label.text = "Ready!"
			plant_sprite.visible = true
			plant_sprite.modulate.a = 1.0
			if _get_stage_texture(-1):
				plant_sprite.texture = _get_stage_texture(-1)
			elif plant_data and plant_data.sprite:
				plant_sprite.texture = plant_data.sprite

func _get_stage_texture(index: int) -> Texture2D:
	if not plant_data or plant_data.growth_stages.is_empty():
		return null
	if index < 0:
		index = plant_data.growth_stages.size() - 1
	if index >= 0 and index < plant_data.growth_stages.size():
		return plant_data.growth_stages[index]
	return null
