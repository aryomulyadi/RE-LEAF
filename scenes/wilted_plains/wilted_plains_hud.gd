extends CanvasLayer

@onready var life_essence_label: Label = $LifeEssenceLabel
@onready var heart_tree_label: Label = $HeartTreeLabel
@onready var interaction_prompt: Label = $InteractionPrompt

func _ready() -> void:
	EventBus.on_life_essence_updated.connect(_on_life_essence_updated)
	EventBus.on_heart_tree_level_updated.connect(_on_heart_tree_level_updated)
	EventBus.on_interaction_prompt_updated.connect(_on_interaction_prompt_updated)
	update_life_essence_display()
	update_heart_tree_display()
	interaction_prompt.hide()

func update_life_essence_display() -> void:
	life_essence_label.text = "Life Essence: %d" % GameData.life_essence

func update_heart_tree_display() -> void:
	var cost = HeartTreeManager.get_upgrade_cost()
	heart_tree_label.text = "Heart Tree Lv.%d | Next: %d LE" % [HeartTreeManager.level, cost]

func _on_life_essence_updated(amount: float) -> void:
	update_life_essence_display()

func _on_heart_tree_level_updated(level: int) -> void:
	update_heart_tree_display()

func _on_interaction_prompt_updated(text: String, visible: bool) -> void:
	interaction_prompt.text = text
	interaction_prompt.visible = visible
