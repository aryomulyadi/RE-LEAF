extends Interactable
class_name HeartTree

@onready var canopy: ColorRect = $Canopy
@onready var trunk: ColorRect = $Trunk
@onready var level_label: Label = $LevelLabel
@onready var effect_rect: ColorRect = $EffectRect

func _ready() -> void:
	EventBus.on_heart_tree_level_updated.connect(_on_level_up)
	update_display()

func get_interaction_hint() -> String:
	var cost = HeartTreeManager.get_upgrade_cost()
	var le = ResourceManager.get_life_essence()
	if le >= cost:
		return "[Space] Upgrade Heart Tree (%d LE)" % cost
	else:
		return "[Space] Upgrade Heart Tree (%d LE) — Need %d more" % [cost, cost - le]

func interact() -> void:
	var cost = HeartTreeManager.get_upgrade_cost()
	if ResourceManager.spend_life_essence(cost):
		HeartTreeManager.level_up()
		play_level_up_effect()

func play_level_up_effect() -> void:
	effect_rect.color = Color("FFD700")
	effect_rect.modulate.a = 0.7
	var tween = create_tween()
	tween.tween_property(effect_rect, "modulate:a", 0.0, 0.5)
	var tween2 = create_tween()
	canopy.scale = Vector2(1, 1)
	tween2.tween_property(canopy, "scale", Vector2(1.2, 1.2), 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
	tween2.tween_property(canopy, "scale", Vector2(1, 1), 0.2)

func _on_level_up(new_level: int) -> void:
	update_display()

func update_display() -> void:
	level_label.text = "Heart Tree Lv.%d" % HeartTreeManager.level
