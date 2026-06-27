extends CanvasLayer
class_name HUD

@onready var equipment_panel: EquipmentPanel = %EquipmentPanel
@onready var inventory_panel: InventoryPanel = %InventoryPanel
@onready var stats_panel: StatsPanel = %StatsPanel
@onready var skills_panel: SkillPanel = %SkillsPanel

@onready var shop_panel: Control = $ShopPanel
@onready var craft_panel: CraftPanel = $CraftPanel
@onready var quest_panel: QuestPanel = $QuestPanel

@onready var life_essence_label: Label = %LifeEssenceLabel
@onready var heart_tree_label: Label = %HeartTreeLabel
@onready var interaction_prompt: Label = %InteractionPrompt

func _ready() -> void:
	Refs.hud = self
	EventBus.on_life_essence_updated.connect(_on_life_essence_updated)
	EventBus.on_heart_tree_level_updated.connect(_on_heart_tree_level_updated)
	EventBus.on_interaction_prompt_updated.connect(_on_interaction_prompt_updated)
	disable_all_button_focus(self)
	update_life_essence_display()
	update_heart_tree_display()
	interaction_prompt.hide()

func disable_all_button_focus(node: Node) -> void:
	if node is Button:
		node.focus_mode = Control.FOCUS_NONE
	for child in node.get_children():
		disable_all_button_focus(child)

func open_npc_panel(type: NPC.NPCType) -> void:
	match type:
		NPC.NPCType.SHOP:
			shop_panel.show()
		NPC.NPCType.CRAFTING:
			craft_panel.show()
		NPC.NPCType.QUEST:
			quest_panel.show()

func update_life_essence_display() -> void:
	life_essence_label.text = "Life Essence: %d" % GameData.life_essence

func update_heart_tree_display() -> void:
	heart_tree_label.text = "Heart Tree Level: 1"

func _on_life_essence_updated(amount: float) -> void:
	update_life_essence_display()

func _on_heart_tree_level_updated(level: int) -> void:
	update_heart_tree_display()

func _on_interaction_prompt_updated(text: String, visible: bool) -> void:
	interaction_prompt.text = text
	interaction_prompt.visible = visible

func _on_equipment_button_pressed() -> void:
	equipment_panel.visible = not equipment_panel.visible
	SoundManager.play(Sound.BUTTON)

func _on_inventory_button_pressed() -> void:
	inventory_panel.visible = not inventory_panel.visible
	SoundManager.play(Sound.BUTTON)

func _on_stats_button_pressed() -> void:
	stats_panel.visible = not stats_panel.visible
	SoundManager.play(Sound.BUTTON)

func _on_skills_button_pressed() -> void:
	skills_panel.visible = not skills_panel.visible
	SoundManager.play(Sound.BUTTON)
